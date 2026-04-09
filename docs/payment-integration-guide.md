# Hướng dẫn tích hợp Thanh toán (VNPay/MoMo/Stripe/PayPal)

Tài liệu này mô tả cách thêm **payment integration theo production mindset** cho dự án Spring Boot hiện tại.
Mục tiêu: đủ tốt cho CV, chạy được môi trường sandbox, có webhook callback an toàn, chống xử lý lặp (idempotency), và có log giao dịch rõ ràng.

> Lưu ý: code hiện tại đang ưu tiên triển khai thực tế với **VNPay sandbox**. Các cổng khác giữ ở mức mở rộng kiến trúc.

## 1) Scope MVP nên làm ngay (ưu tiên cao)

- Hỗ trợ ít nhất **1 cổng nội địa (VNPay hoặc MoMo)** + **1 cổng quốc tế (Stripe hoặc PayPal)** ở sandbox.
- Luồng chính:
  1. Tạo order ở trạng thái `PENDING_PAYMENT`.
  2. Tạo payment intent/session với provider.
  3. Redirect user sang trang thanh toán provider.
  4. Nhận callback/webhook từ provider.
  5. Cập nhật trạng thái payment và order.
- Lưu đầy đủ:
  - `provider_transaction_id`
  - `status`
  - `failure_code`, `failure_message`
  - request/response raw payload (mask dữ liệu nhạy cảm)

## 2) Thiết kế dữ liệu khuyến nghị

### 2.1 Bảng `payments`

Các cột tối thiểu:

- `id` (UUID)
- `order_id` (FK)
- `provider` (VNPay/MoMo/Stripe/PayPal)
- `amount`, `currency`
- `status` (`INITIATED`, `PENDING`, `SUCCESS`, `FAILED`, `CANCELLED`, `EXPIRED`, `REFUNDED`)
- `idempotency_key` (unique)
- `provider_transaction_id` (index)
- `provider_payment_intent_id` (index, nullable)
- `failure_code` (nullable)
- `failure_message` (nullable)
- `created_at`, `updated_at`

### 2.2 Bảng `payment_events` (rất nên có)

Mỗi callback/webhook lưu thành 1 event để audit:

- `id` (UUID)
- `payment_id` (FK)
- `provider`
- `event_type`
- `provider_event_id` (unique theo provider)
- `signature_valid` (boolean)
- `payload_json` (TEXT/JSON)
- `processed_at`
- `process_result` (`PROCESSED`, `IGNORED_DUPLICATE`, `REJECTED_INVALID_SIGNATURE`, `ERROR`)

### 2.3 Bảng `idempotency_records`

Nếu muốn tách riêng idempotency cấp API:

- `idempotency_key` (PK)
- `request_hash`
- `response_snapshot`
- `created_at`, `expires_at`

> Nếu chưa có thời gian, có thể dùng `payments.idempotency_key` unique để đạt MVP.

## 3) Kiến trúc code trong project hiện tại

Nên thêm các package:

- `entity`: `Payment`, `PaymentEvent`
- `repository`: `PaymentRepository`, `PaymentEventRepository`
- `enums`: `PaymentStatus`, `PaymentProvider`
- `dto/request`: `CreatePaymentRequest`
- `dto/response`: `CreatePaymentResponse`, `PaymentStatusResponse`
- `service/payment`:
  - `PaymentService` (orchestrator)
  - `PaymentProviderClient` (interface chung)
  - `VnpayClient`, `MomoClient`, `StripeClient`, `PaypalClient` (implement)
  - `PaymentWebhookService`
- `controller`: `PaymentController`, `PaymentWebhookController`
- `configuration`: provider properties (keys, secrets, endpoint)

## 4) API contract nên có

### 4.1 Tạo payment

`POST /api/v1/payments`

Request:

```json
{
  "orderId": "...",
  "provider": "STRIPE",
  "returnUrl": "https://...",
  "cancelUrl": "https://..."
}
```

Header bắt buộc:

- `Idempotency-Key: <uuid-v4>`

Response:

```json
{
  "paymentId": "...",
  "status": "PENDING",
  "redirectUrl": "https://checkout..."
}
```

### 4.2 Query trạng thái payment

`GET /api/v1/payments/{paymentId}`

### 4.3 Webhook callback

`POST /api/v1/payments/webhooks/{provider}`

- Verify chữ ký trước khi xử lý.
- Ack HTTP 200 nhanh, phần xử lý nặng đưa async queue nếu có.

## 5) Idempotency & chống callback lặp

### 5.1 Tại API tạo payment

- Bắt buộc client gửi `Idempotency-Key`.
- Nếu key đã tồn tại và request hash giống nhau -> trả response cũ.
- Nếu key trùng nhưng payload khác -> trả `409 CONFLICT`.

### 5.2 Tại webhook

- Dùng `provider_event_id` unique để chặn xử lý trùng.
- Lock bản ghi payment khi update trạng thái (`SELECT ... FOR UPDATE` hoặc optimistic lock với `@Version`).
- Chỉ cho phép state transition hợp lệ, ví dụ:
  - `PENDING -> SUCCESS`
  - `PENDING -> FAILED`
  - `SUCCESS` là terminal, callback đến sau chỉ log và ignore.

Pseudo-code:

```text
if !verifySignature(request): reject
if eventId already processed: return 200 (duplicate)
start tx
  lock payment
  if transition invalid: save event IGNORED_DUPLICATE, commit, return
  update payment status
  save payment event PROCESSED
commit
return 200
```

## 6) Bảo mật (điểm cộng lớn khi phỏng vấn)

- Không trust amount/currency từ callback nếu provider không ký đầy đủ.
- Verify chữ ký HMAC/RSA theo docs từng provider.
- Secret/key để trong env vars, không hard-code.
- Mask dữ liệu nhạy cảm trong log (token, card info).
- Set timeout/retry khi gọi provider API.

## 7) Mapping trạng thái đa cổng về 1 chuẩn nội bộ

Map về enum nội bộ thống nhất (`PaymentStatus`) để business phía order không phụ thuộc provider.

Ví dụ:

- Stripe: `requires_payment_method` -> `FAILED`
- Stripe: `succeeded` -> `SUCCESS`
- PayPal: `COMPLETED` -> `SUCCESS`
- VNPay/MoMo: mã thành công -> `SUCCESS`, mã lỗi -> `FAILED`

## 8) Luồng đồng bộ với Order

Khuyến nghị:

- Khi payment `SUCCESS`: cập nhật `OrderStatus.CONFIRMED` (hoặc `PAID` nếu thêm enum mới).
- Khi `FAILED/CANCELLED/EXPIRED`: giữ order ở `PENDING_PAYMENT` hoặc chuyển `PAYMENT_FAILED`.
- Lưu `failure_reason` để chăm sóc khách hàng và debug.

## 9) Test cases tối thiểu cho CV

### 9.1 Unit test

- Signature verification valid/invalid.
- Idempotency key xử lý đúng 3 case (new / same / conflict).
- State transition invalid bị chặn.

### 9.2 Integration test

- Tạo payment thành công -> nhận redirect URL.
- Webhook success cập nhật payment + order.
- Webhook duplicate không làm đổi trạng thái lần 2.
- Webhook sai chữ ký bị reject.

### 9.3 Manual demo (quay video cho CV)

- User checkout -> chuyển sang sandbox provider.
- Thanh toán thành công -> order đổi trạng thái.
- Replay webhook cùng payload -> hệ thống ignore duplicate.
- Một case fail (thẻ lỗi/hủy) -> lưu `failure_code` + `failure_message`.

## 10) Checklist triển khai nhanh (2-3 ngày)

1. Tạo schema `payments`, `payment_events`.
2. Tạo enum + entity + repository.
3. Tạo `PaymentProviderClient` + implement provider đầu tiên (Stripe hoặc VNPay).
4. API `POST /payments` + idempotency.
5. Webhook endpoint + signature verify + dedupe event.
6. Đồng bộ trạng thái qua Order.
7. Viết test chính (idempotency, webhook duplicate, invalid signature).
8. Add provider thứ 2 (nội địa hoặc quốc tế).

## 11) Gợi ý provider cho portfolio tại Việt Nam

- Nhanh nhất để demo global: **Stripe (sandbox)**.
- Nhanh nhất để tạo điểm local market fit: **VNPay hoặc MoMo (sandbox)**.
- Combo CV đẹp: **Stripe + VNPay**.

---

## Mẫu câu mô tả trong CV

- “Implemented multi-gateway payment module (Stripe + VNPay sandbox) with secure webhook signature verification, idempotent callback processing, and transaction audit trail.”
- “Designed payment state machine and deduplication strategy to guarantee exactly-once business effect under repeated webhook delivery.”
- “Added failure-reason persistence and observability for reconciliation and incident debugging.”

## 12) Luồng VNPay theo PAY integration

1. Merchant build URL thanh toán (`vnp_Command=pay`) và redirect user sang VNPay.
2. Sau khi thanh toán, VNPay gọi **IPN URL** (server-to-server) để merchant cập nhật trạng thái vào DB.
3. Đồng thời VNPay redirect browser về **Return URL** để hiển thị kết quả cho khách.
4. Tại IPN:
   - Verify checksum trước,
   - Check `vnp_TxnRef` có tồn tại,
   - Check amount khớp dữ liệu DB,
   - Chỉ update giao dịch đang pending,
   - Trả `RspCode` đúng chuẩn (00/01/02/04/97/99).
5. Tại Return URL:
   - Chỉ verify checksum và hiển thị thông báo,
   - Không cập nhật trạng thái nghiệp vụ tại đây.
6. Hỗ trợ thêm API `querydr` và `refund` để đối soát/hoàn tiền sau giao dịch.

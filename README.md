# Ecommerce Order System - Software Quality Assurance Project

Dự án Hệ thống Quản lý Đơn hàng Thương mại điện tử, được phát triển để thực hành các nguyên tắc về Đảm bảo chất lượng phần mềm (SQA).

## 📂 Cấu trúc dự án
- `/ecommerce-order-system`: Mã nguồn Backend (Java Spring Boot).
- `/database`: Chứa file backup cơ sở dữ liệu MySQL (.sql).

## 🛠 Công nghệ sử dụng
- **Backend:** Java 21, Spring Boot 3, Spring Data JPA, MySQL.
- **Testing:** k6 (Performance/Load Testing), JUnit 5.
- **Tools:** Maven, MapStruct, Lombok.
## 🚀 Hướng dẫn cài đặt & Chạy
1. **Database:** Import file SQL trong thư mục `/database` vào MySQL Server của bạn.
2. **Cấu hình:** Chỉnh sửa `application.properties` trong `src/main/resources` để khớp với thông tin MySQL của bạn.

## 💳 Payment Integration (Production mindset)
- Xem hướng dẫn chi tiết tại: `docs/payment-integration-guide.md`.
- Hiện tại ưu tiên luồng sandbox **VNPay** trong code để tạo payment link đa nền tảng.

### Cấu hình nhanh VNPay sandbox
Thiết lập biến môi trường trước khi chạy backend:
- `VNPAY_TMN_CODE`
- `VNPAY_HASH_SECRET`
- `VNPAY_PAY_URL` (mặc định sandbox)
- `VNPAY_RETURN_URL` (endpoint return/callback của merchant)

### Endpoint VNPay đã hỗ trợ
- Tạo URL thanh toán: `POST /payments` (`provider=VNPAY`)
- IPN cập nhật trạng thái: `GET /payments/webhooks/vnpay/ipn`
- ReturnURL hiển thị kết quả: `GET /payments/webhooks/vnpay/return`
- Truy vấn giao dịch (querydr): `POST /payments/vnpay/querydr`
- Hoàn tiền (refund): `POST /payments/vnpay/refund`

### Luồng đơn giản cho Intern (chạy thật)
- Lấy link thanh toán: `GET /api/v1/payment/vn-pay?amount=10000&orderId=HD123`
- Callback sau thanh toán: `GET /api/v1/payment/vn-pay-callback`

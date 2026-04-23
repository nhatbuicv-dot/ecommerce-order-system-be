package com.ecommerce.platform.enums;

public enum PaymentStatus {
    INITIATED, // Vừa khởi tạo, chưa chuyển sang cổng thanh toán
    PENDING,   // Đang chờ kết quả từ nhà cung cấp (VNPay/MoMo)
    SUCCESS,   // Thanh toán thành công
    FAILED,    // Thanh toán thất bại (lỗi kỹ thuật/hết tiền)
    CANCELLED, // Người dùng chủ động hủy giao dịch
    EXPIRED,   // Hết thời gian chờ thanh toán (thường sau 15-30p)
    REFUNDED   // Đã hoàn tiền cho khách hàng
}
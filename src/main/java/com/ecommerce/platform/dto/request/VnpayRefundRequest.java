package com.ecommerce.platform.dto.request;

import lombok.Data;

@Data
public class VnpayRefundRequest {
    String txnRef;
    String transactionDate;
    long amount;
    String transactionType; // 02: full refund, 03: partial refund
    String createBy;
}

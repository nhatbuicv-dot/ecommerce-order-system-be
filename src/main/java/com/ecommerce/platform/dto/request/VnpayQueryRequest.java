package com.ecommerce.platform.dto.request;

import lombok.Data;

@Data
public class VnpayQueryRequest {
    String txnRef;
    String transactionDate;
}

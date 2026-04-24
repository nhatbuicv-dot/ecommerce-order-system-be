package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.response.AdminOverviewResponse;
import com.ecommerce.platform.dto.response.OrderListResponse;
import com.ecommerce.platform.dto.response.OrderResponse;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.enums.OrderStatus;
import com.ecommerce.platform.exception.AppException;
import com.ecommerce.platform.exception.ErrorCode;
import com.ecommerce.platform.repository.OrderRepository;
import com.ecommerce.platform.repository.ProductRepository;
import com.ecommerce.platform.repository.UserRepository;
import lombok.AccessLevel;
import lombok.RequiredArgsConstructor;
import lombok.experimental.FieldDefaults;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class AdminService {

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final OrderService orderService;

    @PreAuthorize("hasRole('ADMIN')")
    public AdminOverviewResponse getAdminOverview() {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime startOfMonth = now.withDayOfMonth(1).withHour(0).withMinute(0).minusSeconds(0); // ngày đầu tiên tháng (VD: 1/3/2026 00:00)
        LocalDateTime startOfLastMonth = startOfMonth.minusMonths(1); // lấy startOfMonth trừ 1 tháng
        LocalDateTime endOfLastMonth = startOfMonth.minusSeconds(1); // lấy startOfMonth trừ 1 s

        Double totalRevenue = orderRepository.getTotalRevenue();
        Long totalOrder = orderRepository.count();
        Long totalCustomers = userRepository.count();

        Double thisMonthRevenue = orderRepository.getRevenueBetween(startOfMonth, now);
        Double lastMonthRevenue = orderRepository.getRevenueBetween(startOfLastMonth, endOfLastMonth);

        Long thisMonthOrder = orderRepository.getTotalOrderBetween(startOfMonth, now);
        Long lastMonthOrder = orderRepository.getTotalOrderBetween(startOfLastMonth, endOfLastMonth);

        Long thisMonthCustomer = orderRepository.getTotalCustomerBetween(startOfMonth, now);
        Long lastMonthCustomer = orderRepository.getTotalCustomerBetween(startOfLastMonth, endOfLastMonth);

        double revenueChange = calculateGrowth(thisMonthRevenue, lastMonthRevenue);
        double orderChange = calculateGrowth(thisMonthOrder, lastMonthOrder);
        double customerChange = calculateGrowth(thisMonthCustomer, lastMonthCustomer);

        Long totalProduct = productRepository.count();

        return AdminOverviewResponse.builder()
                .totalRevenue(totalRevenue)
                .revenueChangePercent(revenueChange)

                .totalCustomers(totalCustomers)
                .customersChangePercent(customerChange)

                .totalOrders(totalOrder)
                .ordersChangePercent(orderChange)

                .totalProducts(totalProduct)
                .build();
    }

    private double calculateGrowth(Number current, Number previous) {
        double curr = current == null ? 0 : current.doubleValue();
        double prev = previous == null ? 0 : previous.doubleValue();

        if (prev <= 0) return 0;
        return ((curr - prev) / prev) * 100;
    }


    @PreAuthorize("hasRole('ADMIN')")
    public Page<OrderListResponse> getListOrder (int page, int size , OrderStatus status) {
        Sort sort = Sort.by(Sort.Direction.DESC, "createdAt");
        Pageable pageable = PageRequest.of(page, size, sort);
        return orderRepository.getOrders( status , pageable ) ;
    }

    @PreAuthorize("hasRole('ADMIN')")
    public Page<OrderListResponse> getAllOrder (int page, int size){
        Pageable pageable = PageRequest.of(page, size);
        return orderRepository.getAllOrder(pageable);
    }

    @PreAuthorize("hasRole('ADMIN')")
    public OrderResponse updateStatusOrder(String orderId, OrderStatus orderStatus) {
        Order order = orderRepository.findById(orderId).orElseThrow(() -> new AppException(ErrorCode.ORDER_NOT_FOUND));

        if (order.getOrderStatus() == OrderStatus.CANCELLED || order.getOrderStatus() == OrderStatus.COMPLETED) {
            throw new AppException(ErrorCode.ORDER_STATUS_NOT_ALLOWED_UPDATE);
        }

        if (orderStatus == OrderStatus.CANCELLED) {
            orderService.handleReturnStock(order);
        }

        order.setOrderStatus(orderStatus);
        orderRepository.save(order);

        return OrderResponse.builder()
                .id(order.getId())
                .userId(order.getUser().getId())
                .createdAt(order.getCreatedAt())
                .status(order.getOrderStatus().toString())
                .total(order.getTotalPrice())
                .build();
    }
}

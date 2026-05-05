package com.ecommerce.platform.service;

import com.ecommerce.platform.dto.response.AdminOverviewResponse;
import com.ecommerce.platform.dto.response.OrderListResponse;
import com.ecommerce.platform.dto.response.OrderResponse;
import com.ecommerce.platform.dto.response.PageResponse;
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

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;

@Service
@RequiredArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE, makeFinal = true)
public class AdminService {

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final OrderService orderService;

    @PreAuthorize("hasRole('ADMIN')")
    public AdminOverviewResponse getAdminOverview(String startDate, String endDate) {
        ZoneId zone = ZoneId.of("Asia/Ho_Chi_Minh");
        ZonedDateTime now = ZonedDateTime.now(zone);

        ZonedDateTime startOfMonth = now.withDayOfMonth(1)
                .withHour(0).withMinute(0).withSecond(0).withNano(0);
        ZonedDateTime endOfThisMonth = now;

        if (startDate != null && !startDate.isEmpty()) {
            startOfMonth = LocalDate.parse(startDate)
                    .atStartOfDay(zone);
        }
        if (endDate != null && !endDate.isEmpty()) {
            endOfThisMonth = LocalDate.parse(endDate)
                    .atTime(23, 59, 59).atZone(zone);
        }

        ZonedDateTime startOfLastMonth = startOfMonth.minusMonths(1);
        ZonedDateTime endOfLastMonth = startOfMonth.minusSeconds(1);

        // Query
        Double totalRevenue = orderRepository.getTotalRevenue();
        Long totalOrder = orderRepository.count();
        Long totalCustomers = userRepository.count();

        Double thisMonthRevenue = orderRepository.getRevenueBetween(startOfMonth.toInstant(), endOfThisMonth.toInstant());
        Double lastMonthRevenue = orderRepository.getRevenueBetween(startOfLastMonth.toInstant(), endOfLastMonth.toInstant());

        Long thisMonthOrder = orderRepository.getTotalOrderBetween(startOfMonth.toInstant(), endOfThisMonth.toInstant());
        Long lastMonthOrder = orderRepository.getTotalOrderBetween(startOfLastMonth.toInstant(), endOfLastMonth.toInstant());

        Long thisMonthCustomer = orderRepository.getTotalCustomerBetween(startOfMonth.toInstant(), endOfThisMonth.toInstant());
        Long lastMonthCustomer = orderRepository.getTotalCustomerBetween(startOfLastMonth.toInstant(), endOfLastMonth.toInstant());

        double revenueChange = calculateGrowth(thisMonthRevenue, lastMonthRevenue);
        double orderChange = calculateGrowth(thisMonthOrder, lastMonthOrder);
        double customerChange = calculateGrowth(thisMonthCustomer, lastMonthCustomer);

        Long totalProduct = productRepository.count();

        return AdminOverviewResponse.builder()
                .totalRevenue(thisMonthRevenue != null ? thisMonthRevenue : 0)
                .revenueChangePercent(revenueChange)
                .totalCustomers(thisMonthCustomer != null ? thisMonthCustomer : 0)
                .customersChangePercent(customerChange)
                .totalOrders(thisMonthOrder != null ? thisMonthOrder : 0)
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
    public PageResponse<OrderListResponse> getListOrder(int page, int size, OrderStatus status) {
        Sort sort = Sort.by(Sort.Direction.DESC, "createdAt");
        Pageable pageable = PageRequest.of(page, size, sort);

        Page<OrderListResponse> pageData = orderRepository.getOrders(status, pageable);

        return PageResponse.<OrderListResponse>builder()
                .currentPage(page)
                .pageSize(pageData.getSize())
                .totalPage(pageData.getTotalPages())
                .totalElements(pageData.getTotalElements())
                .data(pageData.getContent()) // .getContent() trả về List<OrderListResponse>
                .build();
    }

    @PreAuthorize("hasRole('ADMIN')")
    public PageResponse<OrderListResponse> getAllOrder(int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<OrderListResponse> pageData = orderRepository.getAllOrder(pageable);

        return PageResponse.<OrderListResponse>builder()
                .currentPage(page)
                .pageSize(pageData.getSize())
                .totalPage(pageData.getTotalPages())
                .totalElements(pageData.getTotalElements())
                .data(pageData.getContent())
                .build();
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

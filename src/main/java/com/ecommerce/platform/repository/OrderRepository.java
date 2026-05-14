package com.ecommerce.platform.repository;

import com.ecommerce.platform.dto.response.OrderListResponse;
import com.ecommerce.platform.entity.Order;
import com.ecommerce.platform.enums.OrderStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.Instant;

public interface OrderRepository extends JpaRepository<Order, String> {
    @Query("select coalesce(sum(o.totalPrice), 0) from Order o where o.orderStatus = com.ecommerce.platform.enums.OrderStatus.COMPLETED")
    Double getTotalRevenue();

    @Query("select coalesce(sum(o.totalPrice), 0) from Order o where o.orderStatus = com.ecommerce.platform.enums.OrderStatus.COMPLETED and o.createdAt between :start AND :end")
    Double getRevenueBetween(@Param("start") Instant start, @Param("end") Instant end);

    @Query("select count(o.id) from Order o where o.createdAt between :start and :end")
    Long getTotalOrderBetween(@Param("start") Instant start, @Param("end") Instant end);

    @Query("select count(u.id) from User u where u.createdAt between :start and :end")
    Long getTotalCustomerBetween(@Param("start") Instant start, @Param("end") Instant end);

    // lấy theo trạng thái
    @Query("select new com.ecommerce.platform.dto.response.OrderListResponse (o.id , o.user.username , o.createdAt , o.orderStatus , o.totalPrice) from Order o where o.orderStatus = :status ")
    Page<OrderListResponse> getOrders(@Param("status") OrderStatus status, Pageable pageable);

    // lấy tất cả
    @Query("SELECT new com.ecommerce.platform.dto.response.OrderListResponse(o.id, o.user.username, o.createdAt, o.orderStatus, o.totalPrice) FROM Order o ")
    Page<OrderListResponse> getAllOrder(Pageable pageable);

    Page<Order> findByUserId(String userId, Pageable pageable);


}
// COALESCE giúp giá trị trả về ko bị null và sẽ được gán bằng 0
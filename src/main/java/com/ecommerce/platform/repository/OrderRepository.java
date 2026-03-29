package com.ecommerce.platform.repository;

import com.ecommerce.platform.dto.response.OrderResponse;
import com.ecommerce.platform.entity.Order;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;

public interface OrderRepository extends JpaRepository<Order, String> {
    @Query("select coalesce(sum(o.totalPrice), 0) from Order o where o.orderStatus = com.ecommerce.platform.enums.OrderStatus.COMPLETED")
    Double getTotalRevenue();

    @Query("select coalesce(sum(o.totalPrice), 0) from Order o where o.orderStatus = com.ecommerce.platform.enums.OrderStatus.COMPLETED and o.createdAt between :start AND :end")
    Double getRevenueBetween(@Param("start") LocalDateTime start, @Param("end") LocalDateTime end);

    @Query("select count(o.id) from Order o where o.createdAt between :start and :end")
    Long getTotalOrderBetween(@Param("start") LocalDateTime start, @Param("end") LocalDateTime end);

    @Query("select count(u.id) from User u where u.createdAt between :start and :end")
    Long getTotalCustomerBetween(@Param("start") LocalDateTime start, @Param("end") LocalDateTime end);



}
// COALESCE giúp giá trị trả về ko bị null và sẽ được gán bằng 0
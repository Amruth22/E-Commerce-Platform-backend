package com.quickshop.order.service;

import com.quickshop.order.dto.OrderDto;
import com.quickshop.order.dto.OrderItemDto;
import com.quickshop.order.entity.Order;
import com.quickshop.order.entity.OrderItem;
import com.quickshop.order.repository.OrderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class OrderService {
    
    @Autowired
    private OrderRepository orderRepository;
    
    public OrderDto createOrder(OrderDto orderDto) {
        Order order = convertToEntity(orderDto);
        
        // Calculate totals
        calculateOrderTotals(order);
        
        Order savedOrder = orderRepository.save(order);
        return new OrderDto(savedOrder);
    }
    
    public OrderDto updateOrder(Long id, OrderDto orderDto) {
        Order existingOrder = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));
        
        updateOrderFields(existingOrder, orderDto);
        calculateOrderTotals(existingOrder);
        
        Order updatedOrder = orderRepository.save(existingOrder);
        return new OrderDto(updatedOrder);
    }
    
    public OrderDto getOrderById(Long id) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));
        return new OrderDto(order);
    }
    
    public OrderDto getOrderByOrderNumber(String orderNumber) {
        Order order = orderRepository.findByOrderNumber(orderNumber)
                .orElseThrow(() -> new RuntimeException("Order not found with order number: " + orderNumber));
        return new OrderDto(order);
    }
    
    public List<OrderDto> getUserOrders(Long userId) {
        return orderRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<OrderDto> getUserOrders(Long userId, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Order> orders = orderRepository.findByUserIdOrderByCreatedAtDesc(userId, pageable);
        
        return orders.map(OrderDto::new);
    }
    
    public List<OrderDto> getAllOrders() {
        return orderRepository.findAll().stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<OrderDto> getAllOrders(int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Order> orders = orderRepository.findAll(pageable);
        
        return orders.map(OrderDto::new);
    }
    
    public List<OrderDto> getOrdersByStatus(Order.OrderStatus status) {
        return orderRepository.findByStatus(status).stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<OrderDto> getOrdersByStatus(Order.OrderStatus status, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Order> orders = orderRepository.findByStatus(status, pageable);
        
        return orders.map(OrderDto::new);
    }
    
    public List<OrderDto> getUserOrdersByStatus(Long userId, Order.OrderStatus status) {
        return orderRepository.findByUserIdAndStatus(userId, status).stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    public OrderDto updateOrderStatus(Long id, Order.OrderStatus status) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));
        
        order.setStatus(status);
        
        // Set timestamps based on status
        switch (status) {
            case SHIPPED:
                order.setShippedAt(LocalDateTime.now());
                break;
            case DELIVERED:
                order.setDeliveredAt(LocalDateTime.now());
                break;
        }
        
        Order updatedOrder = orderRepository.save(order);
        return new OrderDto(updatedOrder);
    }
    
    public OrderDto updatePaymentStatus(Long id, Order.PaymentStatus paymentStatus) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));
        
        order.setPaymentStatus(paymentStatus);
        
        // If payment is successful, confirm the order
        if (paymentStatus == Order.PaymentStatus.PAID && order.getStatus() == Order.OrderStatus.PENDING) {
            order.setStatus(Order.OrderStatus.CONFIRMED);
        }
        
        Order updatedOrder = orderRepository.save(order);
        return new OrderDto(updatedOrder);
    }
    
    public void cancelOrder(Long id) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Order not found with id: " + id));
        
        // Only allow cancellation for certain statuses
        if (order.getStatus() == Order.OrderStatus.DELIVERED || 
            order.getStatus() == Order.OrderStatus.CANCELLED) {
            throw new RuntimeException("Cannot cancel order with status: " + order.getStatus());
        }
        
        order.setStatus(Order.OrderStatus.CANCELLED);
        orderRepository.save(order);
    }
    
    public List<OrderDto> getOrdersToShip() {
        return orderRepository.findOrdersToShip().stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    public List<OrderDto> getRecentOrders(int limit) {
        Pageable pageable = PageRequest.of(0, limit);
        return orderRepository.findRecentOrders(pageable).stream()
                .map(OrderDto::new)
                .collect(Collectors.toList());
    }
    
    // Statistics methods
    public long getOrderCountByStatus(Order.OrderStatus status) {
        return orderRepository.countByStatus(status);
    }
    
    public long getUserOrderCount(Long userId) {
        return orderRepository.countByUserId(userId);
    }
    
    public BigDecimal getTotalRevenue(LocalDateTime startDate, LocalDateTime endDate) {
        BigDecimal revenue = orderRepository.getTotalRevenueBetweenDates(startDate, endDate);
        return revenue != null ? revenue : BigDecimal.ZERO;
    }
    
    public BigDecimal getAverageOrderValue() {
        BigDecimal avgValue = orderRepository.getAverageOrderValue();
        return avgValue != null ? avgValue : BigDecimal.ZERO;
    }
    
    private Order convertToEntity(OrderDto orderDto) {
        Order order = new Order();
        updateOrderFields(order, orderDto);
        return order;
    }
    
    private void updateOrderFields(Order order, OrderDto orderDto) {
        order.setUserId(orderDto.getUserId());
        order.setTotalAmount(orderDto.getTotalAmount());
        order.setDiscountAmount(orderDto.getDiscountAmount());
        order.setTaxAmount(orderDto.getTaxAmount());
        order.setShippingAmount(orderDto.getShippingAmount());
        order.setShippingAddress(orderDto.getShippingAddress());
        order.setBillingAddress(orderDto.getBillingAddress());
        order.setPaymentMethod(orderDto.getPaymentMethod());
        order.setNotes(orderDto.getNotes());
        
        // Clear existing order items and add new ones
        order.getOrderItems().clear();
        for (OrderItemDto itemDto : orderDto.getOrderItems()) {
            OrderItem orderItem = new OrderItem();
            orderItem.setProductId(itemDto.getProductId());
            orderItem.setProductName(itemDto.getProductName());
            orderItem.setProductImage(itemDto.getProductImage());
            orderItem.setQuantity(itemDto.getQuantity());
            orderItem.setUnitPrice(itemDto.getUnitPrice());
            orderItem.setDiscountAmount(itemDto.getDiscountAmount());
            orderItem.calculateTotalPrice();
            
            order.addOrderItem(orderItem);
        }
    }
    
    private void calculateOrderTotals(Order order) {
        // Calculate total from order items
        BigDecimal itemsTotal = order.getOrderItems().stream()
                .map(OrderItem::getTotalPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        
        order.setTotalAmount(itemsTotal);
        order.calculateFinalAmount();
    }
}
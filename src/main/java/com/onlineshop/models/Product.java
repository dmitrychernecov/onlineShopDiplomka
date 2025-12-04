package com.onlineshop.models;

import javax.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;

@Entity
@Table(name = "products")
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "product_id")
    private int productId;
    @Column(name = "seller_id")
    private int sellerId;
    private String title;
    private String description;
    private BigDecimal price;
    @Column(name = "category_id")
    private int categoryId;
    private int quantity;
    @Column(name = "created_at")
    private Timestamp createdAt;

    // getters and setters
}
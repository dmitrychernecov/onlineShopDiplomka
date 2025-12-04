package com.onlineshop.models;

import javax.persistence.*;
import java.sql.Timestamp;

@Entity
@Table(name = "reviews")
public class Review {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "review_id")
    private int reviewId;
    @Column(name = "user_id")
    private int userId;
    @Column(name = "seller_id")
    private int sellerId;
    @Column(name = "product_id")
    private int productId;
    private int rating;
    private String comment;
    @Column(name = "created_at")
    private Timestamp createdAt;

    // getters and setters
}
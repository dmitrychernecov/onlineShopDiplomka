package com.onlineshop.models;

import javax.persistence.*;

@Entity
@Table(name = "sellers")
public class Seller {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "seller_id")
    private int sellerId;
    @Column(name = "user_id")
    private int userId;
    @Column(name = "is_active")
    private boolean isActive;

    // getters and setters
}
package com.onlineshop.services;

import com.onlineshop.models.Seller;
import com.onlineshop.repositories.SellerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SellerService {
    private final SellerRepository sellerRepository;

    @Autowired
    public SellerService(SellerRepository sellerRepository) {
        this.sellerRepository = sellerRepository;
    }

    public Seller getSellerById(int id) {
        return sellerRepository.findById(id).orElse(null);
    }

    public List<Seller> getAllSellers() {
        return sellerRepository.findAll();
    }

    public void createSeller(Seller seller) {
        sellerRepository.save(seller);
    }

    public void updateSeller(Seller seller) {
        sellerRepository.save(seller);
    }

    public void deleteSeller(int id) {
        sellerRepository.deleteById(id);
    }
}
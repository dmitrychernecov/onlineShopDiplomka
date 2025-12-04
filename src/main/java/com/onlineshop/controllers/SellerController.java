package com.onlineshop.controllers;

import com.onlineshop.models.Seller;
import com.onlineshop.services.SellerService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/sellers")
public class SellerController {

    private final SellerService sellerService;

    public SellerController(SellerService sellerService) {
        this.sellerService = sellerService;
    }

    @GetMapping("/{id}")
    public Seller getSeller(@PathVariable int id) {
        return sellerService.getSellerById(id);
    }

    @GetMapping
    public List<Seller> getAllSellers() {
        return sellerService.getAllSellers();
    }

    @PostMapping
    public void createSeller(@RequestBody Seller seller) {
        sellerService.createSeller(seller);
    }

    @PutMapping
    public void updateSeller(@RequestBody Seller seller) {
        sellerService.updateSeller(seller);
    }

    @DeleteMapping("/{id}")
    public void deleteSeller(@PathVariable int id) {
        sellerService.deleteSeller(id);
    }
}
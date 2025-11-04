/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package connect;

/**
 *
 * @author Admin
 */

public class CartItem {
    private Cart cart;
    private Products product;

    public CartItem(Cart cart, Products product) {
        this.cart = cart;
        this.product = product;
    }

    public Cart getCart() {
        return cart;
    }

    public Products getProduct() {
        return product;
    }

    public void setCart(Cart cart) {
        this.cart = cart;
    }

    public void setProduct(Products product) {
        this.product = product;
    }
}


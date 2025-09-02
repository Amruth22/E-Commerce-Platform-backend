package com.quickshop.order.entity;

import javax.persistence.Column;
import javax.persistence.Embeddable;
import javax.validation.constraints.NotBlank;

@Embeddable
public class ShippingAddress {
    
    @NotBlank(message = "First name is required")
    @Column(name = "shipping_first_name")
    private String firstName;
    
    @NotBlank(message = "Last name is required")
    @Column(name = "shipping_last_name")
    private String lastName;
    
    @NotBlank(message = "Address line 1 is required")
    @Column(name = "shipping_address_line1")
    private String addressLine1;
    
    @Column(name = "shipping_address_line2")
    private String addressLine2;
    
    @NotBlank(message = "City is required")
    @Column(name = "shipping_city")
    private String city;
    
    @NotBlank(message = "State is required")
    @Column(name = "shipping_state")
    private String state;
    
    @NotBlank(message = "Postal code is required")
    @Column(name = "shipping_postal_code")
    private String postalCode;
    
    @NotBlank(message = "Country is required")
    @Column(name = "shipping_country")
    private String country;
    
    @Column(name = "shipping_phone")
    private String phone;
    
    // Constructors
    public ShippingAddress() {}
    
    public ShippingAddress(String firstName, String lastName, String addressLine1, 
                          String city, String state, String postalCode, String country) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.addressLine1 = addressLine1;
        this.city = city;
        this.state = state;
        this.postalCode = postalCode;
        this.country = country;
    }
    
    // Getters and Setters
    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    
    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    
    public String getAddressLine1() { return addressLine1; }
    public void setAddressLine1(String addressLine1) { this.addressLine1 = addressLine1; }
    
    public String getAddressLine2() { return addressLine2; }
    public void setAddressLine2(String addressLine2) { this.addressLine2 = addressLine2; }
    
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    
    public String getState() { return state; }
    public void setState(String state) { this.state = state; }
    
    public String getPostalCode() { return postalCode; }
    public void setPostalCode(String postalCode) { this.postalCode = postalCode; }
    
    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}
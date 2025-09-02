package com.quickshop.product.repository;

import com.quickshop.product.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    
    // Find active products
    List<Product> findByIsActiveTrue();
    
    Page<Product> findByIsActiveTrue(Pageable pageable);
    
    // Find by category
    List<Product> findByCategoryAndIsActiveTrue(String category);
    
    Page<Product> findByCategoryAndIsActiveTrue(String category, Pageable pageable);
    
    // Find by brand
    List<Product> findByBrandAndIsActiveTrue(String brand);
    
    Page<Product> findByBrandAndIsActiveTrue(String brand, Pageable pageable);
    
    // Find by price range
    @Query("SELECT p FROM Product p WHERE p.price BETWEEN :minPrice AND :maxPrice AND p.isActive = true")
    List<Product> findByPriceRange(@Param("minPrice") BigDecimal minPrice, 
                                  @Param("maxPrice") BigDecimal maxPrice);
    
    @Query("SELECT p FROM Product p WHERE p.price BETWEEN :minPrice AND :maxPrice AND p.isActive = true")
    Page<Product> findByPriceRange(@Param("minPrice") BigDecimal minPrice, 
                                  @Param("maxPrice") BigDecimal maxPrice, 
                                  Pageable pageable);
    
    // Search products by name or description
    @Query("SELECT p FROM Product p WHERE (LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(p.description) LIKE LOWER(CONCAT('%', :keyword, '%'))) AND p.isActive = true")
    List<Product> searchProducts(@Param("keyword") String keyword);
    
    @Query("SELECT p FROM Product p WHERE (LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(p.description) LIKE LOWER(CONCAT('%', :keyword, '%'))) AND p.isActive = true")
    Page<Product> searchProducts(@Param("keyword") String keyword, Pageable pageable);
    
    // Advanced search
    @Query("SELECT p FROM Product p WHERE " +
           "(:keyword IS NULL OR LOWER(p.name) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(p.description) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "AND (:category IS NULL OR p.category = :category) " +
           "AND (:brand IS NULL OR p.brand = :brand) " +
           "AND (:minPrice IS NULL OR p.price >= :minPrice) " +
           "AND (:maxPrice IS NULL OR p.price <= :maxPrice) " +
           "AND p.isActive = true")
    Page<Product> findProductsWithFilters(@Param("keyword") String keyword,
                                         @Param("category") String category,
                                         @Param("brand") String brand,
                                         @Param("minPrice") BigDecimal minPrice,
                                         @Param("maxPrice") BigDecimal maxPrice,
                                         Pageable pageable);
    
    // Find products in stock
    @Query("SELECT p FROM Product p WHERE p.stockQuantity > 0 AND p.isActive = true")
    List<Product> findInStockProducts();
    
    @Query("SELECT p FROM Product p WHERE p.stockQuantity > 0 AND p.isActive = true")
    Page<Product> findInStockProducts(Pageable pageable);
    
    // Find products by rating
    @Query("SELECT p FROM Product p WHERE p.rating >= :minRating AND p.isActive = true ORDER BY p.rating DESC")
    List<Product> findByMinRating(@Param("minRating") Double minRating);
    
    // Find featured products (high rating and in stock)
    @Query("SELECT p FROM Product p WHERE p.rating >= 4.0 AND p.stockQuantity > 0 AND p.isActive = true ORDER BY p.rating DESC")
    List<Product> findFeaturedProducts();
    
    // Get all categories
    @Query("SELECT DISTINCT p.category FROM Product p WHERE p.isActive = true ORDER BY p.category")
    List<String> findAllCategories();
    
    // Get all brands
    @Query("SELECT DISTINCT p.brand FROM Product p WHERE p.isActive = true ORDER BY p.brand")
    List<String> findAllBrands();
    
    // Find products with discount
    @Query("SELECT p FROM Product p WHERE p.discountPercentage > 0 AND p.isActive = true ORDER BY p.discountPercentage DESC")
    List<Product> findProductsWithDiscount();
    
    @Query("SELECT p FROM Product p WHERE p.discountPercentage > 0 AND p.isActive = true ORDER BY p.discountPercentage DESC")
    Page<Product> findProductsWithDiscount(Pageable pageable);
}
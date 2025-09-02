package com.quickshop.product.service;

import com.quickshop.product.dto.ProductDto;
import com.quickshop.product.entity.Product;
import com.quickshop.product.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class ProductService {
    
    @Autowired
    private ProductRepository productRepository;
    
    public ProductDto createProduct(ProductDto productDto) {
        Product product = convertToEntity(productDto);
        Product savedProduct = productRepository.save(product);
        return new ProductDto(savedProduct);
    }
    
    public ProductDto updateProduct(Long id, ProductDto productDto) {
        Product existingProduct = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
        
        updateProductFields(existingProduct, productDto);
        Product updatedProduct = productRepository.save(existingProduct);
        return new ProductDto(updatedProduct);
    }
    
    public ProductDto getProductById(Long id) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
        return new ProductDto(product);
    }
    
    public List<ProductDto> getAllProducts() {
        return productRepository.findByIsActiveTrue().stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<ProductDto> getAllProducts(int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Product> products = productRepository.findByIsActiveTrue(pageable);
        
        return products.map(ProductDto::new);
    }
    
    public List<ProductDto> getProductsByCategory(String category) {
        return productRepository.findByCategoryAndIsActiveTrue(category).stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<ProductDto> getProductsByCategory(String category, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Product> products = productRepository.findByCategoryAndIsActiveTrue(category, pageable);
        
        return products.map(ProductDto::new);
    }
    
    public List<ProductDto> getProductsByBrand(String brand) {
        return productRepository.findByBrandAndIsActiveTrue(brand).stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public List<ProductDto> searchProducts(String keyword) {
        return productRepository.searchProducts(keyword).stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public Page<ProductDto> searchProducts(String keyword, int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Product> products = productRepository.searchProducts(keyword, pageable);
        
        return products.map(ProductDto::new);
    }
    
    public Page<ProductDto> searchProductsWithFilters(String keyword, String category, String brand,
                                                     BigDecimal minPrice, BigDecimal maxPrice,
                                                     int page, int size, String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("desc") ? 
                   Sort.by(sortBy).descending() : 
                   Sort.by(sortBy).ascending();
        
        Pageable pageable = PageRequest.of(page, size, sort);
        Page<Product> products = productRepository.findProductsWithFilters(
                keyword, category, brand, minPrice, maxPrice, pageable);
        
        return products.map(ProductDto::new);
    }
    
    public List<ProductDto> getProductsByPriceRange(BigDecimal minPrice, BigDecimal maxPrice) {
        return productRepository.findByPriceRange(minPrice, maxPrice).stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public List<ProductDto> getInStockProducts() {
        return productRepository.findInStockProducts().stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public List<ProductDto> getFeaturedProducts() {
        return productRepository.findFeaturedProducts().stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public List<ProductDto> getProductsWithDiscount() {
        return productRepository.findProductsWithDiscount().stream()
                .map(ProductDto::new)
                .collect(Collectors.toList());
    }
    
    public List<String> getAllCategories() {
        return productRepository.findAllCategories();
    }
    
    public List<String> getAllBrands() {
        return productRepository.findAllBrands();
    }
    
    public void deleteProduct(Long id) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
        product.setIsActive(false);
        productRepository.save(product);
    }
    
    public ProductDto updateStock(Long id, Integer quantity) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
        product.setStockQuantity(quantity);
        Product updatedProduct = productRepository.save(product);
        return new ProductDto(updatedProduct);
    }
    
    public ProductDto updateRating(Long id, Double rating, Integer reviewCount) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found with id: " + id));
        product.setRating(rating);
        product.setReviewCount(reviewCount);
        Product updatedProduct = productRepository.save(product);
        return new ProductDto(updatedProduct);
    }
    
    private Product convertToEntity(ProductDto productDto) {
        Product product = new Product();
        updateProductFields(product, productDto);
        return product;
    }
    
    private void updateProductFields(Product product, ProductDto productDto) {
        product.setName(productDto.getName());
        product.setDescription(productDto.getDescription());
        product.setPrice(productDto.getPrice());
        product.setCategory(productDto.getCategory());
        product.setBrand(productDto.getBrand());
        product.setStockQuantity(productDto.getStockQuantity());
        product.setIsActive(productDto.getIsActive());
        product.setWeight(productDto.getWeight());
        product.setDimensions(productDto.getDimensions());
        product.setColor(productDto.getColor());
        product.setSize(productDto.getSize());
        product.setMaterial(productDto.getMaterial());
        product.setWarrantyPeriod(productDto.getWarrantyPeriod());
        product.setDiscountPercentage(productDto.getDiscountPercentage());
        product.setRating(productDto.getRating());
        product.setReviewCount(productDto.getReviewCount());
        product.setImageUrls(productDto.getImageUrls());
        product.setTags(productDto.getTags());
    }
}
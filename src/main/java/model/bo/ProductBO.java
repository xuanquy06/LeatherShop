package model.bo;

import java.sql.SQLException;
import java.util.List;

import model.bean.CartItem;
import model.bean.Product;
import model.dao.ProductDAO;

public class ProductBO {
    private final ProductDAO productDAO = new ProductDAO();

    public List<Product> getProducts(Integer categoryId, String keyword, String material, String sort, boolean activeOnly) {
        return productDAO.findFiltered(categoryId, keyword, material, sort, activeOnly);
    }

    public List<Product> getFeaturedProducts(int limit) {
        return productDAO.findFeatured(limit);
    }

    public List<String> getMaterials() {
        return productDAO.findDistinctMaterials();
    }

    public Product getProductDetail(int id) {
        return productDAO.findById(id);
    }

    public List<Product> getRelatedProducts(int categoryId, int excludeProductId, int limit) {
        return productDAO.findRelated(categoryId, excludeProductId, limit);
    }

    public CartItem buildCartItem(int variantId, int quantity) {
        CartItem item = productDAO.findVariantWithProduct(variantId);
        if (item == null || item.getMaxStock() <= 0) {
            return null;
        }
        int safeQty = Math.max(1, Math.min(quantity, item.getMaxStock()));
        item.setQuantity(safeQty);
        return item;
    }

    public String createProduct(int categoryId, String name, String material, String description,
                                long price, String imageUrl, String defaultColor, String defaultSize, int defaultStock) {
        if (name == null || name.trim().isEmpty()) {
            return "Tên sản phẩm không được để trống.";
        }
        if (material == null || material.trim().isEmpty()) {
            return "Vui lòng nhập chất liệu da.";
        }
        if (price <= 0) {
            return "Giá bán phải lớn hơn 0.";
        }
        if (defaultColor == null || defaultColor.trim().isEmpty() || defaultSize == null || defaultSize.trim().isEmpty()) {
            return "Vui lòng nhập màu sắc và kích cỡ khởi tạo.";
        }

        Product p = new Product();
        p.setCategoryId(categoryId);
        p.setName(name.trim());
        p.setMaterial(material.trim());
        p.setDescription(description != null ? description.trim() : "");
        p.setPrice(price);
        p.setImageUrl(normalizeImageUrl(imageUrl));

        try {
            productDAO.insertProduct(p, defaultColor.trim(), defaultSize.trim(), defaultStock);
            return null;
        } catch (SQLException e) {
            return "Lỗi khi thêm sản phẩm: " + e.getMessage();
        }
    }

    public String updateProduct(int id, int categoryId, String name, String material,
                                String description, long price, String imageUrl) {
        if (name == null || name.trim().isEmpty()) {
            return "Tên sản phẩm không được để trống.";
        }
        if (price <= 0) {
            return "Giá bán phải lớn hơn 0.";
        }

        Product p = new Product();
        p.setId(id);
        p.setCategoryId(categoryId);
        p.setName(name.trim());
        p.setMaterial(material != null ? material.trim() : "Da bò thật");
        p.setDescription(description != null ? description.trim() : "");
        p.setPrice(price);
        p.setImageUrl(normalizeImageUrl(imageUrl));

        if (!productDAO.updateProduct(p)) {
            return "Không thể cập nhật sản phẩm.";
        }
        return null;
    }

    public boolean toggleStatus(int id) {
        return productDAO.toggleStatus(id);
    }

    public String saveVariant(int productId, String color, String size, int stockQuantity) {
        if (color == null || color.trim().isEmpty() || size == null || size.trim().isEmpty()) {
            return "Màu sắc và size không được để trống.";
        }
        if (stockQuantity < 0) {
            return "Số lượng tồn kho không hợp lệ.";
        }
        if (!productDAO.addOrUpdateVariant(productId, color.trim(), size.trim(), stockQuantity)) {
            return "Không thể lưu biến thể sản phẩm.";
        }
        return null;
    }

    public int countActiveProducts() {
        return productDAO.countActiveProducts();
    }

    private String normalizeImageUrl(String imageUrl) {
        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            return "assets/images/products/sp-1.webp";
        }
        return imageUrl.trim();
    }
}

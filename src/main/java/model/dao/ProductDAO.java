package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.bean.CartItem;
import model.bean.Product;
import model.bean.ProductVariant;

public class ProductDAO {

    public List<Product> findFiltered(Integer categoryId, String keyword, String material, String sort, boolean activeOnly) {
        List<Product> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT p.id, p.category_id, c.name AS category_name, p.name, p.material, "
              + "p.description, p.price, p.image_url, p.status, "
              + "COALESCE(SUM(pv.stock_quantity), 0) AS total_stock "
              + "FROM products p "
              + "JOIN categories c ON p.category_id = c.id "
              + "LEFT JOIN product_variants pv ON p.id = pv.product_id "
              + "WHERE 1=1 ");

        List<Object> params = new ArrayList<>();
        if (activeOnly) {
            sql.append("AND p.status = 1 ");
        }
        if (categoryId != null && categoryId > 0) {
            sql.append("AND p.category_id = ? ");
            params.add(categoryId);
        }
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (p.name LIKE ? OR p.material LIKE ? OR p.description LIKE ?) ");
            String pattern = "%" + keyword.trim() + "%";
            params.add(pattern);
            params.add(pattern);
            params.add(pattern);
        }
        if (material != null && !material.trim().isEmpty()) {
            sql.append("AND p.material = ? ");
            params.add(material.trim());
        }

        sql.append("GROUP BY p.id, p.category_id, c.name, p.name, p.material, p.description, p.price, p.image_url, p.status, p.created_at ");

        if ("price_asc".equals(sort)) {
            sql.append("ORDER BY p.price ASC, p.id DESC");
        } else if ("price_desc".equals(sort)) {
            sql.append("ORDER BY p.price DESC, p.id DESC");
        } else {
            sql.append("ORDER BY p.id DESC");
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapProduct(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Product> findFeatured(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.id, p.category_id, c.name AS category_name, p.name, p.material, "
                   + "p.description, p.price, p.image_url, p.status, "
                   + "COALESCE(SUM(pv.stock_quantity), 0) AS total_stock "
                   + "FROM products p "
                   + "JOIN categories c ON p.category_id = c.id "
                   + "LEFT JOIN product_variants pv ON p.id = pv.product_id "
                   + "WHERE p.status = 1 "
                   + "GROUP BY p.id, p.category_id, c.name, p.name, p.material, p.description, p.price, p.image_url, p.status, p.created_at "
                   + "ORDER BY p.id ASC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapProduct(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<String> findDistinctMaterials() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT material FROM products WHERE status = 1 ORDER BY material ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(rs.getString("material"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Product> findRelated(int categoryId, int excludeProductId, int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT p.id, p.category_id, c.name AS category_name, p.name, p.material, "
                   + "p.description, p.price, p.image_url, p.status, "
                   + "COALESCE(SUM(pv.stock_quantity), 0) AS total_stock "
                   + "FROM products p "
                   + "JOIN categories c ON p.category_id = c.id "
                   + "LEFT JOIN product_variants pv ON p.id = pv.product_id "
                   + "WHERE p.status = 1 AND p.category_id = ? AND p.id <> ? "
                   + "GROUP BY p.id, p.category_id, c.name, p.name, p.material, p.description, p.price, p.image_url, p.status, p.created_at "
                   + "ORDER BY p.id DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, categoryId);
            ps.setInt(2, excludeProductId);
            ps.setInt(3, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapProduct(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Product findById(int id) {
        String sql = "SELECT p.id, p.category_id, c.name AS category_name, p.name, p.material, "
                   + "p.description, p.price, p.image_url, p.status, "
                   + "COALESCE(SUM(pv.stock_quantity), 0) AS total_stock "
                   + "FROM products p "
                   + "JOIN categories c ON p.category_id = c.id "
                   + "LEFT JOIN product_variants pv ON p.id = pv.product_id "
                   + "WHERE p.id = ? "
                   + "GROUP BY p.id, p.category_id, c.name, p.name, p.material, p.description, p.price, p.image_url, p.status";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Product p = mapProduct(rs);
                    p.setVariants(findVariantsByProductId(conn, id));
                    return p;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<ProductVariant> findVariantsByProductId(int productId) {
        try (Connection conn = DBConnection.getConnection()) {
            return findVariantsByProductId(conn, productId);
        } catch (SQLException e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    private List<ProductVariant> findVariantsByProductId(Connection conn, int productId) throws SQLException {
        List<ProductVariant> list = new ArrayList<>();
        String sql = "SELECT id, product_id, color, size, stock_quantity "
                   + "FROM product_variants WHERE product_id = ? ORDER BY color ASC, size ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new ProductVariant(
                            rs.getInt("id"),
                            rs.getInt("product_id"),
                            rs.getString("color"),
                            rs.getString("size"),
                            rs.getInt("stock_quantity")));
                }
            }
        }
        return list;
    }

    /** Lấy thông tin sản phẩm + biến thể để thêm vào giỏ hàng. */
    public CartItem findVariantWithProduct(int variantId) {
        String sql = "SELECT pv.id AS variant_id, pv.color, pv.size, pv.stock_quantity, "
                   + "p.id AS product_id, p.name AS product_name, p.price, p.image_url "
                   + "FROM product_variants pv "
                   + "JOIN products p ON pv.product_id = p.id "
                   + "WHERE pv.id = ? AND p.status = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    CartItem item = new CartItem();
                    item.setVariantId(rs.getInt("variant_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setProductName(rs.getString("product_name"));
                    item.setImageUrl(rs.getString("image_url"));
                    item.setColor(rs.getString("color"));
                    item.setSize(rs.getString("size"));
                    item.setUnitPrice(rs.getLong("price"));
                    item.setMaxStock(rs.getInt("stock_quantity"));
                    return item;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /** Thêm sản phẩm mới cùng 1 biến thể khởi tạo trong cùng transaction. */
    public int insertProduct(Product p, String defaultColor, String defaultSize, int defaultStock) throws SQLException {
        String insertProductSql = "INSERT INTO products (category_id, name, material, description, price, image_url, status) "
                                + "VALUES (?, ?, ?, ?, ?, ?, 1)";
        String insertVariantSql = "INSERT INTO product_variants (product_id, color, size, stock_quantity) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int productId;
                try (PreparedStatement ps = conn.prepareStatement(insertProductSql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, p.getCategoryId());
                    ps.setString(2, p.getName());
                    ps.setString(3, p.getMaterial());
                    ps.setString(4, p.getDescription());
                    ps.setLong(5, p.getPrice());
                    ps.setString(6, p.getImageUrl());
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException("Không lấy được ID sản phẩm mới");
                        }
                        productId = keys.getInt(1);
                    }
                }
                try (PreparedStatement psVar = conn.prepareStatement(insertVariantSql)) {
                    psVar.setInt(1, productId);
                    psVar.setString(2, defaultColor);
                    psVar.setString(3, defaultSize);
                    psVar.setInt(4, Math.max(0, defaultStock));
                    psVar.executeUpdate();
                }
                conn.commit();
                return productId;
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public boolean updateProduct(Product p) {
        String sql = "UPDATE products SET category_id = ?, name = ?, material = ?, description = ?, price = ?, image_url = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getCategoryId());
            ps.setString(2, p.getName());
            ps.setString(3, p.getMaterial());
            ps.setString(4, p.getDescription());
            ps.setLong(5, p.getPrice());
            ps.setString(6, p.getImageUrl());
            ps.setInt(7, p.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean toggleStatus(int id) {
        String sql = "UPDATE products SET status = 1 - status WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean addOrUpdateVariant(int productId, String color, String size, int stockQuantity) {
        int safeStock = Math.max(0, stockQuantity);
        String sql = "INSERT INTO product_variants (product_id, color, size, stock_quantity) VALUES (?, ?, ?, ?) "
                   + "ON DUPLICATE KEY UPDATE stock_quantity = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, productId);
            ps.setString(2, color);
            ps.setString(3, size);
            ps.setInt(4, safeStock);
            ps.setInt(5, safeStock);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int countActiveProducts() {
        String sql = "SELECT COUNT(*) FROM products WHERE status = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Product mapProduct(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setCategoryId(rs.getInt("category_id"));
        p.setCategoryName(rs.getString("category_name"));
        p.setName(rs.getString("name"));
        p.setMaterial(rs.getString("material"));
        p.setDescription(rs.getString("description"));
        p.setPrice(rs.getLong("price"));
        p.setImageUrl(rs.getString("image_url"));
        p.setStatus(rs.getInt("status") == 1);
        p.setTotalStock(rs.getInt("total_stock"));
        return p;
    }
}

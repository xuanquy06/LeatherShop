<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bean.ProductVariant" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Quản lý sản phẩm | LEATHER SHOP");
    String ctx = request.getContextPath();
    String msg = (String) session.getAttribute("ADMIN_MSG");
    String msgType = (String) session.getAttribute("ADMIN_MSG_TYPE");
    if (msg != null) {
        session.removeAttribute("ADMIN_MSG");
        session.removeAttribute("ADMIN_MSG_TYPE");
    }
    @SuppressWarnings("unchecked")
    List<Product> products = (List<Product>) request.getAttribute("PRODUCTS");
    @SuppressWarnings("unchecked")
    List<Category> categories = (List<Category>) request.getAttribute("CATEGORIES");
    Product editProduct = (Product) request.getAttribute("EDIT_PRODUCT");
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="admin-hero">
    <div>
        <h2>Quản Lý Sản Phẩm &amp; Biến Thể Kho</h2>
        <p>Thêm mẫu đồ da mới, cập nhật giá bán, ẩn/hiện sản phẩm và điều chỉnh tồn kho từng màu/size</p>
    </div>
    <% if (editProduct != null) { %>
        <a href="<%= ctx %>/admin/products" class="btn btn-gold btn-sm">+ Thêm sản phẩm mới</a>
    <% } %>
</div>

<div class="admin-nav">
    <a href="<%= ctx %>/admin" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
        Tổng quan
    </a>
    <a href="<%= ctx %>/admin/products" class="admin-tab active">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        Sản phẩm &amp; Kho
    </a>
    <a href="<%= ctx %>/admin/orders" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        Đơn hàng
    </a>
    <a href="<%= ctx %>/admin/stats" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
        Thống kê
    </a>
</div>

<% if (msg != null && !msg.isEmpty()) { %>
    <div class="alert <%= "error".equals(msgType) ? "alert-error" : "alert-success" %>">
        <span><%= HtmlUtil.escape(msg) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<div class="admin-two-col">
    <div>
        <div class="card">
            <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 16px;">
                <%= editProduct != null ? "Cập Nhật Sản Phẩm #" + editProduct.getId() : "Thêm Sản Phẩm Đồ Da Mới" %>
            </h3>
            <form action="<%= ctx %>/admin/products" method="post" class="form-stack">
                <input type="hidden" name="action" value="<%= editProduct != null ? "update" : "create" %>">
                <% if (editProduct != null) { %>
                    <input type="hidden" name="id" value="<%= editProduct.getId() %>">
                <% } %>

                <div class="form-group">
                    <label>Danh mục *</label>
                    <select name="categoryId" required>
                        <% if (categories != null) {
                               for (Category c : categories) {
                                   boolean sel = editProduct != null && editProduct.getCategoryId() == c.getId(); %>
                            <option value="<%= c.getId() %>" <%= sel ? "selected" : "" %>><%= HtmlUtil.escape(c.getName()) %></option>
                        <%     }
                           } %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Tên sản phẩm *</label>
                    <input type="text" name="name" required value="<%= editProduct != null ? HtmlUtil.escape(editProduct.getName()) : "" %>">
                </div>

                <div class="form-group">
                    <label>Chất liệu da *</label>
                    <input type="text" name="material" required value="<%= editProduct != null ? HtmlUtil.escape(editProduct.getMaterial()) : "" %>" placeholder="vd: Da bò thật nguyên tấm">
                </div>

                <div class="form-group">
                    <label>Giá bán (VNĐ) *</label>
                    <input type="number" name="price" min="1000" step="1000" required value="<%= editProduct != null ? editProduct.getPrice() : "" %>">
                </div>

                <div class="form-group">
                    <label>Đường dẫn hình ảnh</label>
                    <input type="text" name="imageUrl" value="<%= editProduct != null ? HtmlUtil.escape(editProduct.getImageUrl()) : "assets/images/products/sp-1.webp" %>">
                </div>

                <div class="form-group">
                    <label>Mô tả chi tiết</label>
                    <textarea name="description" rows="3"><%= editProduct != null ? HtmlUtil.escape(editProduct.getDescription()) : "" %></textarea>
                </div>

                <% if (editProduct == null) { %>
                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 10px;">
                        <div class="form-group">
                            <label>Màu khởi tạo *</label>
                            <input type="text" name="color" required value="Đen">
                        </div>
                        <div class="form-group">
                            <label>Size *</label>
                            <input type="text" name="size" required value="FreeSize">
                        </div>
                        <div class="form-group">
                            <label>Tồn kho *</label>
                            <input type="number" name="stockQuantity" min="0" required value="10">
                        </div>
                    </div>
                <% } %>

                <div style="display: flex; gap: 8px; flex-wrap: wrap;">
                    <button type="submit" class="btn btn-primary">
                        <%= editProduct != null ? "Lưu thay đổi" : "Thêm sản phẩm" %>
                    </button>
                    <% if (editProduct != null) { %>
                        <a href="<%= ctx %>/admin/products" class="btn btn-outline">Hủy sửa</a>
                    <% } %>
                </div>
            </form>
        </div>

        <% if (editProduct != null) { %>
            <div class="card">
                <h3 style="font-size: 0.96rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 12px;">
                    Biến Thể Màu / Size (#<%= editProduct.getId() %>)
                </h3>
                <div class="table-wrap" style="margin-bottom: 16px;">
                    <table>
                        <thead>
                            <tr>
                                <th>Màu sắc</th>
                                <th>Size</th>
                                <th>Tồn kho</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (ProductVariant v : editProduct.getVariants()) { %>
                                <tr>
                                    <td><%= HtmlUtil.escape(v.getColor()) %></td>
                                    <td><%= HtmlUtil.escape(v.getSize()) %></td>
                                    <td>
                                        <span class="badge <%= v.getStockQuantity() == 0 ? "badge-cancelled" : (v.getStockQuantity() <= 5 ? "badge-pending" : "badge-completed") %>">
                                            <%= v.getStockQuantity() %>
                                        </span>
                                    </td>
                                    <td style="text-align: right;">
                                        <button type="button" class="btn btn-outline btn-sm"
                                                data-color="<%= HtmlUtil.escape(v.getColor()) %>"
                                                data-size="<%= HtmlUtil.escape(v.getSize()) %>"
                                                data-stock="<%= v.getStockQuantity() %>"
                                                onclick="fillVariantForm(this)">Chọn</button>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                <form action="<%= ctx %>/admin/products" method="post" class="form-stack">
                    <input type="hidden" name="action" value="saveVariant">
                    <input type="hidden" name="productId" value="<%= editProduct.getId() %>">
                    <p style="font-size: 0.85rem; color: var(--muted);">Thêm biến thể mới hoặc bấm <strong>Chọn</strong> để cập nhật tồn kho:</p>
                    <div style="display: grid; grid-template-columns: 1fr 1fr 0.8fr; gap: 8px;">
                        <input type="text" id="variantColorInput" name="color" placeholder="Màu (vd: Đen)" required>
                        <input type="text" id="variantSizeInput" name="size" placeholder="Size (vd: 41)" required>
                        <input type="number" id="variantStockInput" name="stockQuantity" min="0" placeholder="Kho" required>
                    </div>
                    <button type="submit" class="btn btn-gold btn-sm">Lưu biến thể</button>
                </form>
            </div>
        <% } %>
    </div>

    <div class="card table-wrap">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 14px;">
            Danh Sách Sản Phẩm (<%= products != null ? products.size() : 0 %>)
        </h3>
        <table>
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Giá bán</th>
                    <th>Tổng kho</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <% if (products != null) {
                       for (Product p : products) { %>
                    <tr>
                        <td>
                            <div style="display: flex; align-items: center; gap: 10px;">
                                <img src="<%= ctx %>/<%= HtmlUtil.escape(p.getImageUrl()) %>" alt=""
                                     style="width: 52px; height: 40px; object-fit: cover; border: 1px solid var(--border); flex-shrink: 0;">
                                <div>
                                    <strong><%= HtmlUtil.escape(p.getName()) %></strong><br>
                                    <small style="color: var(--muted);">#<%= p.getId() %> · <%= HtmlUtil.escape(p.getCategoryName()) %></small>
                                </div>
                            </div>
                        </td>
                        <td class="price" style="font-size: 0.95rem;"><%= HtmlUtil.formatVnd(p.getPrice()) %></td>
                        <td><strong><%= p.getTotalStock() %></strong></td>
                        <td>
                            <span class="badge <%= p.isStatus() ? "badge-completed" : "badge-cancelled" %>">
                                <%= p.isStatus() ? "Đang bán" : "Đang ẩn" %>
                            </span>
                        </td>
                        <td>
                            <div style="display: flex; gap: 6px; flex-wrap: wrap;">
                                <a href="<%= ctx %>/admin/products?editId=<%= p.getId() %>" class="btn btn-outline btn-sm">Sửa / Kho</a>
                                <form action="<%= ctx %>/admin/products" method="post">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="id" value="<%= p.getId() %>">
                                    <button type="submit" class="btn btn-sm <%= p.isStatus() ? "btn-danger" : "btn-gold" %>">
                                        <%= p.isStatus() ? "Ẩn" : "Hiện" %>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                <%     }
                   } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

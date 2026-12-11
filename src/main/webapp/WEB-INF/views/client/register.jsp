<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Đăng ký tài khoản | LEATHER SHOP");
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("ERROR");
    String fullName = (String) request.getAttribute("FULL_NAME");
    String email = (String) request.getAttribute("EMAIL");
    String phone = (String) request.getAttribute("PHONE");
    String address = (String) request.getAttribute("ADDRESS");
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="auth-split">
    <aside class="auth-aside">
        <div>
            <span class="hero-kicker">Leather Shop Member</span>
            <h2>Tham Gia Cùng Chúng Tôi</h2>
            <p>Tạo tài khoản để lưu địa chỉ nhận hàng, đặt mua sản phẩm nhanh gọn và theo dõi lịch sử đơn hàng trực tuyến.</p>
        </div>
        <div class="auth-aside-img">
            <img src="<%= ctx %>/assets/images/products/sp-3.webp" alt="Túi da Leather Shop">
        </div>
    </aside>

    <div class="auth-panel">
        <h1>Đăng Ký Tài Khoản</h1>
        <p class="auth-sub">Điền thông tin cá nhân để tạo tài khoản khách hàng</p>

        <% if (error != null) { %>
            <div class="alert alert-error">
                <span><%= HtmlUtil.escape(error) %></span>
                <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
            </div>
        <% } %>

        <form action="<%= ctx %>/register" method="post" class="form-stack">
            <div class="form-group">
                <label for="fullName">Họ và tên *</label>
                <input type="text" id="fullName" name="fullName" required value="<%= HtmlUtil.escape(fullName) %>" placeholder="Nguyễn Văn A">
            </div>
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" required value="<%= HtmlUtil.escape(email) %>" placeholder="email@example.com">
            </div>
            <div class="form-group">
                <label for="password">Mật khẩu (tối thiểu 6 ký tự) *</label>
                <input type="password" id="password" name="password" required minlength="6" placeholder="••••••••">
            </div>
            <div class="form-group">
                <label for="phone">Số điện thoại</label>
                <input type="text" id="phone" name="phone" value="<%= HtmlUtil.escape(phone) %>" placeholder="09xx xxx xxx">
            </div>
            <div class="form-group">
                <label for="address">Địa chỉ giao hàng mặc định</label>
                <input type="text" id="address" name="address" value="<%= HtmlUtil.escape(address) %>" placeholder="Số nhà, đường, quận/huyện, tỉnh/thành">
            </div>
            <button type="submit" class="btn btn-primary btn-lg">Tạo tài khoản</button>
        </form>

        <p style="margin-top: 18px; font-size: 0.9rem; color: var(--muted);">
            Đã có tài khoản? <a href="<%= ctx %>/login" style="color: var(--th-red); font-weight: 700; text-decoration: underline;">Đăng nhập ngay</a>
        </p>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

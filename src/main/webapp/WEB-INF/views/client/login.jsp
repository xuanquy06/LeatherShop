<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="util.HtmlUtil" %>
<%
    request.setAttribute("PAGE_TITLE", "Đăng nhập | LEATHER SHOP");
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("ERROR");
    String email = (String) request.getAttribute("EMAIL");
    String registered = request.getParameter("registered");
    String urlError = request.getParameter("error");
    String redirect = request.getParameter("redirect");
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="auth-split">
    <aside class="auth-aside">
        <div>
            <span class="hero-kicker">Leather Shop Member</span>
            <h2>Chào Mừng Trở Lại</h2>
            <p>Đăng nhập để theo dõi trạng thái đơn hàng, đặt mua nhanh chóng và trải nghiệm các sản phẩm đồ da thủ công mới nhất.</p>
        </div>
        <div class="auth-aside-img">
            <img src="<%= ctx %>/assets/images/products/sp-1.webp" alt="Giày Loafer Leather Shop">
        </div>
    </aside>

    <div class="auth-panel">
        <h1>Đăng Nhập</h1>
        <p class="auth-sub">Nhập email và mật khẩu tài khoản của bạn</p>

        <% if ("1".equals(registered)) { %>
            <div class="alert alert-success">
                <span>Đăng ký thành công! Mời bạn đăng nhập để tiếp tục.</span>
                <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
            </div>
        <% } %>
        <% if ("admin_required".equals(urlError)) { %>
            <div class="alert alert-error">
                <span>Bạn cần đăng nhập bằng tài khoản Quản trị viên để truy cập khu vực quản trị.</span>
                <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
            </div>
        <% } %>
        <% if (error != null) { %>
            <div class="alert alert-error">
                <span><%= HtmlUtil.escape(error) %></span>
                <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
            </div>
        <% } %>

        <form action="<%= ctx %>/login" method="post" class="form-stack">
            <% if (redirect != null && !redirect.isEmpty()) { %>
                <input type="hidden" name="redirect" value="<%= HtmlUtil.escape(redirect) %>">
            <% } %>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required value="<%= HtmlUtil.escape(email) %>" placeholder="Nhập email của bạn">
            </div>
            <div class="form-group">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" required placeholder="Nhập mật khẩu">
            </div>
            <button type="submit" class="btn btn-primary btn-lg" style="margin-top: 4px;">Đăng nhập</button>
        </form>

        <p style="margin-top: 20px; font-size: 0.9rem; color: var(--muted);">
            Chưa có tài khoản? <a href="<%= ctx %>/register" style="color: var(--th-red); font-weight: 700; text-decoration: underline;">Tạo tài khoản mới</a>
        </p>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.bean.User" %>
<%@ page import="util.HtmlUtil" %>
<%
    User user = (User) session.getAttribute("USER");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login?redirect=profile");
        return;
    }
    request.setAttribute("PAGE_TITLE", "Thông tin tài khoản | LEATHER SHOP");
    String ctx = request.getContextPath();
    String msg = (String) session.getAttribute("PROFILE_MSG");
    String msgType = (String) session.getAttribute("PROFILE_MSG_TYPE");
    if (msg != null) {
        session.removeAttribute("PROFILE_MSG");
        session.removeAttribute("PROFILE_MSG_TYPE");
    }
%>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="section-header">
    <div>
        <span class="section-eyebrow">Thành Viên Leather Shop</span>
        <h2>Tài Khoản Của Tôi</h2>
    </div>
    <a href="<%= ctx %>/products" class="section-link">Tiếp tục mua sắm →</a>
</div>

<div class="admin-nav">
    <a href="<%= ctx %>/orders" class="admin-tab">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
        Lịch sử đơn hàng
    </a>
    <a href="<%= ctx %>/profile" class="admin-tab active">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
        Thông tin tài khoản
    </a>
</div>

<% if (msg != null && !msg.isEmpty()) { %>
    <div class="alert <%= "error".equals(msgType) ? "alert-error" : "alert-success" %>">
        <span><%= HtmlUtil.escape(msg) %></span>
        <button type="button" class="alert-close" onclick="dismissAlert(this)">&times;</button>
    </div>
<% } %>

<div class="stats-two-col">
    <div class="card">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 16px;">
            Thông Tin Cá Nhân
        </h3>
        <form action="<%= ctx %>/profile" method="post" class="form-stack">
            <input type="hidden" name="action" value="updateProfile">

            <div class="form-group">
                <label for="profileEmail">Email đăng nhập</label>
                <input type="email" id="profileEmail" value="<%= HtmlUtil.escape(user.getEmail()) %>" disabled style="background: var(--bg-studio); color: var(--ink-muted); cursor: not-allowed;">
            </div>

            <div class="form-group">
                <label for="fullName">Họ và tên *</label>
                <input type="text" id="fullName" name="fullName" required value="<%= HtmlUtil.escape(user.getFullName()) %>">
            </div>

            <div class="form-group">
                <label for="phone">Số điện thoại</label>
                <input type="text" id="phone" name="phone" value="<%= HtmlUtil.escape(user.getPhone()) %>" placeholder="09xx xxx xxx">
            </div>

            <div class="form-group">
                <label for="address">Địa chỉ giao hàng mặc định</label>
                <textarea id="address" name="address" rows="3" placeholder="Số nhà, đường, quận/huyện, tỉnh/thành"><%= HtmlUtil.escape(user.getAddress()) %></textarea>
            </div>

            <button type="submit" class="btn btn-primary">Lưu thông tin</button>
        </form>
    </div>

    <div class="card">
        <h3 style="font-size: 1rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--th-navy); margin-bottom: 16px;">
            Đổi Mật Khẩu
        </h3>
        <form action="<%= ctx %>/profile" method="post" class="form-stack">
            <input type="hidden" name="action" value="changePassword">

            <div class="form-group">
                <label for="currentPassword">Mật khẩu hiện tại *</label>
                <input type="password" id="currentPassword" name="currentPassword" required placeholder="••••••••">
            </div>

            <div class="form-group">
                <label for="newPassword">Mật khẩu mới (tối thiểu 6 ký tự) *</label>
                <input type="password" id="newPassword" name="newPassword" required minlength="6" placeholder="••••••••">
            </div>

            <div class="form-group">
                <label for="confirmPassword">Nhập lại mật khẩu mới *</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6" placeholder="••••••••">
            </div>

            <button type="submit" class="btn btn-pine">Cập nhật mật khẩu</button>
        </form>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

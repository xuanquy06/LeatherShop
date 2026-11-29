<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.CartItem" %>
<%@ page import="model.bean.User" %>
<%@ page import="util.HtmlUtil" %>
<%
    String ctx = request.getContextPath();
    String pageTitle = (String) request.getAttribute("PAGE_TITLE");
    if (pageTitle == null || pageTitle.isEmpty()) {
        pageTitle = "Atelier Da - Đồ Da Thủ Công";
    }
    String reqUri = request.getRequestURI();
    User currentUser = (User) session.getAttribute("USER");
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> headerCart = (Map<Integer, CartItem>) session.getAttribute("CART");
    int cartCount = 0;
    if (headerCart != null) {
        for (CartItem ci : headerCart.values()) {
            cartCount += ci.getQuantity();
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= HtmlUtil.escape(pageTitle) %></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<div class="top-ribbon">
    <div class="container top-ribbon-inner">
        <span><strong>Miễn phí giao hàng</strong> toàn quốc cho đơn từ 1.000.000 đ</span>
        <span>Cam kết <strong>100% da bò thật</strong> · Bảo hành bề mặt da 24 tháng</span>
    </div>
</div>

<header class="site-header">
    <div class="container navbar">
        <a href="<%= ctx %>/home" class="brand">
            <span class="brand-mark">A</span>
            <span>
                <span class="brand-title">ATELIER DA</span>
                <span class="brand-sub">Giày tây · Túi da · Ví thủ công</span>
            </span>
        </a>

        <button type="button" class="nav-toggle" onclick="toggleMobileNav()" aria-label="Mở menu">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/>
            </svg>
        </button>

        <nav id="mainNavLinks" class="nav-links">
            <a href="<%= ctx %>/home" class="nav-link <%= reqUri.contains("home") ? "active" : "" %>">Trang chủ</a>
            <a href="<%= ctx %>/products" class="nav-link <%= reqUri.contains("product") ? "active" : "" %>">Sản phẩm</a>
            <a href="<%= ctx %>/cart" class="nav-link cart-link <%= reqUri.contains("cart") ? "active" : "" %>">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/>
                </svg>
                <span>Giỏ hàng</span>
                <span class="cart-badge"><%= cartCount %></span>
            </a>

            <span class="nav-divider"></span>

            <% if (currentUser != null) { %>
                <a href="<%= ctx %>/orders" class="nav-link <%= reqUri.contains("orders") && !reqUri.contains("/admin") ? "active" : "" %>">Đơn hàng</a>
                <% if (currentUser.isAdmin()) { %>
                    <a href="<%= ctx %>/admin" class="nav-link <%= reqUri.contains("/admin") ? "active" : "" %>" style="color: #DFBE86;">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                        </svg>
                        Quản trị
                    </a>
                <% } %>
                <span class="user-chip">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" style="width:15px;height:15px;">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                    </svg>
                    <%= HtmlUtil.escape(currentUser.getFullName()) %>
                </span>
                <a href="<%= ctx %>/logout" class="nav-link">Đăng xuất</a>
            <% } else { %>
                <a href="<%= ctx %>/login" class="nav-link <%= reqUri.contains("login") ? "active" : "" %>">Đăng nhập</a>
                <a href="<%= ctx %>/register" class="btn btn-gold btn-sm">Đăng ký</a>
            <% } %>
        </nav>
    </div>
</header>
<main>
<div class="container">

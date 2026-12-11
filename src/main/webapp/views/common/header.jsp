<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.CartItem" %>
<%@ page import="model.bean.User" %>
<%@ page import="util.HtmlUtil" %>
<%
    String ctx = request.getContextPath();
    String pageTitle = (String) request.getAttribute("PAGE_TITLE");
    if (pageTitle == null || pageTitle.isEmpty()) {
        pageTitle = "LEATHER SHOP | Đồ Da Thật Thủ Công";
    }
    boolean fullWidthPage = Boolean.TRUE.equals(request.getAttribute("FULL_WIDTH_PAGE"));
    String reqUri = request.getRequestURI();
    String catParam = request.getParameter("category");
    String currentQuery = request.getParameter("q");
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
    <meta name="description" content="Leather Shop - Chế tác đồ da bò thật nguyên tấm: giày tây nam, cặp công sở, ví da khâu tay và thắt lưng cao cấp.">
    <title><%= HtmlUtil.escape(pageTitle) %></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/css/style.css">
</head>
<body>
<a href="#mainContent" class="skip-link">Chuyển đến nội dung chính</a>

<div class="top-ribbon">
    <div class="container top-ribbon-inner">
        <span>&#10022; <strong>MÙA LỄ HỘI GIÁNG SINH</strong> &middot; MIỄN PHÍ GIAO HÀNG &amp; HỘP QUÀ ĐỒ DA CHO ĐƠN TỪ 1.000.000 Đ</span>
        <div class="top-ribbon-links">
            <a href="<%= ctx %>/products">Quà tặng Giáng sinh</a>
            <a href="<%= ctx %>/orders">Theo dõi đơn hàng</a>
            <% if (currentUser != null && currentUser.isAdmin()) { %>
                <a href="<%= ctx %>/admin">Quản trị viên</a>
            <% } %>
        </div>
    </div>
</div>

<header class="site-header">
    <div class="container header-main">
        <a href="<%= ctx %>/home" class="brand" aria-label="Leather Shop Trang chủ">
            <span class="brand-title">LEATHER SHOP</span>
            <span class="brand-xmas-dot" aria-hidden="true"></span>
        </a>

        <nav class="header-nav-center" aria-label="Điều hướng chính">
            <a href="<%= ctx %>/home" class="nav-link <%= reqUri.contains("home") ? "active" : "" %>">Trang chủ</a>
            <a href="<%= ctx %>/products" class="nav-link <%= reqUri.contains("product") && (catParam == null || catParam.isEmpty()) ? "active" : "" %>">Bộ sưu tập</a>
            <a href="<%= ctx %>/products?category=1" class="nav-link <%= "1".equals(catParam) ? "active" : "" %>">Giày da</a>
            <a href="<%= ctx %>/products?category=2" class="nav-link <%= "2".equals(catParam) ? "active" : "" %>">Túi xách</a>
            <a href="<%= ctx %>/products?category=3" class="nav-link <%= "3".equals(catParam) ? "active" : "" %>">Ví da</a>
            <a href="<%= ctx %>/products?category=4" class="nav-link <%= "4".equals(catParam) ? "active" : "" %>">Thắt lưng</a>
        </nav>

        <div class="header-utilities">
            <form action="<%= ctx %>/products" method="get" class="header-search" role="search">
                <input type="text" name="q" value="<%= HtmlUtil.escape(currentQuery) %>" placeholder="Tìm sản phẩm..." aria-label="Tìm kiếm sản phẩm">
                <button type="submit" aria-label="Tìm kiếm">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                    </svg>
                </button>
            </form>

            <% if (currentUser != null) { %>
                <% if (currentUser.isAdmin()) { %>
                    <a href="<%= ctx %>/admin" class="icon-action admin-action desktop-only-utility <%= reqUri.contains("/admin") ? "active" : "" %>">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                        </svg>
                        <span>Admin</span>
                    </a>
                <% } %>
                <a href="<%= ctx %>/orders" class="icon-action desktop-only-utility <%= reqUri.contains("orders") && !reqUri.contains("/admin") ? "active" : "" %>" title="Đơn hàng của tôi">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                    </svg>
                    <span class="icon-action-name"><%= HtmlUtil.escape(currentUser.getFullName()) %></span>
                </a>
                <a href="<%= ctx %>/logout" class="icon-action desktop-only-utility">Thoát</a>
            <% } else { %>
                <a href="<%= ctx %>/login" class="icon-action desktop-only-utility <%= reqUri.contains("login") ? "active" : "" %>">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                    </svg>
                    <span>Đăng nhập</span>
                </a>
            <% } %>

            <a href="<%= ctx %>/cart" class="icon-action cart-link <%= reqUri.contains("cart") ? "active" : "" %>" aria-label="Giỏ hàng (<%= cartCount %> sản phẩm)">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/>
                </svg>
                <span class="cart-badge <%= cartCount > 0 ? "has-items" : "" %>"><%= cartCount %></span>
            </a>

            <button type="button" id="navToggleBtn" class="nav-toggle" onclick="toggleMobileNav()" aria-label="Mở menu" aria-expanded="false">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="20" height="20">
                    <line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/>
                </svg>
            </button>
        </div>
    </div>

    <div id="mobileMenu" class="mobile-menu">
        <form action="<%= ctx %>/products" method="get" class="mobile-search" role="search">
            <input type="text" name="q" value="<%= HtmlUtil.escape(currentQuery) %>" placeholder="Tìm kiếm giày da, túi, ví...">
            <button type="submit" class="btn btn-primary btn-sm">Tìm</button>
        </form>
        <div class="mobile-menu-links">
            <a href="<%= ctx %>/home" class="<%= reqUri.contains("home") ? "active" : "" %>">Trang chủ</a>
            <a href="<%= ctx %>/products">Tất cả sản phẩm</a>
            <a href="<%= ctx %>/products?category=1">Giày da nam</a>
            <a href="<%= ctx %>/products?category=2">Túi xách &amp; Cặp công sở</a>
            <a href="<%= ctx %>/products?category=3">Ví da thủ công</a>
            <a href="<%= ctx %>/products?category=4">Thắt lưng da</a>
        </div>
        <div class="mobile-account">
            <% if (currentUser != null) { %>
                <a href="<%= ctx %>/orders" class="btn btn-outline btn-sm">Đơn hàng (<%= HtmlUtil.escape(currentUser.getFullName()) %>)</a>
                <% if (currentUser.isAdmin()) { %>
                    <a href="<%= ctx %>/admin" class="btn btn-red btn-sm">Quản trị</a>
                <% } %>
                <a href="<%= ctx %>/logout" class="btn btn-outline btn-sm">Đăng xuất</a>
            <% } else { %>
                <a href="<%= ctx %>/login" class="btn btn-primary btn-sm">Đăng nhập</a>
                <a href="<%= ctx %>/register" class="btn btn-outline btn-sm">Đăng ký</a>
            <% } %>
        </div>
    </div>
    <div class="festive-trim" aria-hidden="true"></div>
</header>

<main id="mainContent" class="<%= fullWidthPage ? "main-full" : "" %>">
<% if (!fullWidthPage) { %><div class="container"><% } %>

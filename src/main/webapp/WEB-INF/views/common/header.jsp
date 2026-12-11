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
    boolean isCheckoutPage = reqUri.contains("checkout");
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
    <link rel="stylesheet" href="<%= ctx %>/assets/css/style.css?v=20261211s">
</head>
<body>
<a href="#mainContent" class="skip-link">Chuyển đến nội dung chính</a>

<div class="top-ribbon">
    <div class="container top-ribbon-inner">
        <span class="top-ribbon-text">
            <svg class="ribbon-star" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
            <strong>MÙA LỄ HỘI GIÁNG SINH</strong>
            <svg class="ribbon-star" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
            ĐỒ DA BÒ THẬT NGUYÊN TẤM
            <svg class="ribbon-star" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
            THANH TOÁN KHI NHẬN HÀNG
        </span>
        <div class="top-ribbon-links">
            <a href="<%= ctx %>/orders">Theo dõi đơn hàng</a>
        </div>
    </div>
</div>

<header class="site-header">
    <div class="container header-main">
        <a href="<%= ctx %>/home" class="brand" aria-label="Leather Shop Trang chủ">
            <span class="brand-title">LEATHER SHOP</span>
            <svg class="brand-xmas-tree" viewBox="0 0 24 24" aria-hidden="true">
                <path d="M12 0.8L12.9 2.5L14.6 3.4L12.9 4.3L12 6L11.1 4.3L9.4 3.4L11.1 2.5Z" fill="#D9A45B"/>
                <path d="M12 5.2L7.8 10.6H10L6.4 15H9L5 19.4H19L15 15H17.6L14 10.6H16.2Z" fill="#17593C"/>
                <rect x="10.4" y="19.4" width="3.2" height="3.2" rx="0.5" fill="#8E4B26"/>
                <circle cx="12" cy="9.2" r="0.95" fill="#F2C46D"/>
                <circle cx="10.2" cy="13.5" r="1.05" fill="#B91C28"/>
                <circle cx="14.2" cy="17" r="1.1" fill="#B91C28"/>
                <circle cx="9.2" cy="17.4" r="0.95" fill="#F2C46D"/>
            </svg>
        </a>

        <nav class="header-nav-center" aria-label="Điều hướng chính">
            <a href="<%= ctx %>/home" class="nav-link <%= reqUri.contains("home") ? "active" : "" %>">Trang chủ</a>
            <% if (!isCheckoutPage) { %>
                <div class="nav-dropdown" id="catMenu">
                    <a href="<%= ctx %>/products"
                       id="catMenuBtn"
                       class="nav-link nav-dropdown-trigger <%= reqUri.contains("product") && !reqUri.contains("/admin") ? "active" : "" %>"
                       aria-haspopup="true"
                       aria-expanded="false"
                       aria-controls="catMenuDropdown">
                        <span>Danh mục</span>
                        <svg class="nav-dropdown-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <polyline points="6 9 12 15 18 9"/>
                        </svg>
                    </a>
                    <div class="cat-dropdown" id="catMenuDropdown" role="menu">
                        <a href="<%= ctx %>/products" class="cat-dropdown-item is-all <%= reqUri.contains("product") && !reqUri.contains("/admin") && (catParam == null || catParam.isEmpty()) ? "active" : "" %>" role="menuitem">Tất cả sản phẩm</a>
                        <a href="<%= ctx %>/products?category=1" class="cat-dropdown-item <%= "1".equals(catParam) ? "active" : "" %>" role="menuitem">Giày da nam</a>
                        <a href="<%= ctx %>/products?category=2" class="cat-dropdown-item <%= "2".equals(catParam) ? "active" : "" %>" role="menuitem">Cặp da công sở</a>
                        <a href="<%= ctx %>/products?category=3" class="cat-dropdown-item <%= "3".equals(catParam) ? "active" : "" %>" role="menuitem">Túi đeo chéo nam</a>
                        <a href="<%= ctx %>/products?category=4" class="cat-dropdown-item <%= "4".equals(catParam) ? "active" : "" %>" role="menuitem">Ví da nam</a>
                        <a href="<%= ctx %>/products?category=5" class="cat-dropdown-item <%= "5".equals(catParam) ? "active" : "" %>" role="menuitem">Thắt lưng da</a>
                        <a href="<%= ctx %>/products?category=6" class="cat-dropdown-item <%= "6".equals(catParam) ? "active" : "" %>" role="menuitem">Balo da nam</a>
                        <a href="<%= ctx %>/products?category=7" class="cat-dropdown-item <%= "7".equals(catParam) ? "active" : "" %>" role="menuitem">Túi du lịch da</a>
                        <a href="<%= ctx %>/products?category=8" class="cat-dropdown-item <%= "8".equals(catParam) ? "active" : "" %>" role="menuitem">Phụ kiện đồ da</a>
                    </div>
                </div>
            <% } %>
        </nav>

        <div class="header-utilities">
            <% if (!isCheckoutPage) { %>
                <form action="<%= ctx %>/products" method="get" class="header-search" role="search">
                    <input type="text" name="q" value="<%= HtmlUtil.escape(currentQuery) %>" placeholder="Tìm sản phẩm..." aria-label="Tìm kiếm sản phẩm">
                    <button type="submit" aria-label="Tìm kiếm">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                        </svg>
                    </button>
                </form>
            <% } %>

            <% if (currentUser != null) {
                   boolean accountActive = reqUri.contains("/admin") || reqUri.contains("profile") || reqUri.contains("orders"); %>
                <div class="user-menu desktop-only-utility" id="userMenu">
                    <button type="button"
                            id="userMenuBtn"
                            class="icon-action user-menu-trigger <%= accountActive ? "active" : "" %>"
                            onclick="toggleUserMenu(event)"
                            aria-haspopup="true"
                            aria-expanded="false"
                            aria-controls="userMenuDropdown">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                        </svg>
                        <span class="icon-action-name"><%= HtmlUtil.escape(currentUser.getFullName()) %></span>
                        <svg class="user-menu-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <polyline points="6 9 12 15 18 9"/>
                        </svg>
                    </button>
                    <div class="user-dropdown" id="userMenuDropdown" role="menu">
                        <div class="user-dropdown-head">
                            <strong><%= HtmlUtil.escape(currentUser.getFullName()) %></strong>
                            <span><%= HtmlUtil.escape(currentUser.getEmail()) %></span>
                        </div>
                        <% if (currentUser.isAdmin()) { %>
                            <a href="<%= ctx %>/admin" class="user-dropdown-item is-admin <%= reqUri.contains("/admin") ? "active" : "" %>" role="menuitem">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                                </svg>
                                <span>Trang quản trị</span>
                            </a>
                        <% } %>
                        <a href="<%= ctx %>/orders" class="user-dropdown-item <%= reqUri.contains("orders") && !reqUri.contains("/admin") ? "active" : "" %>" role="menuitem">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/>
                            </svg>
                            <span>Lịch sử đơn hàng</span>
                        </a>
                        <a href="<%= ctx %>/profile" class="user-dropdown-item <%= reqUri.contains("profile") ? "active" : "" %>" role="menuitem">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                            </svg>
                            <span>Thông tin tài khoản</span>
                        </a>
                        <div class="user-dropdown-divider" role="separator"></div>
                        <a href="<%= ctx %>/logout" class="user-dropdown-item is-logout" role="menuitem">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>
                            </svg>
                            <span>Đăng xuất</span>
                        </a>
                    </div>
                </div>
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
            <a href="<%= ctx %>/products" class="<%= reqUri.contains("product") && !reqUri.contains("/admin") && (catParam == null || catParam.isEmpty()) ? "active" : "" %>">Tất cả sản phẩm</a>
            <a href="<%= ctx %>/products?category=1" class="<%= "1".equals(catParam) ? "active" : "" %>">Giày da nam</a>
            <a href="<%= ctx %>/products?category=2" class="<%= "2".equals(catParam) ? "active" : "" %>">Cặp da công sở</a>
            <a href="<%= ctx %>/products?category=3" class="<%= "3".equals(catParam) ? "active" : "" %>">Túi đeo chéo nam</a>
            <a href="<%= ctx %>/products?category=4" class="<%= "4".equals(catParam) ? "active" : "" %>">Ví da nam</a>
            <a href="<%= ctx %>/products?category=5" class="<%= "5".equals(catParam) ? "active" : "" %>">Thắt lưng da</a>
            <a href="<%= ctx %>/products?category=6" class="<%= "6".equals(catParam) ? "active" : "" %>">Balo da nam</a>
            <a href="<%= ctx %>/products?category=7" class="<%= "7".equals(catParam) ? "active" : "" %>">Túi du lịch da</a>
            <a href="<%= ctx %>/products?category=8" class="<%= "8".equals(catParam) ? "active" : "" %>">Phụ kiện đồ da</a>
        </div>
        <div class="mobile-account">
            <% if (currentUser != null) { %>
                <a href="<%= ctx %>/profile" class="btn btn-outline btn-sm">Tài khoản (<%= HtmlUtil.escape(currentUser.getFullName()) %>)</a>
                <a href="<%= ctx %>/orders" class="btn btn-outline btn-sm">Đơn hàng</a>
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

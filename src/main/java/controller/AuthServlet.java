package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.User;
import model.bo.UserBO;

@WebServlet({"/login", "/register", "/logout"})
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserBO userBO = new UserBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if ("/logout".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }
        if ("/register".equals(path)) {
            request.getRequestDispatcher("/WEB-INF/views/client/register.jsp").forward(request, response);
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/client/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if ("/register".equals(path)) {
            handleRegister(request, response);
        } else {
            handleLogin(request, response);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String redirect = request.getParameter("redirect");

        User user = userBO.login(email, password);
        if (user == null) {
            request.setAttribute("ERROR", "Email hoặc mật khẩu không chính xác.");
            request.setAttribute("EMAIL", email != null ? email : "");
            request.getRequestDispatcher("/WEB-INF/views/client/login.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        if (!session.isNew()) {
            request.changeSessionId();
        }
        user.setPassword(null);
        session.setAttribute("USER", user);

        if ("checkout".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/checkout");
        } else if ("orders".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/orders");
        } else if ("profile".equals(redirect)) {
            response.sendRedirect(request.getContextPath() + "/profile");
        } else if (user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/admin");
        } else {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        String error = userBO.register(fullName, email, password, phone, address);
        if (error != null) {
            request.setAttribute("ERROR", error);
            request.setAttribute("FULL_NAME", fullName);
            request.setAttribute("EMAIL", email);
            request.setAttribute("PHONE", phone);
            request.setAttribute("ADDRESS", address);
            request.getRequestDispatcher("/WEB-INF/views/client/register.jsp").forward(request, response);
            return;
        }

        response.sendRedirect(request.getContextPath() + "/login?registered=1");
    }
}

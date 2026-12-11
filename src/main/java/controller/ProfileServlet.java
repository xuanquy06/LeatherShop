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

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserBO userBO = new UserBO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("USER") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=profile");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("USER") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=profile");
            return;
        }

        String action = request.getParameter("action");
        String msg;
        boolean isError;

        if ("updateProfile".equals(action)) {
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String err = userBO.updateProfile(user, fullName, phone, address);
            isError = (err != null);
            msg = !isError ? "Đã cập nhật thông tin tài khoản thành công." : err;
        } else if ("changePassword".equals(action)) {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");
            String err = userBO.changePassword(user.getId(), currentPassword, newPassword, confirmPassword);
            isError = (err != null);
            msg = !isError ? "Đã đổi mật khẩu thành công." : err;
        } else {
            isError = true;
            msg = "Thao tác không hợp lệ.";
        }

        session.setAttribute("PROFILE_MSG", msg);
        session.setAttribute("PROFILE_MSG_TYPE", isError ? "error" : "success");
        response.sendRedirect(request.getContextPath() + "/profile");
    }
}

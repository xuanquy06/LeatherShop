package model.bo;

import model.bean.User;
import model.dao.UserDAO;
import util.PasswordUtil;

public class UserBO {
    private final UserDAO userDAO = new UserDAO();

    public User login(String email, String rawPassword) {
        if (email == null || rawPassword == null || email.trim().isEmpty() || rawPassword.isEmpty()) {
            return null;
        }
        return userDAO.findByEmailAndPassword(email.trim().toLowerCase(), PasswordUtil.sha256(rawPassword));
    }

    /**
     * Đăng ký tài khoản khách hàng mới. Trả về null nếu thành công, hoặc thông báo lỗi nếu thất bại.
     */
    public String register(String fullName, String email, String rawPassword, String phone, String address) {
        if (fullName == null || fullName.trim().isEmpty()) {
            return "Vui lòng nhập họ và tên.";
        }
        if (email == null || !email.trim().contains("@")) {
            return "Email không hợp lệ.";
        }
        if (rawPassword == null || rawPassword.length() < 6) {
            return "Mật khẩu phải có ít nhất 6 ký tự.";
        }
        String normalizedEmail = email.trim().toLowerCase();
        if (userDAO.existsByEmail(normalizedEmail)) {
            return "Email này đã được đăng ký.";
        }

        User user = new User();
        user.setFullName(fullName.trim());
        user.setEmail(normalizedEmail);
        user.setPassword(PasswordUtil.sha256(rawPassword));
        user.setPhone(phone != null ? phone.trim() : "");
        user.setAddress(address != null ? address.trim() : "");
        user.setRole("CUSTOMER");

        if (!userDAO.insert(user)) {
            return "Không thể tạo tài khoản lúc này. Vui lòng kiểm tra kết nối MySQL.";
        }
        return null;
    }

    public String updateProfile(User user, String fullName, String phone, String address) {
        if (user == null) {
            return "Phiên đăng nhập đã hết hạn.";
        }
        if (fullName == null || fullName.trim().isEmpty()) {
            return "Vui lòng nhập họ và tên.";
        }
        String cleanName = fullName.trim();
        String cleanPhone = phone != null ? phone.trim() : "";
        String cleanAddress = address != null ? address.trim() : "";

        if (!userDAO.updateProfile(user.getId(), cleanName, cleanPhone, cleanAddress)) {
            return "Không thể cập nhật thông tin tài khoản.";
        }
        user.setFullName(cleanName);
        user.setPhone(cleanPhone);
        user.setAddress(cleanAddress);
        return null;
    }

    public String changePassword(int userId, String currentPassword, String newPassword, String confirmPassword) {
        if (currentPassword == null || currentPassword.isEmpty()) {
            return "Vui lòng nhập mật khẩu hiện tại.";
        }
        if (newPassword == null || newPassword.length() < 6) {
            return "Mật khẩu mới phải có ít nhất 6 ký tự.";
        }
        if (!newPassword.equals(confirmPassword)) {
            return "Mật khẩu nhập lại không khớp.";
        }
        if (newPassword.equals(currentPassword)) {
            return "Mật khẩu mới phải khác mật khẩu hiện tại.";
        }
        boolean ok = userDAO.updatePassword(
                userId,
                PasswordUtil.sha256(currentPassword),
                PasswordUtil.sha256(newPassword));
        return ok ? null : "Mật khẩu hiện tại không chính xác.";
    }
}

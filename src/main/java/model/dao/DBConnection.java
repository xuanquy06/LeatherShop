package model.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Cung cấp kết nối JDBC tới MySQL (XAMPP) cho toàn bộ tầng DAO.
 * Nạp MySQL JDBC Driver một lần duy nhất khi nạp lớp để tối ưu hiệu năng.
 */
public final class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/leather_shop?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh";
    private static final String USER = "root";
    private static final String PASSWORD = "";
    private static final Throwable DRIVER_LOAD_ERROR;

    static {
        Throwable err = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            err = e;
        }
        DRIVER_LOAD_ERROR = err;
    }

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {
        if (DRIVER_LOAD_ERROR != null) {
            throw new SQLException("Không tìm thấy MySQL JDBC Driver trong WEB-INF/lib", DRIVER_LOAD_ERROR);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}

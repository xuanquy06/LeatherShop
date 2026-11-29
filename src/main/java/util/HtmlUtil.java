package util;

import java.text.NumberFormat;
import java.util.Locale;

/**
 * Tiện ích định dạng hiển thị HTML an toàn và tiền tệ VNĐ cho JSP.
 */
public final class HtmlUtil {

    private HtmlUtil() {
    }

    /** Escape các ký tự HTML đặc biệt để tránh XSS khi render dữ liệu người dùng. */
    public static String escape(String input) {
        if (input == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder(input.length() + 16);
        for (int i = 0; i < input.length(); i++) {
            char c = input.charAt(i);
            switch (c) {
                case '&':
                    sb.append("&amp;");
                    break;
                case '<':
                    sb.append("&lt;");
                    break;
                case '>':
                    sb.append("&gt;");
                    break;
                case '"':
                    sb.append("&quot;");
                    break;
                case '\'':
                    sb.append("&#39;");
                    break;
                default:
                    sb.append(c);
            }
        }
        return sb.toString();
    }

    /** Định dạng số tiền VNĐ với dấu chấm ngăn cách hàng nghìn (vd: 1.450.000 đ). */
    public static String formatVnd(long amount) {
        NumberFormat nf = NumberFormat.getInstance(Locale.of("vi", "VN"));
        return nf.format(amount) + " đ";
    }

    /** Chuyển mã trạng thái đơn hàng sang tiếng Việt. */
    public static String statusLabel(String status) {
        if (status == null) {
            return "Không rõ";
        }
        switch (status) {
            case "PENDING":
                return "Chờ xác nhận";
            case "CONFIRMED":
                return "Đã xác nhận";
            case "SHIPPING":
                return "Đang giao";
            case "COMPLETED":
                return "Hoàn tất";
            case "CANCELLED":
                return "Đã hủy";
            default:
                return status;
        }
    }

    /** Trả về class CSS badge tương ứng trạng thái đơn hàng. */
    public static String statusBadgeClass(String status) {
        if (status == null) {
            return "badge-muted";
        }
        switch (status) {
            case "PENDING":
                return "badge-pending";
            case "CONFIRMED":
                return "badge-confirmed";
            case "SHIPPING":
                return "badge-shipping";
            case "COMPLETED":
                return "badge-completed";
            case "CANCELLED":
                return "badge-cancelled";
            default:
                return "badge-muted";
        }
    }
}

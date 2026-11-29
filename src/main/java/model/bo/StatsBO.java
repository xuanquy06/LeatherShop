package model.bo;

import java.util.List;
import java.util.regex.Pattern;

import model.bean.StatRow;
import model.bean.StatsSummary;
import model.dao.StatsDAO;

public class StatsBO {
    private static final Pattern DATE_PATTERN = Pattern.compile("^\\d{4}-\\d{2}-\\d{2}$");
    private final StatsDAO statsDAO = new StatsDAO();

    public String normalizeDate(String raw) {
        if (raw == null) {
            return null;
        }
        String trimmed = raw.trim();
        return DATE_PATTERN.matcher(trimmed).matches() ? trimmed : null;
    }

    public StatsSummary getSummary(String fromDate, String toDate) {
        return statsDAO.getSummary(normalizeDate(fromDate), normalizeDate(toDate));
    }

    public List<StatRow> getOrdersByStatus(String fromDate, String toDate) {
        return statsDAO.getOrdersByStatus(normalizeDate(fromDate), normalizeDate(toDate));
    }

    public List<StatRow> getRevenueByCategory(String fromDate, String toDate) {
        return statsDAO.getRevenueByCategory(normalizeDate(fromDate), normalizeDate(toDate));
    }

    public List<StatRow> getTopSellingProducts(String fromDate, String toDate, int limit) {
        return statsDAO.getTopSellingProducts(normalizeDate(fromDate), normalizeDate(toDate), limit);
    }

    public List<StatRow> getRevenueByDate(String fromDate, String toDate, int limit) {
        return statsDAO.getRevenueByDate(normalizeDate(fromDate), normalizeDate(toDate), limit);
    }

    public List<StatRow> getLowStockVariants(int threshold) {
        return statsDAO.getLowStockVariants(threshold);
    }
}

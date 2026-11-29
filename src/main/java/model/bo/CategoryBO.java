package model.bo;

import java.util.List;

import model.bean.Category;
import model.dao.CategoryDAO;

public class CategoryBO {
    private final CategoryDAO categoryDAO = new CategoryDAO();

    public List<Category> getAllCategories() {
        return categoryDAO.findAll();
    }

    public Category getById(int id) {
        return categoryDAO.findById(id);
    }
}

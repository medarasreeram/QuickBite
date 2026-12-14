package com.quickbite.service;

import java.util.List;

import com.quickbite.dao.CategoryDAO;
import com.quickbite.dao.impl.CategoryDAOImpl;
import com.quickbite.model.Category;

public class CategoryServiceImpl implements CategoryService {

    private final CategoryDAO categoryDAO;

    public CategoryServiceImpl() {
        this.categoryDAO = new CategoryDAOImpl();
    }

    @Override
    public List<Category> getActiveCategories() {
        return categoryDAO.getActiveCategories();
    }

    @Override
    public List<Category> getAllCategories() {
        return categoryDAO.getAllCategories();
    }
}
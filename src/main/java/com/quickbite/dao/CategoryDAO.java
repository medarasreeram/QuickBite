package com.quickbite.dao;

import java.util.List;
import com.quickbite.model.Category;

public interface CategoryDAO {

    List<Category> getActiveCategories();

    List<Category> getAllCategories();
}
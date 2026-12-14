package com.quickbite.service;

import java.util.List;
import com.quickbite.model.Category;

public interface CategoryService {

    List<Category> getActiveCategories();

    List<Category> getAllCategories();
}
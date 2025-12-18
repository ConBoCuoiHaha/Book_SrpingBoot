package com.HungAbc.DAO;


import com.HungAbc.Model.Book;
import com.HungAbc.Model.Campaign;
import com.HungAbc.Model.Category;
import com.HungAbc.Model.Customer;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CategoryDAO  extends JpaRepository<Category,Integer>{
    public List<Category> findAll();

    public Category findById(int theId);

    //public void save(Category theCategory);

    public void deleteById(int theId);

    public Page<Category> findCategoryById(int id, Pageable pageable);


}



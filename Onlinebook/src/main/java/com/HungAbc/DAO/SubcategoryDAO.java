package com.HungAbc.DAO;

import com.HungAbc.Model.Category;
import com.HungAbc.Model.Subcategory;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface SubcategoryDAO extends JpaRepository<Subcategory,Integer> {
    public List<Subcategory> findAll();

    public Subcategory findById(int theId);

    //public void save(Subcategory theSubcategory);

    //public void deleteById(int theId);

    public List<Subcategory> findSubcategoriesByCategoryId(int theId);
}



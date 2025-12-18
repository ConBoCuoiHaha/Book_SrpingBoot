package com.HungAbc.DAO;

import com.HungAbc.Model.Customer;
import com.HungAbc.Model.PageAdmin;

import java.util.List;

public interface PageAdminDAO {

    public List<PageAdmin> findAll();

    public PageAdmin findById(int theID);

    public void save(PageAdmin pageAdmin);

    public void deleteById(int theID);

    public List<PageAdmin> findByEmail(String email);
}



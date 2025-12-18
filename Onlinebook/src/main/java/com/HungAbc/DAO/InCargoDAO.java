package com.HungAbc.DAO;

import com.HungAbc.Model.BookComment;
import com.HungAbc.Model.InCargo;

import java.util.List;

public interface InCargoDAO {

    public List<InCargo> findAll();

    public InCargo findById(int theID);

    public void save(InCargo inCargo);

    public void deleteById(int theID);



}



package com.HungAbc.Model;

import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CategoryButton {
    private String title;
    private List<Subcategory> subcategoryList;
}



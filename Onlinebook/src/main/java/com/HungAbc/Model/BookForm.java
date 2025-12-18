package com.HungAbc.Model;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BookForm {
    private int id;
    private int subcategory;
    private int category;
    private String subcategoryForUpdate;
    private String categoryForUpdate;
    private String authorName;
    private int year ;
    private String title;
    private String isbn;
    private String imageURL;
    private String publisherName;
    private String subject;
    private int count;
    private float price;
}



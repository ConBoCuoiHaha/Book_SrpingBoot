package com.HungAbc.Model;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class BookandCampaign {
    private float percentage;
    private int bookId;

    public BookandCampaign(){
        this.bookId=0;
    }

    public BookandCampaign(int bookId) {
        this.bookId = bookId;
    }
}



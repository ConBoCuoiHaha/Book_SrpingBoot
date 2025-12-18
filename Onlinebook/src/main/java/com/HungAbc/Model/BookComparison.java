package com.HungAbc.Model;

import java.util.ArrayList;
import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class BookComparison {

    private Book firstBook;
    private Book secondBook;
    private boolean firstRequest;
    private List<Category> categories;
    private List<Integer> ratings;
    private boolean showFirstRate;
    private boolean showSecondRate;

    public BookComparison(boolean firstRequest) {
        this.firstRequest = firstRequest;
        categories = new ArrayList<>();
        ratings = new ArrayList<>();
    }

    @Override
    public String toString() {
        return "BookComparison{" +
                "firstBook=" + firstBook +
                ", secondBook=" + secondBook +
                ", firstRequest=" + firstRequest +
                '}';
    }
}



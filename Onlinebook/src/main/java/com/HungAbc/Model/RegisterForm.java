package com.HungAbc.Model;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class RegisterForm {

    private String name;
    private String email;
    private String password;
    private String repeatedPassword;
    private String phone;
    private String address;
}



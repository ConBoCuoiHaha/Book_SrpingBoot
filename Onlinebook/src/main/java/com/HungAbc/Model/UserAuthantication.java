package com.HungAbc.Model;

import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserAuthantication {

    private boolean adminLogin;
    private boolean loggedin;
    private boolean registerExist;
    private boolean wrongCredentials;
    private boolean succesfulRegister;
    private boolean isComeFromRegister;
    private boolean loginWrongEmail;
    private boolean loginWrongPassword;
    private boolean isComeFromLogin;
    private String userEmail;
    private List<Cart> userCart;
    private float totalCart;
    private float totalOrder;

    public UserAuthantication(boolean adminLogin, boolean loggedin, boolean registerExist, boolean wrongCredentials, boolean succesfulRegister, boolean isComeFromRegister, boolean loginWrongEmail, boolean loginWrongPassword, boolean isComeFromLogin, String userEmail) {
        this.adminLogin = adminLogin;
        this.loggedin = loggedin;
        this.registerExist = registerExist;
        this.wrongCredentials = wrongCredentials;
        this.succesfulRegister = succesfulRegister;
        this.isComeFromRegister = isComeFromRegister;
        this.loginWrongEmail = loginWrongEmail;
        this.loginWrongPassword = loginWrongPassword;
        this.isComeFromLogin = isComeFromLogin;
        this.userEmail = userEmail;
        this.totalCart = 0;
    }

    public UserAuthantication() {}

    public void setAllAttributesFalse(){
        adminLogin=false;
        loggedin =false;
        registerExist=false;
        wrongCredentials=false;
        succesfulRegister=false;
        isComeFromRegister=false;
        loginWrongEmail=false;
        loginWrongPassword=false;
        isComeFromLogin=false;
    }
    public void adjustRegisterWrongCredentials(){

        setComeFromRegister(true);
        setWrongCredentials(true);
        setRegisterExist(false);
        setSuccesfulRegister(false);
        setLoginWrongPassword(false);
        setComeFromLogin(false);
        setLoggedin(false);
        setAdminLogin(false);
        setLoginWrongEmail(false);

    }

    @Override
    public String toString() {
        return "UserAuthantication{" +
                "adminLogin=" + adminLogin +
                ", loggedin=" + loggedin +
                ", registerExist=" + registerExist +
                ", wrongCredentials=" + wrongCredentials +
                ", succesfulRegister=" + succesfulRegister +
                ", isComeFromRegister=" + isComeFromRegister +
                ", loginWrongEmail=" + loginWrongEmail +
                ", loginWrongPassword=" + loginWrongPassword +
                ", isComeFromLogin=" + isComeFromLogin +
                ", userEmail='" + userEmail + '\'' +
                '}';
    }
}



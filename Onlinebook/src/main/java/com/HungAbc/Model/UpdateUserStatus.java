package com.HungAbc.Model;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateUserStatus {

    private boolean manageInvalidField;
    private boolean manageSuccess;
    private boolean passwordInvalidField;
    private boolean passwordSuccess;
    private boolean firstEntering;
    private boolean isComeFromManage;
    private boolean isComeFromPassword;
    private boolean passwordWrongPassword;

    public void setAllFalse(){

        manageInvalidField = false;
        manageSuccess = false ;
        passwordInvalidField=false ;
        passwordSuccess=false ;
        firstEntering=false ;
        isComeFromManage=false ;
        isComeFromPassword=false;
        passwordWrongPassword = false;

    }
}



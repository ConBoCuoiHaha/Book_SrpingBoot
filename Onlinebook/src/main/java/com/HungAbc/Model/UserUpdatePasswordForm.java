package com.HungAbc.Model;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserUpdatePasswordForm {

    String currentPassword;
    String newPassword;
    String newPasswordRepeat;
}



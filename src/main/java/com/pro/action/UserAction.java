package com.pro.action;

import java.util.List;
import java.util.Map;

import com.opensymphony.xwork2.ActionSupport;
import com.pro.entity.User;
import com.pro.service.UserService;
import com.pro.service.UserServiceImpl;

public class UserAction extends ActionSupport {

    private User user = new User();
    private List<User> users;

    private UserService userService = new UserServiceImpl();

   private Map<String, List<String>> fieldErrorsMap ;
    private boolean success;

    // ================= REGISTER =================
    public String register() {

        if (hasFieldErrors()) {
            success = false;
            fieldErrorsMap = getFieldErrors();
            System.out.println("Errors: " + getFieldErrors());
            return INPUT;
        } else {
            userService.register(user);
            success = true;
        }

        return SUCCESS;
    }

    // ================= VALIDATION =================
    public void validateRegister() {

        if (user == null || user.getName() == null || user.getName().trim().isEmpty()) {
            addFieldError("name", "Name required");
        }

        if (user.getEmail() == null || !user.getEmail().contains("@")) {
            addFieldError("email", "Valid email required");
        }

        if (user.getPassword() == null || user.getPassword().length() < 6) {
            addFieldError("password", "Password min 6 chars");
        }
    }

    //                LIST =================
    public String list() {
        users = userService.getAllUsers();
        return SUCCESS;
    }

    // ================= JSON OUTPUT 
    public boolean isSuccess() {
        return success;
    }

    // IMPORTANT: Always return Struts internal errors
    public Map<String, List<String>> getFieldErrorsMap() {
        return getFieldErrors();
    }

    // ================= GETTERS/SETTERS 
    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public List<User> getUsers() {
        return users;
    }
}
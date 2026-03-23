package com.pro.dao;

import java.util.List;

import com.pro.entity.User;


public interface UserDAO {
    void save(User user);
    List<User> getAllUsers();
}
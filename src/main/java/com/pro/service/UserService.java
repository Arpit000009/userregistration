package com.pro.service;

import java.util.List;
import java.util.Map;

import com.pro.entity.User;

public interface UserService {
	void register(User user);
    List<User> getAllUsers();
    public static  Map<String, List<String>> error=null;
}

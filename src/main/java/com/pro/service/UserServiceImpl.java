package com.pro.service;

import java.util.List;

import com.pro.dao.UserDAO;
import com.pro.dao.UserDAOImpl;
import com.pro.entity.User;

public class UserServiceImpl implements UserService{
	
	private UserDAO userDAO = new UserDAOImpl();

	@Override
	public void register(User user) {
		// TODO Auto-generated method stub
		userDAO.save(user);
		
	}

	@Override
	public List<User> getAllUsers() {
		// TODO Auto-generated method stub
		return userDAO.getAllUsers();
	}

}

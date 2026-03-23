package com.pro.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.pro.entity.User;
import com.pro.util.HibernateUtil;

public class UserDAOImpl implements UserDAO{

	@Override
	public void save(User user) {
		 Session session = HibernateUtil.getSessionFactory().openSession();
	        Transaction tx = session.beginTransaction();

	        session.save(user);

	        tx.commit();
	        session.close();
		
	}

	@Override
	public List<User> getAllUsers() {
		Session session = HibernateUtil.getSessionFactory().openSession();

        List<User> users =
                session.createQuery("from User", User.class).list();

        session.close();

        return users;
	}

}

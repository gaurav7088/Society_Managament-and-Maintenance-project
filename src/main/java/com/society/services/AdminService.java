package com.society.services;

import com.society.dao.AdminDAO;
import com.society.model.Admin;

public class AdminService {

	 private AdminDAO adminDAO = new AdminDAO();
	    public Admin login(String email, String password) {
	        return adminDAO.login(email, password); 
	    }
	}
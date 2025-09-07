package com.society.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.society.dbconnnection.DBConnection;
import com.society.model.Admin;

public class AdminDAO implements IAdminDAO  {

	 public Admin login(String email, String password) {
	        Admin admin = null;
	        try {
	            Connection conn = DBConnection.getConnection();
	            String sql = "SELECT * FROM admin WHERE email=? AND password=?";
	            PreparedStatement ps = conn.prepareStatement(sql);
	            ps.setString(1, email);
	            ps.setString(2, password);

	            ResultSet rs = ps.executeQuery();
	            if (rs.next()) {
	                admin = new Admin();
	                admin.setAdminId(rs.getInt("admin_id"));
	                admin.setName(rs.getString("name"));
	                admin.setEmail(rs.getString("email"));
	                admin.setPassword(rs.getString("password"));
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return admin;
	    }
	}

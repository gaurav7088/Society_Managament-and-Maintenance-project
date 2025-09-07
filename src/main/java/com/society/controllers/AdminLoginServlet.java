package com.society.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.society.model.Admin;
import com.society.services.AdminService;

/**
 * Servlet implementation class AdminLoginServlet
 */
@WebServlet("/adminLogin")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
maxFileSize = 5 * 1024 * 1024,    // 5MB
maxRequestSize = 6 * 1024 * 1024)

public class AdminLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private AdminService adminService = new AdminService();
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminLoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 String email = request.getParameter("email");
	        String password = request.getParameter("password");

	        try {
	            Admin admin = adminService.login(email, password); // DB check
	            if (admin != null) {
	                HttpSession session = request.getSession();
	                session.setAttribute("admin", admin); // session me admin object set
	                response.sendRedirect("adminDashboard.jsp");
	            } else {
	                request.setAttribute("error", "Invalid email or password");
	                request.getRequestDispatcher("adminLogin.jsp").forward(request, response);
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            request.setAttribute("error", "Something went wrong: " + e.getMessage());
	            request.getRequestDispatcher("adminLogin.jsp").forward(request, response);
	        }
	    }
	}
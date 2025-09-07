<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Session invalidate
    session.invalidate();

    // Redirect back to login choice page
    response.sendRedirect("login.jsp"); 
%>
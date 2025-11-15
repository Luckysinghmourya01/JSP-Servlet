package com.rays.controller;

import java.io.IOException;
import java.text.SimpleDateFormat;

import javax.security.auth.message.callback.PrivateKeyCallback.Request;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.rays.bean.UserBean;
import com.rays.model.UserModel;
@WebServlet("/UserRegisterationViewctl")
public class UserRegisterationViewctl extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		System.out.println("do get ...........");
		
		response.sendRedirect("UserRegisterationView.jsp");
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		SimpleDateFormat sdf = new SimpleDateFormat("YYYY-MM-dd");
	UserModel model =  new UserModel();
	UserBean bean = new UserBean();
	
	String firstName = request.getParameter("firstName");
	String lastName = request.getParameter("lastName");
	String login = request.getParameter("login");
	String password = request.getParameter("password");
	String dob = request.getParameter("dob");
	
	try {
		
		bean.setFirstName(firstName);
		bean.setLastName(lastName);
		bean.setLogin(login);
		bean.setPassword(password);
		bean.setDob(sdf.parse(dob));
		model.add(bean);
		System.out.println("data sucessfully");
	} catch(Exception e) {
		
		request.getAttribute( "message"+e.getMessage());
	}
	}
}

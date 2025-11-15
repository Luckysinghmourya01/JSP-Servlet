package com.rays.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.rays.bean.UserBean;
import com.rays.model.UserModel;

@WebServlet("/UserListctl")
public class UserListctl extends HttpServlet {

	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		UserBean bean = new UserBean();
		UserModel model = new UserModel();
		
		int pageNo = 1;
		int pageSize = 5;
	   try {
		List list = model.search(bean , pageNo , pageSize);
		      
		       request.setAttribute("list", list);
		       request.setAttribute("pageNo", pageNo);
		
	} 
	   catch (Exception e) {
		
		e.printStackTrace();
	}
	   
	   RequestDispatcher rq = request.getRequestDispatcher("UserListView.jsp");
	   rq.forward(request, response);
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 
		 String op = request.getParameter("operation");
		 
		 UserBean bean = new UserBean();
		 UserModel model = new UserModel();
		 
		 int pageNo = 1;
		 int pageSize = 5;
		 
		String[] ids =  request.getParameterValues("ids");
		
		if(op.equals("delete")) {
			if(ids != null && ids.length > 0) {
				for(String id : ids) {
					try {
						model.delete(Integer.parseInt(id));
						request.setAttribute("sucessMsg", "recored deleted successfully");
					}
					catch(Exception e) {
						e.printStackTrace();
					}
				}
			}else {
				request.setAttribute("errorMsg", "select at least one recored");
			}
		}
		if(op.equals("search")) {
			bean.setFirstName(request.getParameter("firstName"));
			bean.setLastName(request.getParameter("lastName"));
		}
		
		if(op.equals("Next")) {
			pageNo = Integer.parseInt(request.getParameter("pageNo"));
		pageNo++;
		}
		
		if(op.equals("previous")) {
			pageNo = Integer.parseInt(request.getParameter("pageNo"));
			pageNo--;
		}
		try {
			List list = model.search(bean , pageNo , pageSize);
			request.setAttribute("list", list);
			request.setAttribute("pageNo", pageNo);
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		RequestDispatcher rq = request.getRequestDispatcher("UserListView.jsp");
		rq.forward(request, response);
	}
}

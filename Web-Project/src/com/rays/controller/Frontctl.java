package com.rays.controller;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.sun.net.httpserver.Filter.Chain;

@WebFilter(filterName="Frontctl" ,  urlPatterns="*.do")
public class Frontctl implements Filter{

	@Override
	public void init(FilterConfig filterConfig) throws ServletException {
		
	}
	
	@Override
	public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
		
		 HttpServletRequest request =  (HttpServletRequest) req;
		  HttpServletResponse response =    (HttpServletResponse) resp;
		  
		HttpSession session =   request.getSession();
		
		if(session.getAttribute("user") == null) {
			request.setAttribute("errorMsg", "your seassion has been expired please re-login");
			RequestDispatcher rd = request.getRequestDispatcher("LoginView.jsp");
			rd.forward(request, response);
			return;
		}
		else {
			chain.doFilter(request, response);
		}
	}
	
	@Override
	public void destroy() {
		
	}
			
	}



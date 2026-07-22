package com.nit.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

import com.nit.bean.CustomerBean;
import com.nit.dao.CustomerLoginDao;


@WebServlet("/customer_login")
public class CustomerLoginServlet extends HttpServlet {
	

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		      
				
		 CustomerBean cb=null;
	
			cb = new CustomerLoginDao().login(request.getParameter("username"),request.getParameter("pword"));
		
				if(cb!=null)
				{  HttpSession hs=request.getSession();
				    hs.setAttribute("Cbean",cb);
					request.setAttribute("Cbean", cb);
					request.getRequestDispatcher("CLogin_success.jsp").forward(request, response);
					
				}
				 else {
				    	request.setAttribute("msg", "Invalid UserName or Password");
				    	request.getRequestDispatcher("login_failed.jsp").forward(request, response);
				    }
	}

}

package com.nit.servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.nit.bean.CustomerBean;
import com.nit.dao.CustomerRegisterDao;


@WebServlet(name = "CustomerRegister", urlPatterns = { "/CustomerRegister" })
public class CustomerRegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		CustomerBean cb=new CustomerBean(request.getParameter("username"),request.getParameter("pword"),request.getParameter("fName"),request.getParameter("lName"),request.getParameter("mailId"),Long.parseLong(request.getParameter("mobile")));
		int k = new CustomerRegisterDao().register(cb);
		if(k>0)
		{
			request.setAttribute("msg", "Customer Registration SuccessFull");
			RequestDispatcher rd = request.getRequestDispatcher("Customer_login.jsp");
		    rd.include(request, response);
		}
	}

}

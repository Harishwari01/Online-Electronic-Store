package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/clog")
public class CustomerLoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		CustomerBean cbean = new CustomerLoginDAO().checkCustomerLogin(req.getParameter("uName"),
				req.getParameter("uPassWord"));
		if (cbean != null) {
			HttpSession session = req.getSession();
			session.setAttribute("cbean", cbean);
			req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
		} else {
			req.setAttribute("msg", "Invalid Credentials!");
			req.getRequestDispatcher("CustomerLogin.jsp").forward(req, res);
		}

	}

}

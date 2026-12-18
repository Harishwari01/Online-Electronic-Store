package com.pack1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/alog")
public class AdminLoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		AdminBean bean = new AdminBeanDAO().checkAdminLogin(req.getParameter("aname"), req.getParameter("apwd"));

		if (bean == null) {
			req.setAttribute("msg", "Invalid Credentials!");
			RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.jsp");
			rd.forward(req, res);
		} else {
			HttpSession session = req.getSession();
			session.setAttribute("bean", bean);
			RequestDispatcher rd = req.getRequestDispatcher("AdminHome.jsp");
			rd.forward(req, res);

		}

	}

}

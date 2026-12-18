package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/view1")
public class ViewproductServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		// Returns the existing session if one exists; does not create a new session.
		if (session == null) {
			req.setAttribute("msg", "Session Experied!!");
			RequestDispatcher rd = req.getRequestDispatcher("CustomerLogin.html");
			rd.forward(req, res);
		} else{
			ArrayList<ProductBean> al = new ViewProductDAO().retriveproducts();
			session.setAttribute("productsList", al);
			req.getRequestDispatcher("ViewProducts.jsp").forward(req, res);
		}
	}
}

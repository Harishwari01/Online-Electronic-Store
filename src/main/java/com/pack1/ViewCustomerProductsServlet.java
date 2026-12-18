package com.pack1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/View2")
public class ViewCustomerProductsServlet extends HttpServlet {
	@Override
	public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		// means no existing login session was found, so the user is not logged in.
		if (session == null) {
			res.sendRedirect("CustomerLogin.html");
			// return stops doGet() here.
			// Code below will NOT execute.
			return;
		} else {
			ArrayList<ProductBean> al = new ViewCustomerProductDAO().ViewProducts();
			req.setAttribute("CproductList", al);
			req.getRequestDispatcher("ViewCProducts.jsp").forward(req, res);
		}

	}

}

package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/update")
public class UpdateProductServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null) {
			req.setAttribute("msg", "Session Experied!");
			RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.html");
			rd.forward(req, res);
		} else {
			// Retrieves the product code sent from the hidden input field
			// in Editproduct.jsp when the update form is submitted.
			String pcode = req.getParameter("pCode");
			ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("productsList");
			Iterator<ProductBean> i = al.iterator();
			// Declares pb to hold the complete ProductBean row whose product code
			// matches pcode. It is initially null and receives the matched row
			// inside the loop below.
			ProductBean pb = null;
			while (i.hasNext()) {
				pb = i.next();
				if (pcode.equals(pb.getpCode())) {
					break;
				}
			}
			pb.setPrice(req.getParameter("pPrice"));
			pb.setpQuantity(req.getParameter("pQuan"));
			// Sends the matched product row (pb), with its updated price and quantity,
			// to UpdateProductDAO and stores the number of database rows updated.
			int rowCount = new UpdateProductDAO().updateProducts(pb);
			if (rowCount > 0) {
				req.setAttribute("UPbean", pb);
				RequestDispatcher rd = req.getRequestDispatcher("UpdateProduct.jsp");
				rd.forward(req, res);
			}

		}

	}

}

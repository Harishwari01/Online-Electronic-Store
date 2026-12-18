package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Buy")
public class BuyProductServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null) {
			req.setAttribute("msg", "Session expired. Please login again.");
			req.getRequestDispatcher("CustomerLogin.jsp").forward(req, res);
			return;
		} else {
			CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
			// A session may exist for another user, such as an admin.
			// Therefore confirm that this is specifically a customer session.
			if (cbean == null) {
				res.sendRedirect("CustomerLogin.html");
				return; // Stops the servlet here.
			} else {
				String pCode = req.getParameter("pcode");
				ProductBean product = new BuyProductServletDAO().getProductByCode(pCode);
				req.setAttribute("Product", product);
				req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);

			}
		}

	}

}

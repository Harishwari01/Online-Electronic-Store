package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/PurchaseUpdateServlet")
public class PurchaseUpdateServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		if (session == null) {
			req.setAttribute("msg", "Session expired. Please login again.");
			req.getRequestDispatcher("CustomerLogin.jsp").forward(req, res);
			return;
		}

		CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");

		if (cbean == null) {
			res.sendRedirect("CustomerLogin.html");
			return;
		}

		String pcode = req.getParameter("pcode");
		String qtyValue = req.getParameter("reqQuantity");
		// Re-read the product from the database so price and available stock are current.
		ProductBean pbean = new BuyProductServletDAO().getProductByCode(pcode);

		if (pbean == null) {
			res.sendRedirect("View2");
			return;
		}

		int reqQty;

		try {
			reqQty = Integer.parseInt(qtyValue);

			if (reqQty <= 0) {
				req.setAttribute("Product", pbean);
				req.setAttribute("msg", "Required quantity must be greater than zero.");
				req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
				return;
			}

		} catch (NumberFormatException e) {
			req.setAttribute("Product", pbean);
			req.setAttribute("msg", "Enter a valid required quantity as a number.");
			req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
			return;
		}

		int price = Integer.parseInt(pbean.getPrice());
		int totalAmount = price * reqQty;

		int rowCount = new PurchaseUpdateDAO().reduceProductQuantity(pcode, reqQty);

		if (rowCount > 0) {

			req.setAttribute("pbean", pbean);
			req.setAttribute("reqQty", reqQty);
			req.setAttribute("totalAmount", totalAmount);

			req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);

		} else {
			// BuyProduct.jsp reads this exact request attribute name.
			req.setAttribute("Product", pbean);
			req.setAttribute("msg", "Required quantity is not available.");

			req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
		}
	}
}

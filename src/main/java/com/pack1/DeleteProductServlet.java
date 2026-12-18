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

@WebServlet("/Delete")
public class DeleteProductServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null) {
			req.setAttribute("msg", "Session Experied!!");
			RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.html");
			rd.forward(req, res);
		} else {
			String pcode = req.getParameter("pcode");
			// Retrieves the pcode value sent as a request parameter from Viewproduct.jsp
			ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("productsList");
			// Gets the product list that was previously stored in the session by ViewproductServlet.
			Iterator<ProductBean> i = al.iterator();
			ProductBean pb = null;
			// Declares pb to hold the complete product row whose product code
			// matches the pcode received from the URL. It starts as null.
			
            // Loops through every ProductBean object in the productsList.
			while (i.hasNext()) {

				// Gets one product row from the Arraylist during each loop iteration.
				ProductBean currentProduct = i.next();

				// Checks whether the received pcode is not null and matches
				// the product code of the current product row.
				if (pcode != null && pcode.equals(currentProduct.getpCode())) {

					// Stores the complete matched product row in pb.
					pb = currentProduct;

					// Stops the loop because the required product was found.
					break;
				}
			}

			// Checks whether no matching product was found in productsList.
			if (pb == null) {

				// Sends a message to the JSP page.
				req.setAttribute("msg", "Product not found!");

				// Forwards the request to ViewProducts.jsp.
				RequestDispatcher rd = req.getRequestDispatcher("ViewProducts.jsp");
				rd.forward(req, res);

			} else {

				// Sends the matched product row to the DAO.
				// The DAO deletes the product from the database using its product code.
				int rowCount = new DeleteProductDAO().deleteProducts(pb);

				// rowCount > 0 means one database product row was deleted successfully.
				if (rowCount > 0) {

					// Sends the deleted product row to DeleteProduct.jsp for display.
					// DPbean is request-scope data, available only during this forward.
					req.setAttribute("DPbean", pb);

					// Forwards the request to the success JSP page.
					RequestDispatcher rd = req.getRequestDispatcher("DeleteProduct.jsp");
					rd.forward(req, res);
				}
			}

		}
	}

}

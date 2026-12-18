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

@WebServlet("/Edit")
public class EditProductServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		//A session is server-side storage that keeps a specific user’s data available throughout the project 
		//across multiple requests
		//until the user logs out or the session expires.
		// Gets the existing session for the current admin/browser.
		// This is the same session created in AdminLoginServlet after successful login.
		// One project can contain many sessions, but this code accesses only
		// the current admin's single session.
		// false means: do not create a new session if the admin is not logged in.
		HttpSession session = req.getSession(false);
		/*
		 * HttpSession session = req.getSession();
		   This creates one session for the logged-in admin.
		   Inside that one session, you store multiple attributes:
		   session.setAttribute("bean", bean);
		   session.setAttribute("productsList", al);
		   Think of it like one bag:
		   One session
 		   ├── bean          → AdminBean (logged-in admin data)
 		   └── productsList  → ArrayList<ProductBean> (product data)
		   bean and productsList are not sessions. They are two different objects stored inside the same session.*/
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
			while (i.hasNext()) {
				pb = i.next();
				if (pcode.equals(pb.getpCode())) {
					break;
				}
			}
			req.setAttribute("pbean", pb);
			RequestDispatcher rd = req.getRequestDispatcher("EditProduct.jsp");
			rd.forward(req, res);
			/*
			 * Stores the selected ProductBean object (pb) in the request.
			 * pb contains one complete product row whose product code matches pcode.
			 * It is available only while forwarding to Editproduct.jsp
			 * and is not stored in the session.
			 */
			}
		}
}

/*
 * Request scope:
 * - Stores data for one request only.
 * - Data is available only while forwarding from a servlet to a JSP.
 * - After the response is completed, the data is removed.
 * - Example: sends the selected product to Editproduct.jsp.
 * req.setAttribute("pbean", pb);
 *
 * Session scope:
 * - Stores data for one specific logged-in user/browser.
 * - Data is available across multiple servlet requests and JSP pages.
 * - Data remains until the user logs out, the session expires,
 *   or session.removeAttribute() / session.invalidate() is called.
 * - Example: stores logged-in admin data after login.
 * session.setAttribute("bean", bean);
 *
 * ServletContext vs ServletConfig:
 *
 * ServletContext:
 * - One shared object for the complete web application.
 * - Data stored here is available to all servlets and JSP pages.
 * - Example: application name, common database configuration.
 *
 * ServletConfig:
 * - One separate object for each servlet.
 * - Stores configuration data only for that particular servlet.
 * - Example: a servlet-specific initialization parameter.
 *
 * Request and Response objects:
 *
 * HttpServletRequest (req):
 * - Contains data sent by the client/browser to the servlet.
 * - Used to get form values, URL parameters, request attributes, and session.
 * - Example: req.getParameter("pcode") gets the product code from the URL.
 *
 * HttpServletResponse (res):
 * - Used by the servlet to send data or a response back to the browser.
 * - Example: redirects the user, sets response content type, or writes output.
 *
 * RequestDispatcher and forwarding:
 *
 * RequestDispatcher:
 * - Used to transfer the current request from one resource to another.
 * - Usually transfers control from a servlet to a JSP page.
 *
 * forward(req, res):
 * - Sends the same request and response objects to another page.
 * - Request attributes remain available after forwarding.
 * - Browser URL does not change.
 */









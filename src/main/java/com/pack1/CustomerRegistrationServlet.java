package com.pack1;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/crs")
public class CustomerRegistrationServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		CustomerBean cbean = new CustomerBean();
		cbean.setcUName(req.getParameter("cUName"));
		cbean.setcPassWord(req.getParameter("cPassWord"));
		cbean.setcFName(req.getParameter("cFName"));
		cbean.setcLName(req.getParameter("cLName"));
		cbean.setcAddress(req.getParameter("cAddress"));
		cbean.setcMail(req.getParameter("cMail"));
		cbean.setcPhone(req.getParameter("cMobile"));

		int rowCount = new CustomerRegisterDAO().insertCustomer(cbean);

		if (rowCount > 0) {
			RequestDispatcher rd = req.getRequestDispatcher("CustomerLogin.html");
			rd.forward(req, res);
		} else {
			System.out.println("Customer Details Not Inserted!");
		}
	}
}
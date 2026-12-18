package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogOutServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null) {
			req.setAttribute("msg", "Session Experied!");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		} else {
			// Checks whether an existing user session is available.
			if (session != null) {

				// Destroys the current session and removes all stored session data,
				// including "bean","productsList","cbean","CProductsList"
				session.invalidate();
			}
			// Stores the logout message in the current request.
			req.setAttribute("msg", "Logged-out successfully!");

			// Forwards the same request to LogOut.jsp, so msg is available there.
			req.getRequestDispatcher("LogOut.jsp").forward(req, res);
		}

	}
}
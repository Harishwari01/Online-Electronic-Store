package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

	private static Connection con = null;
	// static variable is initialized when the class is loaded,
	// before the static block executes

	private DBConnect() {
		// Prevents object creation from another class
	}

	static {
		// Static block executes automatically when the class is loaded

		try {

			Class.forName("oracle.jdbc.OracleDriver");
			// Loads/registers the Oracle JDBC Driver

			con = DriverManager.getConnection(DBInfo.DBUrl, DBInfo.DBUName, DBInfo.DBUPwd);
			// Establishes a connection with the database

		} catch (Exception e) {

			e.printStackTrace();
		}
	}

	public static Connection getCon() {

		return con;
		// Returns the database connection
	}
}

package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminBeanDAO {
	public AdminBean checkAdminLogin(String aUserName, String aPswd) {

		AdminBean abean = null;

		try {

			Connection con = DBConnect.getCon();

			if (con == null) {
				System.out.println("CONNECTION IS NULL!");
				return null;
			}

			PreparedStatement pstm = con.prepareStatement("SELECT * FROM admin WHERE uname=? AND pword=?");

			pstm.setString(1, aUserName);
			pstm.setString(2, aPswd);

			ResultSet rs = pstm.executeQuery();

			if (rs.next()) {

				System.out.println("ADMIN FOUND!");

				abean = new AdminBean();

				abean.setaUserName(rs.getString(1));
				abean.setaPassword(rs.getString(2));
				abean.setaFName(rs.getString(3));
				abean.setaLname(rs.getString(4));
				abean.setaAddress(rs.getString(5));
				abean.setaMailId(rs.getString(6));
				abean.setaPhoneNo(rs.getString(7));

			} else {

				System.out.println("ADMIN NOT FOUND!");

			}

		} catch (Exception e) {

			e.printStackTrace();

		}

		return abean;
	}

}

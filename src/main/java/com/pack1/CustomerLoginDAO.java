package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO {
	public CustomerBean checkCustomerLogin(String uName, String uPassWord) {
		CustomerBean cbean = null;
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstm = con.prepareStatement("select * from customer where UNAME=? AND PWORD=?");
			pstm.setString(1, uName);
			pstm.setString(2, uPassWord);
			ResultSet rs = pstm.executeQuery();
			while (rs.next()) {
				//creates one Java object that represents one customer row returned from the customer table.
				cbean = new CustomerBean();
				cbean.setcUName(rs.getString(1));
				cbean.setcPassWord(rs.getString(2));
				cbean.setcFName(rs.getString(3));
				cbean.setcLName(rs.getString(4));
				cbean.setcAddress(rs.getString(5));
				cbean.setcMail(rs.getString(6));
				cbean.setcPhone(rs.getString(7));
			}

		} catch (Exception e) {
			e.printStackTrace();

		}
		return cbean;

	}

}

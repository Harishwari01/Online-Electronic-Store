package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO {

	public int insertCustomer(CustomerBean cb) {
		int rowCount = 0;
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstm = con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			pstm.setString(1, cb.getcUName());
			pstm.setString(2, cb.getcPassWord());
			pstm.setString(3, cb.getcFName());
			pstm.setString(4, cb.getcLName());
			pstm.setString(5, cb.getcAddress());
			pstm.setString(6, cb.getcMail());
			pstm.setString(7, cb.getcPhone());
			rowCount = pstm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return rowCount;
	}

}

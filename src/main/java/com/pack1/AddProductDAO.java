package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddProductDAO {
	public int insertData(ProductBean bean) {
		int rowCount = 0;
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstmt = con.prepareStatement("insert into product values(?,?,?,?,?)");
			pstmt.setString(1, bean.getpCode());
			pstmt.setString(2, bean.getpName());
			pstmt.setString(3, bean.getPCompany());
			pstmt.setString(4, bean.getPrice());
			pstmt.setString(5, bean.getpQuantity());
			rowCount = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		}

		return rowCount;

	}

}

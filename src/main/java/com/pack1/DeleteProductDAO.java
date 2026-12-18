package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteProductDAO {
	public int deleteProducts(ProductBean pb) {
		int rowCount = 0;
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstm = con.prepareStatement("Delete from product where PCODE=?");
			pstm.setString(1, pb.getpCode());
			rowCount = pstm.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		}
		return rowCount;
	}

}

package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class PurchaseUpdateDAO {

	public int reduceProductQuantity(String pcode, int reqQty) {
		int rowCount = 0;

		try {
			Connection con = DBConnect.getCon();

			PreparedStatement pstm = con.prepareStatement("update product set PQTY = PQTY - ? where PCODE = ? and PQTY >= ?");
			pstm.setInt(1, reqQty);
			pstm.setString(2, pcode);
			pstm.setInt(3, reqQty);

			rowCount = pstm.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return rowCount;
	}
}
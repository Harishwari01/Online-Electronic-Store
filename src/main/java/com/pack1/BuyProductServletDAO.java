package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class BuyProductServletDAO {
	public ProductBean getProductByCode(String pCode) {
		ProductBean pbean = null;
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstm = con.prepareStatement("select * from product where PCODE=?");
			pstm.setString(1, pCode);
			ResultSet rs = pstm.executeQuery();
			if (rs.next()) {
				pbean = new ProductBean();
				pbean.setpCode(rs.getString(1));
				pbean.setpName(rs.getString(2));
				pbean.setPCompany(rs.getString(3));
				pbean.setPrice(rs.getString(4));
				pbean.setpQuantity(rs.getString(5));
			}

		} catch (Exception e) {
			e.printStackTrace();

		}

		return pbean;

	}

}

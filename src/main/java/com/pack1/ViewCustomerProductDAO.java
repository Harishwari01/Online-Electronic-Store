package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class ViewCustomerProductDAO {
	ArrayList<ProductBean> al = new ArrayList<ProductBean>();

	public ArrayList<ProductBean> ViewProducts() {
		try {
			Connection con = DBConnect.getCon();
			PreparedStatement pstm = con.prepareStatement("select * from product");
			ResultSet rs = pstm.executeQuery();
			while (rs.next()) {
				ProductBean pbean = new ProductBean();
				pbean.setpCode(rs.getString(1));
				pbean.setpName(rs.getString(2));
				pbean.setPCompany(rs.getString(3));
				pbean.setPrice(rs.getString(4));
				pbean.setpQuantity(rs.getString(5));
				al.add(pbean);
			}

		} catch (Exception e) {
			e.printStackTrace();

		}
		return al;
	}
}

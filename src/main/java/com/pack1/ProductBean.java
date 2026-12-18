package com.pack1;

import java.io.Serializable;

public class ProductBean implements Serializable {

	private String pCode, pName, PCompany, price, pQuantity;

	public ProductBean() {
	}

	public String getpCode() {
		return pCode;
	}

	public void setpCode(String pCode) {
		this.pCode = pCode;
	}

	public String getpName() {
		return pName;
	}

	public void setpName(String pName) {
		this.pName = pName;
	}

	public String getPCompany() {
		return PCompany;
	}

	public void setPCompany(String pCompany) {
		PCompany = pCompany;
	}

	public String getPrice() {
		return price;
	}

	public void setPrice(String price) {
		this.price = price;
	}

	public String getpQuantity() {
		return pQuantity;
	}

	public void setpQuantity(String pQuantity) {
		this.pQuantity = pQuantity;
	}

}
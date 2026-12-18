package com.pack1;

import java.io.Serializable;

public class CustomerBean implements Serializable {

	private String cUName, cPassWord, cFName, cLName, cAddress, cMail, cPhone;

	public CustomerBean() {
	}

	public String getcUName() {
		return cUName;
	}

	public void setcUName(String cUName) {
		this.cUName = cUName;
	}

	public String getcPassWord() {
		return cPassWord;
	}

	public void setcPassWord(String cPassWord) {
		this.cPassWord = cPassWord;
	}

	public String getcFName() {
		return cFName;
	}

	public void setcFName(String cFName) {
		this.cFName = cFName;
	}

	public String getcLName() {
		return cLName;
	}

	public void setcLName(String cLName) {
		this.cLName = cLName;
	}

	public String getcAddress() {
		return cAddress;
	}

	public void setcAddress(String cAddress) {
		this.cAddress = cAddress;
	}

	public String getcMail() {
		return cMail;
	}

	public void setcMail(String cMail) {
		this.cMail = cMail;
	}

	public String getcPhone() {
		return cPhone;
	}

	public void setcPhone(String cPhone) {
		this.cPhone = cPhone;
	}

}

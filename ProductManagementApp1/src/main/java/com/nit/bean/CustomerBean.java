package com.nit.bean;

public class CustomerBean {
	
	private String username;
	private String password;
	private String fName;
	private String lName;
	private String mailId;
	private long Mobile;
	
	
	public CustomerBean(String username, String password, String fName, String lName, String mailId, long mobile) {
		super();
		this.username = username;
		this.password = password;
		this.fName = fName;
		this.lName = lName;
		this.mailId = mailId;
		this.Mobile = mobile;
	}


	public String getUsername() {
		return username;
	}


	public void setUsername(String username) {
		this.username = username;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getfName() {
		return fName;
	}


	public void setfName(String fName) {
		this.fName = fName;
	}


	public String getlName() {
		return lName;
	}


	public void setlName(String lName) {
		this.lName = lName;
	}


	public String getMailId() {
		return mailId;
	}


	public void setMailId(String mailId) {
		this.mailId = mailId;
	}


	public long getMobile() {
		return Mobile;
	}


	public void setMobile(long mobile) {
		Mobile = mobile;
	}


	@Override
	public String toString() {
		return "CustomerBean [username=" + username + ", password=" + password + ", fName=" + fName + ", lName=" + lName
				+ ", mailId=" + mailId + ", Mobile=" + Mobile + "]";
	}
	
	

}

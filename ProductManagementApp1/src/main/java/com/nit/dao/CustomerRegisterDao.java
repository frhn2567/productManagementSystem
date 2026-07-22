package com.nit.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.nit.bean.CustomerBean;

public class CustomerRegisterDao {

	public int register(CustomerBean cb) {
		
		int k=0;
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement pstmt = con.prepareStatement("insert into Customer_info values(?,?,?,?,?,?)");
			pstmt.setString(1, cb.getUsername());
			pstmt.setString(2, cb.getPassword());
			pstmt.setString(3, cb.getfName());
			pstmt.setString(4, cb.getlName());
			pstmt.setString(5, cb.getMailId());
			pstmt.setLong(6, cb.getMobile());
			
		    k = pstmt.executeUpdate();
			
			
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		return k;
		
	}

}

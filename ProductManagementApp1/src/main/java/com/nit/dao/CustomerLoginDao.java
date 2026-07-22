package com.nit.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.nit.bean.CustomerBean;

public class CustomerLoginDao {

	CustomerBean cb=null;
	public CustomerBean login(String name, String pword)  {
		
		
		try {
			
			Connection con = DBConnection.getConnection();
			PreparedStatement pstmt= con.prepareStatement("select * from Customer_info where username=? and password=?");
			pstmt.setString(1,name );
			pstmt.setString(2, pword);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next())
			{
				 cb=new CustomerBean(rs.getString(1),rs.getString(2),rs.getString(3),rs.getString(4),rs.getString(5),rs.getLong(6));	
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		
		return cb;
		
				
	}
	
	

}

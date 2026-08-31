/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.dao;
import com.user.UserDetails;
import java.sql.*;
/**
 *
 * @author nikun
 */
public class UserDao {
    private Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }
    
    public boolean addUser(UserDetails us){
        boolean f = false;
        
        try {
            String query = "insert into user(name,email,password) values (?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1,us.getName());
            pst.setString(2, us.getEmail());
            pst.setString(3, us.getPassword());
            
            int i = pst.executeUpdate();
            
            if(i==1)
            {
                f=true;
            }
            
        } catch (Exception e) {
            
            e.printStackTrace();
        }
        
        return f;
    }
    
    public UserDetails loginUser(UserDetails us)
    {
         UserDetails user = null;
        
        try {
            
            String query = "select * from user where email=? and password=?";
            
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, us.getEmail());
            ps.setString(2, us.getPassword());
            
            ResultSet rs = ps.executeQuery();
            
            if(rs.next())
            {
                user=new UserDetails();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                
                
            }
            
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
      return user;  
    }
    
}

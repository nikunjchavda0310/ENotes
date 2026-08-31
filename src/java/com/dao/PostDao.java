/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.dao;

import com.user.Post;
import com.user.UserDetails;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author nikun
 */
public class PostDao {

    private Connection conn;

    public PostDao(Connection conn) {
        super();
        this.conn = conn;
    }

    public boolean AddNotes(String ti, String co, int ui) {

        boolean f = false;
        try {

            String que = "insert into post (title,content,uid) values (?,?,?)";
            PreparedStatement ps = conn.prepareStatement(que);

            ps.setString(1, ti);
            ps.setString(2, co);
            ps.setInt(3, ui);

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
        }
        return f;
    }

    public List<Post> getData(int id) {
        List<Post> list = new ArrayList<Post>();
        Post po = null;
        {
            try { 
                String q = "select * from post where uid=? order by id DESC";
                PreparedStatement ps = conn.prepareStatement(q);
                ps.setInt(1, id);

                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    po=new Post();
                    po.setId(rs.getInt(1));
                    po.setTitle(rs.getString(2));
                    po.setContent(rs.getString(3));
                    po.setDate(rs.getTimestamp(4));
                    list.add(po);
                }

            } catch (Exception e) {
            }
        }

        return list;
    }
    
   public Post getDataById(int noteId)
   {
       Post p = null;
       try {
           
           String query = "select * from post where id=?";
           PreparedStatement ps = conn.prepareStatement(query);
           ps.setInt(1, noteId);
           
           ResultSet rs = ps.executeQuery();
           if(rs.next())
           {
               p=new Post();
               p.setId(rs.getInt(1));
               p.setTitle(rs.getString(2));
               p.setContent(rs.getString(3));
           }
           
       } catch (Exception e) {
           e.printStackTrace();
       }
       
       
       return p;
   }
   
   public boolean PostUpdate(int nid,String ti,String co)
   {
   
       boolean f = false;
       
       try {
           
           String q = "update post set title=?,content=? where id=?";
           PreparedStatement ps = conn.prepareStatement(q);
           ps.setString(1, ti);
           ps.setString(2, co);
           ps.setInt(3, nid);
           int i = ps.executeUpdate();
           if(i==1)
           {
               f=true;
           }
           
       } catch (Exception e) {
           e.printStackTrace();
       }
       
       return f;
   }
   
   
   public boolean DeleteNotes(int nid)
   {
       boolean f = false;
       try {
           String q = "delete from post where id=?";
           PreparedStatement ps = conn.prepareStatement(q);
           ps.setInt(1, nid);
           int p = ps.executeUpdate();
           if(p==1)
           {
               f=true;
           }
       } catch (Exception e) {
           e.printStackTrace();
       }
       
       return f;
   }

}

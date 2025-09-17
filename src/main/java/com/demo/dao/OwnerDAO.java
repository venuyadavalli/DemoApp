package com.demo.dao;

//public @interface OwnerDAO {
//
//}


import java.sql.*;
import com.demo.DBConnection;
import com.demo.Owner;

public class OwnerDAO {

    public void registerOwner(String name, String mobile, String vehicleNo, String password) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO owner (name, mobile, vehicle_number, password) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, mobile);
            ps.setString(3, vehicleNo);
            ps.setString(4, password);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Owner validateOwner(String mobile, String vehicleNo, String password) {
        Owner owner = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM owner WHERE mobile=? AND vehicle_number=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, mobile);
            ps.setString(2, vehicleNo);
            ps.setString(3, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                owner = new Owner(rs.getInt("owner_id"), rs.getString("name"), rs.getString("mobile"), rs.getString("vehicle_number"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return owner;
    }
}


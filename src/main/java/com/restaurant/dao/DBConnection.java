package com.restaurant.dao;

import java.sql.*;

public class DBConnection {
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/restaurant_app", "root", "Priyasuhas@2407"); // update DB/user/pass
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}

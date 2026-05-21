package com.restaurant.servlet;

import com.restaurant.dao.DBConnection;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/admin/orders")
public class ViewOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 8460376296505718822L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Map<String, Object>> orders = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT o.id, u.username, o.status, o.order_time FROM orders o JOIN users u ON o.customer_id = u.id ORDER BY o.order_time DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("id", rs.getInt("id"));
                order.put("username", rs.getString("username"));
                order.put("status", rs.getString("status"));
                order.put("time", rs.getTimestamp("order_time"));
                orders.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("admin_home.jsp").forward(request, response);
    }
}

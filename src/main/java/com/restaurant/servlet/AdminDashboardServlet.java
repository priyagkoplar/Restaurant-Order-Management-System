package com.restaurant.servlet;

import com.restaurant.model.Order;
import com.restaurant.model.OrderItem;
import com.restaurant.dao.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Order> orders = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sqlOrders = "SELECT * FROM orders ORDER BY id DESC";
            try (PreparedStatement psOrders = con.prepareStatement(sqlOrders);
                 ResultSet rsOrders = psOrders.executeQuery()) {

                while (rsOrders.next()) {
                    int orderId = rsOrders.getInt("id");
                    int userId = rsOrders.getInt("user_id");
                    String status = rsOrders.getString("status");

                    // Fetch items for this order
                    String sqlItems = "SELECT oi.id, oi.menu_item_id, m.name, oi.quantity, oi.price " +
                                      "FROM order_items oi JOIN menu_items m ON oi.menu_item_id = m.id " +
                                      "WHERE oi.order_id = ?";

                    List<OrderItem> items = new ArrayList<>();
                    try (PreparedStatement psItems = con.prepareStatement(sqlItems)) {
                        psItems.setInt(1, orderId);
                        try (ResultSet rsItems = psItems.executeQuery()) {
                            while (rsItems.next()) {
                                OrderItem item = new OrderItem();
                                item.setId(rsItems.getInt("id"));
                                item.setMenuItemId(rsItems.getInt("menu_item_id"));
                                item.setMenuItemName(rsItems.getString("name"));
                                item.setQuantity(rsItems.getInt("quantity"));
                                item.setPrice(rsItems.getDouble("price"));
                                items.add(item);
                            }
                        }
                    }

                    Order order = new Order();
                    order.setId(orderId);
                    order.setUserId(userId);
                    order.setStatus(status);
                    order.setItems(items);

                    orders.add(order);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }
}

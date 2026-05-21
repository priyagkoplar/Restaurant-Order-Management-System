package com.restaurant.servlet;

import com.restaurant.dao.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.Map;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("customer_login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        Map<Integer, AddToCartServlet.CartItem> cart = (Map<Integer, AddToCartServlet.CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("menu.jsp?message=empty");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            String orderSQL = "INSERT INTO orders (username, status) VALUES (?, 'Pending')";
            PreparedStatement psOrder = con.prepareStatement(orderSQL, Statement.RETURN_GENERATED_KEYS);
            psOrder.setString(1, username);
            psOrder.executeUpdate();

            ResultSet rs = psOrder.getGeneratedKeys();
            int orderId = -1;
            if (rs.next()) orderId = rs.getInt(1);

            String itemSQL = "INSERT INTO order_items (order_id, menu_item_id, quantity) VALUES (?, ?, ?)";
            PreparedStatement psItem = con.prepareStatement(itemSQL);

            for (AddToCartServlet.CartItem item : cart.values()) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getId());
                psItem.setInt(3, item.getQuantity());
                psItem.addBatch();
            }

            psItem.executeBatch();
            session.removeAttribute("cart");
            response.sendRedirect("order_success.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Order placement failed: " + e.getMessage());
        }
    }
}

package com.restaurant.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet("/removeFromCart")
public class RemoveFromCartServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            Map<Integer, AddToCartServlet.CartItem> cart = (Map<Integer, AddToCartServlet.CartItem>) session.getAttribute("cart");
            if (cart != null) {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    try {
                        int id = Integer.parseInt(idStr);
                        cart.remove(id);
                        session.setAttribute("cart", cart);
                    } catch (NumberFormatException e) {
                        // Ignore invalid id param
                    }
                }
            }
        }
        response.sendRedirect("cart.jsp"); // redirect back to cart page
    }
}

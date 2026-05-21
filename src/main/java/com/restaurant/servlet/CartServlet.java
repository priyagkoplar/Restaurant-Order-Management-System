package com.restaurant.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Map<Integer, AddToCartServlet.CartItem> cart = (Map<Integer, AddToCartServlet.CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = Map.of();
        }
        request.setAttribute("cart", cart);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        Map<Integer, AddToCartServlet.CartItem> cart = (Map<Integer, AddToCartServlet.CartItem>) session.getAttribute("cart");

        if (cart == null) {
            response.sendRedirect("cart");
            return;
        }

        if ("remove".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            cart.remove(id);
            session.setAttribute("cart", cart);
        }

        response.sendRedirect("cart");
    }
}

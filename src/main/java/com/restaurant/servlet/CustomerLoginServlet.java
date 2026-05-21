package com.restaurant.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/CustomerLoginServlet")
public class CustomerLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // For demo, hardcoded customer user
        if ("customer".equals(username) && "cust123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            // Redirect to menu page
            response.sendRedirect("menu");
        } else {
            request.setAttribute("errorMsg", "Invalid username or password");
            request.getRequestDispatcher("customer_login.jsp").forward(request, response);
        }
    }
}

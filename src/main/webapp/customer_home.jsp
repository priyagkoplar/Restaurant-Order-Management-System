<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.restaurant.model.MenuItem" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.restaurant.model.User user = (com.restaurant.model.User) session.getAttribute("user");
    if (user == null || !"customer".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Customer Menu</title>
    <style>
        body { font-family: Arial; background: #f9f9f9; }
        table { width: 90%; margin: auto; background: white; border-collapse: collapse; }
        th, td { padding: 10px; border: 1px solid #ddd; }
        th { background: #333; color: white; }
        form { display:inline; }
        .top { text-align: center; margin: 20px; }
    </style>
</head>
<body>
    <div class="top">
        <h2>Welcome, ${user.username}!</h2>
        <a href="cart.jsp">🛒 View Cart</a>
    </div>

    <jsp:include page="menu.jsp" />
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.restaurant.model.User user = (com.restaurant.model.User) session.getAttribute("user");
    if (user == null || !"admin".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Admin - Orders</title>
    <style>
        body { font-family: Arial; background: #f2f2f2; }
        table { width: 90%; margin: auto; background: white; border-collapse: collapse; }
        th, td { padding: 10px; border: 1px solid #ddd; }
        th { background: #333; color: white; }
    </style>
</head>
<body>
    <h2 style="text-align:center;">All Orders</h2>

    <c:if test="${not empty orders}">
        <table>
            <tr><th>Order ID</th><th>Customer</th><th>Status</th><th>Time</th></tr>
            <c:forEach var="o" items="${orders}">
                <tr>
                    <td>${o.id}</td>
                    <td>${o.username}</td>
                    <td>${o.status}</td>
                    <td>${o.time}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

    <c:if test="${empty orders}">
        <p style="text-align:center;">No orders found.</p>
    </c:if>
</body>
</html>

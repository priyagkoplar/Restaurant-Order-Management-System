<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.restaurant.dao.DBConnection" %>

<%
    if (session == null || session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    String adminUsername = (String) session.getAttribute("adminUsername");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Spice It Up</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap');

        body {
            margin: 0;
            padding: 40px 20px;
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(to right, #000000, #1a1a1a);
            color: #eee;
        }

        h2 {
            text-align: center;
            color: #fcb69f;
            text-shadow: 0 0 10px #764ba2;
            font-size: 28px;
            margin-bottom: 30px;
        }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            box-shadow: 0 0 15px rgba(118, 75, 162, 0.3);
            background-color: #111;
        }

        th, td {
            padding: 14px 16px;
            border-bottom: 1px solid #333;
            text-align: center;
        }

        th {
            background: linear-gradient(to right, #764ba2, #667eea);
            color: white;
            font-size: 16px;
        }

        td {
            font-size: 15px;
        }

        form {
            display: inline;
        }

        input[type=submit] {
            background: linear-gradient(to right, #28a745, #218838);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        input[type=submit]:hover {
            background: linear-gradient(to right, #218838, #1e7e34);
        }

        .status-complete {
            color: #00e676;
            font-weight: bold;
        }

        .status-pending {
            color: #ffc107;
            font-weight: bold;
        }
    </style>
</head>
<body>

<h2>Welcome Admin: <%= adminUsername %></h2>

<table>
    <tr>
        <th>Order ID</th>
        <th>Username</th>
        <th>Status</th>
        <th>Order Time</th>
        <th>Actions</th>
    </tr>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        con = DBConnection.getConnection();
        String sql = "SELECT id, username, status, order_time FROM orders ORDER BY order_time DESC";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
            int orderId = rs.getInt("id");
            String username = rs.getString("username");
            String status = rs.getString("status");
            Timestamp orderTime = rs.getTimestamp("order_time");
%>
    <tr>
        <td><%= orderId %></td>
        <td><%= username %></td>
        <td class="<%= status.equalsIgnoreCase("Completed") ? "status-complete" : "status-pending" %>">
            <%= status %>
        </td>
        <td><%= orderTime %></td>
        <td>
            <% if ("Pending".equalsIgnoreCase(status)) { %>
                <form action="UpdateOrderStatusServlet" method="post">
                    <input type="hidden" name="orderId" value="<%= orderId %>">
                    <input type="hidden" name="newStatus" value="Completed">
                    <input type="submit" value="Mark Completed">
                </form>
            <% } else { %>
                <span class="status-complete">✔ Done</span>
            <% } %>
        </td>
    </tr>
<%
        }
    } catch (Exception e) {
        out.println("<tr><td colspan='5'>Error fetching orders: " + e.getMessage() + "</td></tr>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
        if (ps != null) try { ps.close(); } catch (Exception ignored) {}
        if (con != null) try { con.close(); } catch (Exception ignored) {}
    }
%>

</table>

</body>
</html>

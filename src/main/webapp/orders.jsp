<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.restaurant.dao.DBConnection" %>
<%
    String message = request.getParameter("msg");

    List<Map<String, Object>> orders = new ArrayList<>();

    try (Connection con = DBConnection.getConnection()) {
        String sql = "SELECT o.id, o.status, GROUP_CONCAT(m.name SEPARATOR ', ') AS items " +
                     "FROM orders o " +
                     "JOIN order_items oi ON o.id = oi.order_id " +
                     "JOIN menu_items m ON oi.menu_item_id = m.id " +
                     "GROUP BY o.id, o.status";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("status", rs.getString("status"));
            order.put("items", rs.getString("items"));
            orders.add(order);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Orders</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #fafafa;}
        table { border-collapse: collapse; width: 90%; margin: auto; }
        th, td { padding: 12px; border: 1px solid #ddd; text-align: center;}
        th { background-color: #333; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .btn { padding: 6px 12px; color: white; background: #007BFF; border: none; cursor: pointer; }
        .btn:hover { background: #0056b3; }
        .status-pending { color: #d9534f; font-weight: bold; }
        .status-completed { color: #5cb85c; font-weight: bold; }
        .message { width: 90%; margin: 10px auto; padding: 10px; background-color: #dff0d8; color: #3c763d; border-radius: 4px; }
    </style>
</head>
<body>

<h2 style="text-align:center;">Admin - Order Management</h2>

<% if (message != null) { %>
    <div class="message"><%= message %></div>
<% } %>

<table>
    <tr>
        <th>Order ID</th>
        <th>Items</th>
        <th>Status</th>
        <th>Action</th>
    </tr>
    <% for (Map<String, Object> order : orders) { %>
        <tr>
            <td><%= order.get("id") %></td>
            <td><%= order.get("items") %></td>
            <td class="status-<%= order.get("status").toString().toLowerCase() %>"><%= order.get("status") %></td>
            <td>
                <% if ("Pending".equals(order.get("status"))) { %>
                    <form action="UpdateOrderStatusServlet" method="post" style="margin:0;">
                        <input type="hidden" name="orderId" value="<%= order.get("id") %>" />
                        <input type="hidden" name="status" value="Completed" />
                        <input type="submit" value="Mark Completed" class="btn" />
                    </form>
                <% } else { %>
                    <em>Completed</em>
                <% } %>
            </td>
        </tr>
    <% } %>
</table>

</body>
</html>

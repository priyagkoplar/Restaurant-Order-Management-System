<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="com.restaurant.servlet.AddToCartServlet.CartItem" %>

<%
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Your Cart - Spice It Up</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap');

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #000000, #1a1a1a);
            font-family: 'Montserrat', sans-serif;
            color: #eee;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 40px 0;
        }

        h2 {
            font-weight: 700;
            margin-bottom: 30px;
            color: #764ba2;
            text-align: center;
            font-size: 2.2rem;
            text-shadow: 0 0 8px #764ba2;
        }

        table {
            width: 70%;
            max-width: 900px;
            border-collapse: collapse;
            background-color: #111;
            box-shadow: 0 0 15px rgba(118, 75, 162, 0.5);
            border-radius: 12px;
            overflow: hidden;
        }

        th, td {
            padding: 14px 20px;
            border-bottom: 1px solid #333;
            text-align: center;
            color: #eee;
            font-weight: 600;
        }

        thead {
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        tbody tr:hover {
            background-color: #2d2d2d;
        }

        a.button {
            background: linear-gradient(90deg, #667eea, #764ba2);
            color: white;
            padding: 8px 18px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 700;
            font-size: 15px;
            transition: background 0.3s ease;
            display: inline-block;
        }
        a.button:hover {
            background: linear-gradient(90deg, #764ba2, #667eea);
        }

        input[type=submit] {
            background: linear-gradient(90deg, #28a745, #218838);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 700;
            font-size: 18px;
            margin-top: 20px;
            transition: background 0.3s ease;
            display: block;
            margin-left: auto;
            margin-right: auto;
        }
        input[type=submit]:hover {
            background: linear-gradient(90deg, #218838, #28a745);
        }

        td[colspan="5"] {
            font-style: italic;
            font-weight: 500;
            color: #aaa;
            padding: 30px 0;
        }

        @media (max-width: 768px) {
            table {
                width: 90%;
            }
            input[type=submit] {
                width: 90%;
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <h2>Your Shopping Cart</h2>
    <form action="placeOrder" method="post">
        <table>
            <thead>
                <tr>
                    <th>Item Name</th>
                    <th>Price (₹)</th>
                    <th>Quantity</th>
                    <th>Total Price (₹)</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (cart == null || cart.isEmpty()) {
            %>
                <tr><td colspan="5">Your cart is empty.</td></tr>
            <%
                } else {
                    double grandTotal = 0;
                    for (CartItem item : cart.values()) {
                        double totalPrice = item.getTotalPrice();
                        grandTotal += totalPrice;
            %>
                <tr>
                    <td><%= item.getName() %></td>
                    <td><%= String.format("%.2f", item.getPrice()) %></td>
                    <td><%= item.getQuantity() %></td>
                    <td><%= String.format("%.2f", totalPrice) %></td>
                    <td><a href="removeFromCart?id=<%= item.getId() %>" class="button">Remove</a></td>
                </tr>
            <%
                    }
            %>
                <tr>
                    <th colspan="3" style="text-align:right;">Grand Total</th>
                    <th colspan="2">₹<%= String.format("%.2f", grandTotal) %></th>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <%
            if (cart != null && !cart.isEmpty()) {
        %>
            <input type="submit" value="Place Order" />
        <%
            }
        %>
    </form>
</body>
</html>

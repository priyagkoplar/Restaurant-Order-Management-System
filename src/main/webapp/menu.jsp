<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Menu - Spice It Up</title>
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

        .cart-link {
            width: 70%;
            max-width: 900px;
            text-align: right;
            margin-bottom: 20px;
        }

        .cart-link a {
            color: #764ba2;
            font-weight: 700;
            font-size: 18px;
            text-decoration: none;
            padding: 8px 16px;
            border: 2px solid #764ba2;
            border-radius: 8px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }
        .cart-link a:hover {
            background-color: #764ba2;
            color: white;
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

        thead {
            background: linear-gradient(90deg, #667eea, #764ba2);
        }

        th, td {
            padding: 14px 20px;
            border-bottom: 1px solid #333;
            text-align: left;
            color: #eee;
            font-weight: 600;
        }

        tbody tr:hover {
            background-color: #2d2d2d;
        }

        input[type=number] {
            width: 60px;
            padding: 6px 10px;
            border-radius: 8px;
            border: 1px solid #444;
            background-color: #222;
            color: #eee;
            font-weight: 600;
            font-size: 15px;
        }

        input[type=submit] {
            background: linear-gradient(90deg, #667eea, #764ba2);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 700;
            font-size: 16px;
            transition: background 0.3s ease;
        }
        input[type=submit]:hover {
            background: linear-gradient(90deg, #764ba2, #667eea);
        }

        @media (max-width: 768px) {
            table, .cart-link {
                width: 90%;
            }

            input[type=number] {
                width: 50px;
            }
        }
    </style>
</head>
<body>
    <div class="cart-link">
        <a href="cart">View Cart</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th><th>Name</th><th>Description</th><th>Price (₹)</th><th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${menuList}">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.name}</td>
                    <td>${item.description}</td>
                    <td>${item.price}</td>
                    <td>
                        <form action="addToCart" method="post">
                            <input type="hidden" name="id" value="${item.id}" />
                            <input type="hidden" name="name" value="${item.name}" />
                            <input type="hidden" name="price" value="${item.price}" />
                            <input type="number" name="quantity" value="1" min="1" />
                            <input type="submit" value="Add to Cart" />
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>

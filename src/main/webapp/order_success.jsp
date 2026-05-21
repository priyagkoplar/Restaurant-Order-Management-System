<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Order Success - Spice It Up</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@600&display=swap');

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #000000, #1a1a1a);
            font-family: 'Montserrat', sans-serif;
            color: #eee;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px 20px;
            text-align: center;
        }

        h1 {
            font-size: 2.5rem;
            color: #764ba2;
            margin-bottom: 20px;
            text-shadow: 0 0 8px #764ba2;
            font-weight: 700;
        }

        p {
            font-size: 1.3rem;
            margin-bottom: 50px;
            color: #ccc;
        }

        a.button {
            background: linear-gradient(90deg, #667eea, #764ba2);
            color: white;
            padding: 14px 40px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 18px;
            transition: background 0.3s ease;
            box-shadow: 0 6px 15px rgba(118, 75, 162, 0.4);
        }

        a.button:hover {
            background: linear-gradient(90deg, #764ba2, #667eea);
            box-shadow: 0 8px 20px rgba(118, 75, 162, 0.7);
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 1.8rem;
            }
            p {
                font-size: 1rem;
            }
            a.button {
                padding: 12px 30px;
                font-size: 16px;
            }
        }
    </style>
</head>
<body>

    <h1>🎉 Your Order Has Been Placed Successfully! 🎉</h1>
    <p>Thank you for ordering with us.</p>

    <a href="logout" class="button">Logout</a>

</body>
</html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Biryani Bliss</title>
<link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet" />
<style>
  @keyframes pulseGlow {
    0%, 100% {
      text-shadow:
        0 0 15px #ffd54f,
        0 0 25px #ff6f00;
      color: #ffca28;
    }
    50% {
      text-shadow:
        0 0 30px #ff8f00,
        0 0 45px #ff6f00;
      color: #ffb300;
    }
  }

  @keyframes floatUpDown {
    0%, 100% {
      transform: translateY(0);
      box-shadow: 0 5px 20px rgba(255, 111, 0, 0.9);
    }
    50% {
      transform: translateY(-8px);
      box-shadow: 0 10px 35px rgba(255, 193, 7, 1);
    }
  }

  body {
    margin: 0;
    height: 100vh;
    background-color: #000;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Montserrat', sans-serif;
    color: #fefefe;
  }

  .container {
    background: rgba(30, 30, 30, 0.9);
    padding: 60px 50px; 
    border-radius: 20px;
    width: 400px;
    text-align: center;
    box-shadow:
      0 0 50px #ff6f00,
      0 0 90px #ffc107;
  }

  h1 {
    font-family: 'Pacifico', cursive;
    font-weight: normal;
    font-size: 4.5rem;
    margin: 0 0 45px 0;
    letter-spacing: 2px;
    animation: pulseGlow 3s ease-in-out infinite;
    user-select: none;
  }

  .button {
    display: inline-block;
    margin: 15px 12px;
    padding: 18px 46px;
    font-size: 1.3rem;
    font-weight: 700;
    color: #000;
    background: linear-gradient(135deg, #ff6f00, #ffc107);
    border-radius: 50px;
    box-shadow:
      0 6px 20px rgba(255, 111, 0, 0.9);
    text-decoration: none;
    transition: all 0.3s ease;
    user-select: none;
    cursor: pointer;
    animation: floatUpDown 4s ease-in-out infinite;
  }

  .button:hover,
  .button:focus {
    background: linear-gradient(135deg, #ffc107, #ff6f00);
    box-shadow:
      0 10px 35px rgba(255, 193, 7, 1);
    transform: translateY(-5px) scale(1.1);
    color: #fff;
    outline: none;
    animation-play-state: paused;
  }
</style>
</head>
<body>
  <div class="container">
    <h1>Spice It UP</h1>
    <a href="customer_login.jsp" class="button">Customer Login</a>
    <a href="admin_login.jsp" class="button">Admin Login</a>
  </div>
</body>
</html>

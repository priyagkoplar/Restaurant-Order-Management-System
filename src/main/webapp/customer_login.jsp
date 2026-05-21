<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Customer Login - Spice It Up</title>
<link href="https://fonts.googleapis.com/css2?family=Pacifico&display=swap" rel="stylesheet" />
<style>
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
    padding: 30px 25px;
    border-radius: 20px;
    width: 320px;
    box-shadow: 0 0 40px #ff6f00, 0 0 70px #ffc107;
    text-align: center;
  }

  h2 {
    font-family: 'Pacifico', cursive;
    font-weight: normal;
    font-size: 2.5rem;
    margin-bottom: 25px;
    color: #ffb300;
    user-select: none;
    text-shadow: 0 0 6px #ff6f00;
  }

  form {
    display: flex;
    flex-direction: column;
    gap: 18px;
  }

  label {
    text-align: left;
    font-weight: 600;
    font-size: 1rem;
    color: #ffc107;
    user-select: none;
  }

  input[type="text"],
  input[type="password"] {
    padding: 10px 12px;
    border-radius: 8px;
    border: none;
    font-size: 1rem;
    outline: none;
    transition: box-shadow 0.3s ease;
  }
  input[type="text"]:focus,
  input[type="password"]:focus {
    box-shadow: 0 0 6px #ff6f00;
  }

  input[type="submit"] {
    padding: 12px 0;
    font-size: 1.1rem;
    font-weight: 700;
    border-radius: 50px;
    border: none;
    background: linear-gradient(135deg, #ff6f00, #ffc107);
    color: #000;
    cursor: pointer;
    box-shadow: 0 5px 18px rgba(255, 111, 0, 0.9);
    transition: all 0.3s ease;
  }
  input[type="submit"]:hover,
  input[type="submit"]:focus {
    background: linear-gradient(135deg, #ffc107, #ff6f00);
    box-shadow: 0 8px 28px rgba(255, 193, 7, 1);
    transform: translateY(-2px) scale(1.04);
    color: #fff;
    outline: none;
  }

  .error-msg {
    margin-top: 12px;
    font-weight: 600;
    color: #ff5252;
    user-select: none;
    font-size: 0.9rem;
  }
</style>
</head>
<body>

  <div class="container">
    <h2>Customer Login</h2>
    <form action="CustomerLoginServlet" method="post">
      <label for="username">Username:</label>
      <input type="text" id="username" name="username" required autocomplete="off" />

      <label for="password">Password:</label>
      <input type="password" id="password" name="password" required autocomplete="off" />

      <input type="submit" value="Login" />
    </form>

    <!-- JSTL error message display -->
    <c:if test="${not empty errorMsg}">
      <p class="error-msg">${errorMsg}</p>
    </c:if>
  </div>

</body>
</html>

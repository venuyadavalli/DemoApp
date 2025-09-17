<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      height: 100vh;
      background: #1e1e1e url('images/bg.jpeg') no-repeat center center/cover;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    form {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      border-radius: 15px;
      padding: 30px 40px;
      width: 320px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.37);
      color: #fff;
      text-align: center;
    }

    h2 {
      margin-bottom: 20px;
      font-size: 24px;
    }

    label {
      display: block;
      text-align: left;
      margin: 10px 0 5px;
      font-size: 14px;
      color: #eee;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 12px;
      margin-bottom: 15px;
      border: none;
      border-radius: 8px;
      background: rgba(255, 255, 255, 0.2);
      color: #fff;
      font-size: 14px;
    }

    input[type="text"]::placeholder,
    input[type="password"]::placeholder {
      color: #ddd;
    }

    input[type="submit"] {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 8px;
      font-weight: bold;
      cursor: pointer;
      background-color: #00c6ff;
      background-image: linear-gradient(45deg, #00c6ff, #0072ff);
      color: white;
      transition: background 0.3s ease;
    }

    input[type="submit"]:hover {
      background-image: linear-gradient(45deg, #0072ff, #00c6ff);
    }
</style>
</head>
<body>
    <form method="post" action="loginprocess.jsp">
        <h2>Login</h2>
        <label for="username">Username</label>
        <input type="text" name="username" placeholder="Enter Username" required />

        <label for="password">Password</label>
        <input type="password" name="password" placeholder="Enter Password" required />

        <input type="submit" value="Login" />
    </form>
</body>
</html>

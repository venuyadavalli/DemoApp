<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Arithmetic Operations</title>
<style>
    body {
        margin: 0;
        padding: 0;
        background: url('images/bg.jpeg') no-repeat center center fixed;
        background-size: cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        font-family: Arial, sans-serif;
    }

    .container {
        background: rgba(255, 255, 255, 0.8);
        padding: 30px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
        max-width: 400px;
        width: 100%;
    }

    h1 {
        margin-bottom: 20px;
        color: #333;
    }

    input {
        margin: 10px 0;
        padding: 10px;
        width: 80%;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 16px;
    }

    button {
        padding: 10px 20px;
        margin: 5px;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        background-color: #4CAF50;
        color: white;
        transition: 0.3s;
    }

    button:hover {
        background-color: #45a049;
    }

    h2 {
        margin-top: 20px;
        color: #000;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Arithmetic Operations</h1>

        <!-- Form for user input -->
        <form method="post">
            <input type="number" name="num1" placeholder="Enter first number" required><br>
            <input type="number" name="num2" placeholder="Enter second number" required><br><br>

            <!-- Buttons for each operation -->
            <button type="submit" name="operation" value="add">Add</button>
            <button type="submit" name="operation" value="subtract">Subtract</button>
            <button type="submit" name="operation" value="multiply">Multiply</button>
            <button type="submit" name="operation" value="divide">Divide</button>
            <button type="submit" name="operation" value="remainder">Remainder</button>
        </form>

        <%
            // Fetch parameters
            String num1Str = request.getParameter("num1");
            String num2Str = request.getParameter("num2");
            String operation = request.getParameter("operation");

            if(num1Str != null && num2Str != null && operation != null) {
                try {
                    int num1 = Integer.parseInt(num1Str);
                    int num2 = Integer.parseInt(num2Str);
                    double result = 0;

                    switch(operation) {
                        case "add":
                            result = num1 + num2;
                            break;
                        case "subtract":
                            result = num1 - num2;
                            break;
                        case "multiply":
                            result = num1 * num2;
                            break;
                        case "divide":
                            if(num2 != 0) {
                                result = (double) num1 / num2;
                            } else {
                                out.println("<h2 style='color:red;'>Cannot divide by zero!</h2>");
                            }
                            break;
                        case "remainder":
                            if(num2 != 0) {
                                result = num1 % num2;
                            } else {
                                out.println("<h2 style='color:red;'>Cannot divide by zero!</h2>");
                            }
                            break;
                    }

                    if(!(operation.equals("divide") || operation.equals("remainder")) || num2 != 0) {
                        out.println("<h2>Result: " + result + "</h2>");
                    }

                } catch(NumberFormatException e) {
                    out.println("<h2 style='color:red;'>Invalid input!</h2>");
                }
            }
        %>
    </div>
</body>
</html>

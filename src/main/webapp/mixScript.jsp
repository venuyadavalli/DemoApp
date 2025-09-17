<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>5x5 Table</title>
</head>
<body>
    <h1>5 x 5 Table</h1>

    <table border="2" cellpadding="5" cellspacing="0">
        <%
            int rows = 5;
            int cols = 5;

            for (int i = 1; i <= rows; i++) {  // Loop for rows
        %>
                <tr>
                    <%
                        for (int j = 1; j <= cols; j++) {  // Loop for columns
                    %>
                        <td> <%= i %>, Col <%= j %></td>
                    <%
                        }
                    %>
                </tr>
        <%
            }
        %>
    </table>
</body>
</html>

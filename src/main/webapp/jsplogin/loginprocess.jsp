<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    // Track login attempts in session
    Integer attempts = (Integer) session.getAttribute("loginAttempts");
    Long lockTime = (Long) session.getAttribute("lockTime");

    if (attempts == null) {
        attempts = 0;
    }

    long currentTime = System.currentTimeMillis();

    // Check if user is locked out
    if (lockTime != null && currentTime < lockTime) {
        long wait = (lockTime - currentTime) / 1000;
        out.println("<h3 style='color:red;'>Too many failed attempts. Try again in " + wait + " seconds.</h3>");
        out.println("<a href='login.jsp'>Back to Login</a>");
        return;
    }

    // Simple validation (replace with DB check if needed)
    if ("venu".equals(user) && "venu@123".equals(pass)) {
        session.setAttribute("username", user);
        session.removeAttribute("loginAttempts");
        session.removeAttribute("lockTime");
        response.sendRedirect("Welcome.jsp");
    } else {
        attempts++;
        session.setAttribute("loginAttempts", attempts);

        if (attempts >= 3) {
            // Lock user for 30 seconds
            long lockUntil = currentTime + (30 * 1000); // 30 seconds
            session.setAttribute("lockTime", lockUntil);
            session.setAttribute("loginAttempts", 0); // reset attempts after lock
            out.println("<h3 style='color:red;'>Too many failed attempts. Please wait 30 seconds.</h3>");
        } else {
            out.println("<h3 style='color:red;'>Invalid username or password. Attempt " + attempts + " of 3.</h3>");
        }

        out.println("<a href='login.jsp'>Try again</a>");
    }
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>
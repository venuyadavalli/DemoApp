<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Include Example</title>
</head>
<body>
    <h1>Going to My Pages</h1>

    <jsp:include page="Login.html" />
    <br><br>  <!-- Forces gap -->

    <jsp:include page="Arthamatic.jsp" />
</body>
</html>

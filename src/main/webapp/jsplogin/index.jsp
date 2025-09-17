<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<!DOCTYPE html>
<html>
<head>
  <title>Tractor Service Tracker</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
  <style>
    body {
      background: url('images/bg.jpeg') no-repeat center center fixed;
      background-size: cover;
    }
    .role-card {
      margin: 30px auto;
      padding: 30px;
      text-align: center;
      background-color: rgba(255,255,255,0.9);
      border-radius: 15px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.3);
      cursor: pointer;
      transition: transform 0.3s ease;
    }
    .role-card:hover { transform: scale(1.05); }
  </style>
</head>
<body>
  <div class="container text-center">
    <h1 class="text-white mt-5">Tractor Service Tracker</h1>
    <div class="row mt-5">
      <div class="col-md-4">
        <a href="owner/ownerLogin.jsp" style="text-decoration:none">
          <div class="role-card">
            <h3>Owner Dashboard</h3>
          </div>
        </a>
      </div>
      <div class="col-md-4">
        <a href="driver/driverLogin.jsp" style="text-decoration:none">
          <div class="role-card">
            <h3>Driver Dashboard</h3>
          </div>
        </a>
      </div>
      <div class="col-md-4">
        <a href="customer/customerLogin.jsp" style="text-decoration:none">
          <div class="role-card">
            <h3>Customer Dashboard</h3>
          </div>
        </a>
      </div>
    </div>
  </div>
</body>
</html>


</body>
</html>
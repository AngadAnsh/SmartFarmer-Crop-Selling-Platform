<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String farmerName = (String) session.getAttribute("farmerName");

if (farmerName == null) {
    response.sendRedirect("farmer-login.jsp");
    return;
    
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Farmer Dashboard</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f4f4;
    margin:0;
    padding:0;
}

.header{
    background:#28a745;
    color:white;
    padding:15px;
    text-align:center;
}

.container{
    width:80%;
    margin:30px auto;
}

.card{
    background:white;
    padding:20px;
    border-radius:10px;
    margin-bottom:20px;
    box-shadow:0 2px 5px rgba(0,0,0,0.2);
}

.btn{
    display:inline-block;
    padding:10px 20px;
    text-decoration:none;
    border-radius:5px;
    color:white;
    margin:5px;
}

.add{
    background:#28a745;
}

.view{
    background:#007bff;
}

.logout{
    background:#dc3545;
}
</style>
</head>

<body>

<div class="header">
    <h1>Smart Farmer Dashboard</h1>
</div>

<div class="container">

    <div class="card">
        <h2>Welcome, <%= farmerName %></h2>
        <p>Login Successful</p>
    </div>

    <div class="card">
        <h3>Crop Management</h3>

        <a href="add-crop.jsp" class="btn add">
            Add Crop
        </a>

        <a href="crops.jsp" class="btn view">
            View Crops
        </a>

        <a href="orders.jsp" class="btn view">
            Orders
        </a>

        <a href="index.jsp" class="btn logout">
            Logout
        </a>
    </div>

</div>

</body>
</html>
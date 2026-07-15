<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buyer Registration</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f4f4;
    margin:0;
    padding:0;
}

.container{
    width:450px;
    margin:50px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:green;
}

input, textarea{
    width:100%;
    padding:10px;
    margin:8px 0;
    border:1px solid #ccc;
    border-radius:5px;
    box-sizing:border-box;
}

button{
    width:100%;
    padding:12px;
    background:green;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:darkgreen;
}

.link{
    text-align:center;
    margin-top:15px;
}
</style>

</head>
<body>

<div class="container">

    <h2>Buyer Registration</h2>

    <form action="RegisterBuyerServlet" method="post">

        <input type="text" name="name" placeholder="Full Name" required>

        <input type="email" name="email" placeholder="Email Address" required>

        <input type="text" name="mobile" placeholder="Mobile Number" required>

        <textarea name="address" rows="3"
            placeholder="Address" required></textarea>

        <input type="password" name="password"
            placeholder="Password" required>

        <input type="password" name="confirmPassword"
            placeholder="Confirm Password" required>

        <button type="submit">Register</button>

    </form>

    <div class="link">
        Already have an account?
        <a href="buyer-login.jsp">Login Here</a>
    </div>

</div>

</body>
</html>
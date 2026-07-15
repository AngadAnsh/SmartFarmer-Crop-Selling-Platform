<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buyer Login</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#27ae60,#2ecc71);
}

.login-container{
    width:400px;
    background:#fff;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

.login-container h2{
    text-align:center;
    margin-bottom:25px;
    color:#2c3e50;
}

.form-group{
    margin-bottom:18px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
    color:#333;
}

input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
}

input:focus{
    outline:none;
    border-color:#27ae60;
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:#27ae60;
    color:white;
    font-size:16px;
    cursor:pointer;
}

.btn:hover{
    background:#219150;
}

.register-link{
    text-align:center;
    margin-top:15px;
}

.register-link a{
    color:#27ae60;
    text-decoration:none;
    font-weight:bold;
}
</style>

</head>
<body>

<div class="login-container">

    <h2>Buyer Login</h2>

    <form action="BuyerLoginServlet" method="post">

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="text" name="mobile" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn">Login</button>

        <div class="register-link">
            Don't have an account?
            <a href="buyer-register.jsp">Register</a>
        </div>

    </form>

</div>

</body>
</html>
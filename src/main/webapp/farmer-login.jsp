<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Farmer Login - SmartFarmer</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#198754;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.login-container{
    width:400px;
    background:#fff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
}

.logo{
    text-align:center;
    margin-bottom:20px;
}

.logo h1{
    color:#198754;
}

.logo p{
    color:#666;
}

.error{
    background:#f8d7da;
    color:#842029;
    padding:10px;
    border-radius:5px;
    margin-bottom:15px;
}

.success{
    background:#d1e7dd;
    color:#0f5132;
    padding:10px;
    border-radius:5px;
    margin-bottom:15px;
}

.form-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    padding:12px;
    background:#198754;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#157347;
}

.register-link{
    text-align:center;
    margin-top:15px;
}
</style>
</head>

<body>

<div class="login-container">

    <div class="logo">
        <h1>🚜 SmartFarmer</h1>
        <p>Farmer Login</p>
    </div>

    <%
        String error = request.getParameter("error");
        String success = request.getParameter("success");

        if(error != null){
    %>
        <div class="error">
            <%= error %>
        </div>
    <%
        }

        if(success != null){
    %>
        <div class="success">
            <%= success %>
        </div>
    <%
        }
    %>

    <form action="farmerLoginServlet" method="post">

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="text"
                   name="mobile"
                   placeholder="Enter Mobile Number"
                   required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password"
                   name="password"
                   placeholder="Enter Password"
                   required>
        </div>

        <button type="submit">
            Login
        </button>

    </form>

    <div class="register-link">
        Don't have an account?
        <a href="farmer-register.jsp">Register Here</a>
    </div>

</div>

</body>
</html>
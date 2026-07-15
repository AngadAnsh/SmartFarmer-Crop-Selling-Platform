<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Crop Marketplace</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background:#f5f7fa;
    font-family:Arial,sans-serif;
}

.navbar{
    background:#2e8b57;
}

.navbar-brand{
    color:white !important;
    font-weight:bold;
}

.page-title{
    text-align:center;
    margin:40px 0;
    font-weight:bold;
}

.crop-card{
    border:none;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 2px 10px rgba(0,0,0,.1);
    transition:.3s;
}

.crop-card:hover{
    transform:translateY(-5px);
}

.crop-img{
    height:250px;
    width:100%;
    object-fit:cover;
}

.price{
    color:#198754;
    font-weight:bold;
    font-size:22px;
}

.qty{
    color:#0d6efd;
}

.contact{
    color:#555;
}
</style>

</head>
<body>

<nav class="navbar navbar-expand-lg">
     <a class="navbar-brand fw-bold d-flex align-items-center" href="index.jsp">
            <img src="images/logo.png" width="40" class="me-2">
            Smart Farmer
        </a>
</nav>

<div class="container">

    <h1 class="page-title">
        Available Crops
    </h1>

    <div class="row">

<%
try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
        DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/smartfarmer",
            "root",
            "@Angad800");

    String sql =
        "SELECT * FROM crops ORDER BY id DESC";

    PreparedStatement ps =
        con.prepareStatement(sql);

    ResultSet rs =
        ps.executeQuery();

    boolean found = false;

    while(rs.next()){

        found = true;

        String cropName =
            rs.getString("crop_name");

        String price =
            rs.getString("price");

        String quantity =
            rs.getString("quantity");

        String contact =
            rs.getString("contact_no");

        String description =
            rs.getString("description");

        String image =
            rs.getString("image");
%>

        <div class="col-md-4 mb-4">

            <div class="card crop-card">

                <img
                    src="marketplace/<%= image %>"
                    class="crop-img"
                    alt="<%= cropName %>">

                <div class="card-body">

                    <h4 class="text-success">
                        <%= cropName %>
                    </h4>

                    <p>
                        <%= description %>
                    </p>

                    <div class="price">
                        Rs <%= price %> / kg
                    </div>

                    <div class="qty mt-2">
                        Available:
                        <%= quantity %> kg
                    </div>

                    <div class="contact mt-2">
                        Contact:
                        <%= contact %>
                    </div>

                    <form action="PlaceOrderServlet" method="post">
    
    <input type="hidden"
           name="cropId"
           value="<%= rs.getInt("id") %>">

    <button type="submit"
            class="btn btn-success w-100 mt-3">
        Buy Now
    </button>

</form>

                </div>

            </div>

        </div>

<%
    }

    if(!found){
%>

        <div class="col-12">
            <div class="alert alert-warning text-center">
                No crops available.
            </div>
        </div>

<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){
%>

    <div class="col-12">
        <div class="alert alert-danger">
            <%= e.getMessage() %>
        </div>
    </div>

<%
}
%>

    </div>

</div>

</body>
</html>
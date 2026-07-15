<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String farmerName = (String) session.getAttribute("farmerName");
String buyerName = (String) session.getAttribute("buyerName");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Smart Farmer Platform</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">

        <a class="navbar-brand fw-bold d-flex align-items-center" href="index.jsp">
            <img src="images/logo.png" width="40" class="me-2">
            Smart Farmer
        </a>

        <div>

        <%
if(farmerName != null){
%>

    <span class="text-white fw-bold me-2">
        Welcome, <%= farmerName %>
    </span>

    <a href="upload-crop.jsp" class="btn btn-light btn-sm">
        Upload Crop
    </a>


    <a href="farmer-orders.jsp" class="btn btn-info btn-sm">
        Orders
    </a>

    <a href="LogoutServlet" class="btn btn-danger btn-sm">
        Logout
    </a>

<%
}
else if(buyerName != null){
%>

    <span class="text-white fw-bold me-2">
        Welcome, <%= buyerName %>
    </span>

    <a href="crops.jsp" class="btn btn-light btn-sm">
        Marketplace
    </a>

    <a href="buyer-orders.jsp" class="btn btn-info btn-sm">
        My Orders
    </a>

    <a href="LogoutServlet" class="btn btn-danger btn-sm">
        Logout
    </a>

<%
}
else{
%>

    <a href="farmer-login.jsp" class="btn btn-light me-2">
        Login
    </a>

    <a href="farmer-register.jsp" class="btn btn-warning me-2">
        Register Farmer
    </a>

    <a href="buyer-register.jsp" class="btn btn-info">
        Register Buyer
    </a>

<%
}
%>

        </div>

    </div>
</nav>

<!-- HERO SECTION (UNCHANGED) -->
<section class="py-5 text-center"
style="background: url('images/banner.png') no-repeat center center/cover; height:400px;">

  <div class="container">

    <h1 class="display-5 fw-bold">
      Sell Crops Directly Without Middlemen
    </h1>

    <p class="lead mt-3">
      Smart Farmer Platform connects farmers directly with buyers.
    </p>

    <a href="crops.jsp" class="btn btn-success btn-lg mt-3">
      View Marketplace
    </a>

  </div>
</section>


<section class="explore-section py-5 bg-light">
    <div class="container">
        <h3 class="mb-4 text-center fw-bold">Explore Smart Farmer</h3>

        <div class="row g-4">

            <!-- Farmer -->
            <div class="col-md-4">
                <div class="explore-card text-center p-4 shadow rounded">
                    
                    <i class="fas fa-tractor fa-2x text-success mb-3"></i>

                    <h5>Farmer Portal</h5>
                    <p>Upload crop details & sell directly</p>

                    <!-- USE JSP (important) -->
                    <%
if(farmerName != null){
%>

<a href="upload-crop.jsp" class="btn btn-success">
    Upload & Sell
</a>

<%
}else{
%>

<a href="farmer-login.jsp" class="btn btn-success">
    Upload & Sell
</a>

<%
}
%>
                </div>
            </div>

            <!-- Buyer -->
            <div class="col-md-4">
                <div class="explore-card text-center p-4 shadow rounded">
                    
                    <i class="fas fa-shopping-cart fa-2x text-primary mb-3"></i>

                    <h5>Buyer Marketplace</h5>
                    <p>Browse and purchase crops easily</p>

                    <a href="crops.jsp" class="btn btn-primary btn-sm">
                        Browse & Buy
                    </a>
                </div>
            </div>

            <!-- Prices -->
            <div class="col-md-4">
                <div class="explore-card text-center p-4 shadow rounded">
                    
                    <i class="fas fa-chart-line fa-2x text-warning mb-3"></i>

                    <h5>Fair Prices</h5>
                    <p>Get best rates without middlemen</p>

                    <a href="prices.jsp" class="btn btn-warning btn-sm">
                        Best Rates
                    </a>
                </div>
            </div>

        </div>
    </div>
</section>


<!-- FOOTER -->
<footer class="bg-success text-white text-center p-3 mt-5">
  Â© 2026 Smart Farmer Platform | Direct Farmer Marketplace | Designed & Developed by Angad Ansh.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
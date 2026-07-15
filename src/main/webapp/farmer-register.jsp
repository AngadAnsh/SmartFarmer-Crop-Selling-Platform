<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Farmer Registration</title>

<link rel="stylesheet" href="css/style.css">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
<div class="container">

<a class="navbar-brand fw-bold d-flex align-items-center" href="index.html">
      <img src="images/logo.png" width="40" class="me-2">
      Smart Farmer
    </a>
<div>
<a href="farmer-login.jsp" class="btn btn-light">Login</a>
<a href="crops.jsp" class="btn btn-warning">Marketplace</a>
</div>

</div>
</nav>


<!-- Registration Form -->
<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card shadow p-4">

<h2 class="text-center mb-4">Farmer Registration</h2>

<form action="RegisterFarmerServlet" method="post">

<div class="mb-3">
<label class="form-label">Name</label>
<input type="text" name="name" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Mobile</label>
<input type="text" name="mobile" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Village</label>
<input type="text" name="village" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Password</label>
<input type="password" name="password" class="form-control" required>
</div>

<div class="text-center">
<button type="submit" class="btn btn-success">
Register
</button>
</div>

</form>

</div>

</div>

</div>

</div>


<!-- Footer -->
<footer class="bg-success text-white text-center mt-5 p-3">
© 2026 Smart Farmer Platform
</footer>


<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
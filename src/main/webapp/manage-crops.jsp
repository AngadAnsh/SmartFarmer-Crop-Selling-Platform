<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Crops - SmartFarmer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        main {
            flex: 1;
        }
        .navbar-custom {
            background-color: #2d8a5e !important;
            padding: 15px 0;
        }
        .footer-custom {
            background-color: #2d8a5e;
            color: white;
            margin-top: 50px;
        }
        .crop-card {
            border-left: 4px solid #2d8a5e;
        }
        .crop-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
        }
        .btn-delete {
            background-color: #dc3545;
            border-color: #dc3545;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>

<%
    String farmerEmail = (String) session.getAttribute("farmerEmail");
    String farmerName = (String) session.getAttribute("farmerName");
    
    if (farmerEmail == null) {
        response.sendRedirect("farmer-login.jsp?error=Please login first");
        return;
    }
%>

<!-- Navbar (SAME AS farmer-dashboard.jsp) -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold" href="/SmartFarmer/index.html">
            🚜 SmartFarmer
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto gap-2">
                <li class="nav-item">
                    <span class="nav-link"><i class="bi bi-person"></i> <%= farmerName %></span>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/SmartFarmer/farmer-dashboard.jsp">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="/SmartFarmer/manage-crops.jsp">My Crops</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/SmartFarmer/index.html">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link btn btn-light btn-sm text-dark fw-bold" href="/SmartFarmer/logout.jsp">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="bg-light">
    <div class="container mt-5">

        <a href="/SmartFarmer/farmer-dashboard.jsp" class="btn btn-outline-secondary mb-3">
            <i class="bi bi-arrow-left"></i> Back to Dashboard
        </a>

        <h2 class="mb-4 fw-bold">
            <i class="fas fa-list"></i> My Uploaded Crops
        </h2>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            
            if (success != null) {
        %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle"></i> <%= success %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-circle"></i> <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-success">
                    <tr>
                        <th>Image</th>
                        <th>Crop Name</th>
                        <th>Price/kg</th>
                        <th>Quantity</th>
                        <th>Contact</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        String marketplacePath = getServletContext().getRealPath("") + File.separator + "marketplace" + File.separator;
                        String cropsFile = marketplacePath + "crops.txt";
                        
                        List<String[]> cropsList = new ArrayList<>();
                        
                        try {
                            File file = new File(cropsFile);
                            if (file.exists()) {
                                BufferedReader reader = new BufferedReader(new FileReader(file));
                                String line;
                                while ((line = reader.readLine()) != null) {
                                    String[] parts = line.split("\\|");
                                    if (parts.length >= 7 && parts[6].equals(farmerEmail)) {
                                        cropsList.add(parts);
                                    }
                                }
                                reader.close();
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='7'><div class='alert alert-danger'>Error reading crops: " + e.getMessage() + "</div></td></tr>");
                        }
                        
                        if (cropsList.isEmpty()) {
                    %>
                        <tr>
                            <td colspan="7" class="text-center text-muted py-5">
                                <i class="fas fa-inbox" style="font-size: 48px;"></i>
                                <p class="mt-3">No crops uploaded yet. <a href="/SmartFarmer/farmer-dashboard.jsp">Upload your first crop</a></p>
                            </td>
                        </tr>
                    <%
                        } else {
                            for (String[] crop : cropsList) {
                                String cropName = crop[0];
                                String price = crop[1];
                                String quantity = crop[2];
                                String contactNo = crop[3];
                                String description = crop[4];
                                String imageFile = crop[5];
                    %>
                        <tr class="crop-card">
                            <td>
                                <img src="/SmartFarmer/marketplace/<%= imageFile %>" class="crop-image" alt="<%= cropName %>" onerror="this.src='https://via.placeholder.com/100?text=<%= cropName %>'">
                            </td>
                            <td>
                                <strong><%= cropName %></strong>
                            </td>
                            <td>
                                <i class="fa-solid fa-indian-rupee-sign"></i><%= price %>
                            </td>
                            <td>
                                <%= quantity %> kg
                            </td>
                            <td>
                                <small><i class="fas fa-phone"></i> <%= contactNo %></small>
                            </td>
                            <td>
                                <small><%= description.length() > 50 ? description.substring(0, 50) + "..." : description %></small>
                            </td>
                            <td>
                                <form action="deleteCrop" method="post" style="display:inline;">
                                    <input type="hidden" name="cropName" value="<%= cropName %>">
                                    <input type="hidden" name="imageFile" value="<%= imageFile %>">
                                    <button type="submit" class="btn btn-sm btn-delete" onclick="return confirm('Are you sure you want to delete this crop?');">
                                        <i class="fas fa-trash"></i> Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>
        </div>

        <div class="mt-4 mb-5">
            <a href="/SmartFarmer/farmer-dashboard.jsp" class="btn btn-success">
                <i class="fas fa-plus"></i> Upload New Crop
            </a>
        </div>

    </div>
</main>

<!-- Footer (SAME AS farmer-dashboard.jsp) -->
<footer class="footer-custom mt-auto">
    <div class="container-fluid py-4">
        <div class="text-center">
            <p class="mb-0">&copy; 2026 SmartFarmer Platform. All rights reserved.</p>
            <small>Connecting Farmers Directly with Buyers</small>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed - SmartFarmer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #2d8a5e 0%, #1f5a3d 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .confirmation-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            padding: 50px;
            text-align: center;
            max-width: 500px;
        }
        .success-icon {
            font-size: 70px;
            color: #2d8a5e;
            margin-bottom: 20px;
            animation: bounceIn 0.6s;
        }
        @keyframes bounceIn {
            0% { transform: scale(0); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }
        .order-id {
            background-color: #e8f5e9;
            padding: 15px;
            border-radius: 8px;
            margin: 20px 0;
            font-weight: bold;
            color: #2d8a5e;
        }
        .btn-primary {
            background-color: #2d8a5e;
            border-color: #2d8a5e;
        }
        .btn-primary:hover {
            background-color: #1f5a3d;
        }
    </style>
</head>
<body>

<div class="confirmation-card">
    <div class="success-icon">
        <i class="fas fa-check-circle"></i>
    </div>

    <h2 class="fw-bold mb-3">Order Placed Successfully!</h2>
    <p class="text-muted mb-4">Thank you for your order. We're processing it now.</p>

    <%
        String orderId = request.getParameter("orderId");
        String buyerName = request.getParameter("buyerName");
        String amount = request.getParameter("amount");
    %>

    <div class="order-id">
        Order ID: <%= orderId %>
    </div>

    <div class="mb-4">
        <p><strong>Customer Name:</strong> <%= buyerName %></p>
        <p><strong>Order Amount:</strong> ₹<%= amount %></p>
        <p><strong>Status:</strong> <span class="badge bg-success">Confirmed</span></p>
    </div>

    <div class="alert alert-info">
        <i class="fas fa-truck"></i> Your order will be delivered within 3-5 business days.
    </div>

    <div class="d-grid gap-2">
        <a href="/SmartFarmer/crops.jsp" class="btn btn-primary btn-lg">
            <i class="fas fa-shopping-cart"></i> Continue Shopping
        </a>
        <a href="/SmartFarmer/index.html" class="btn btn-outline-secondary">
            <i class="fas fa-home"></i> Back to Home
        </a>
    </div>
</div>

</body>
</html>
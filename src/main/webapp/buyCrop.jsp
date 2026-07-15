<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - SmartFarmer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        main {
            flex: 1;
        }
        .navbar-custom {
            background-color: #2d8a5e !important;
        }
        .footer-custom {
            background-color: #2d8a5e;
            color: white;
            margin-top: 50px;
        }
        .checkout-card {
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .order-summary {
            background-color: #e8f5e9;
            border-left: 4px solid #2d8a5e;
        }
        .btn-checkout {
            background-color: #2d8a5e;
            border-color: #2d8a5e;
        }
        .btn-checkout:hover {
            background-color: #1f5a3d;
        }
    </style>
</head>
<body>

<!-- Navbar -->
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
                    <a class="nav-link" href="/SmartFarmer/crops.jsp">Marketplace</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/SmartFarmer/index.html">Home</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="bg-light">
    <div class="container py-5">
        <h2 class="mb-4 fw-bold">
            <i class="fas fa-shopping-cart"></i> Checkout
        </h2>

        <div class="row g-4">

            <!-- Order Summary (Right side on desktop) -->
            <div class="col-lg-4 order-lg-2">
                <div class="card checkout-card order-summary">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0"><i class="fas fa-receipt"></i> Order Summary</h5>
                    </div>
                    <div class="card-body">
                        <%
                            String cropName = request.getParameter("cropName");
                            String price = request.getParameter("price");
                            String quantity = request.getParameter("quantity") != null ? request.getParameter("quantity") : "1";
                            
                            if (cropName == null || price == null) {
                                out.println("<div class='alert alert-danger'>Invalid crop selection. <a href='/SmartFarmer/crops.jsp'>Go back</a></div>");
                                return;
                            }
                            
                            double pricePerKg = Double.parseDouble(price);
                            double qty = Double.parseDouble(quantity);
                            double totalPrice = pricePerKg * qty;
                        %>
                        
                        <table class="table table-sm">
                            <tr>
                                <td><strong>Crop:</strong></td>
                                <td><%= cropName %></td>
                            </tr>
                            <tr>
                                <td><strong>Price/kg:</strong></td>
                                <td>₹<%= String.format("%.2f", pricePerKg) %></td>
                            </tr>
                            <tr>
                                <td><strong>Quantity (kg):</strong></td>
                                <td><%= String.format("%.2f", qty) %></td>
                            </tr>
                            <tr>
                                <td colspan="2"><hr></td>
                            </tr>
                            <tr style="background-color: #fff9c4;">
                                <td><strong>Total Amount:</strong></td>
                                <td><strong>₹<%= String.format("%.2f", totalPrice) %></strong></td>
                            </tr>
                        </table>

                        <div class="alert alert-info mt-3">
                            <small><i class="fas fa-info-circle"></i> Delivery within 3-5 business days</small>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Payment Form (Left side on desktop) -->
            <div class="col-lg-8 order-lg-1">
                <div class="card checkout-card">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0"><i class="fas fa-credit-card"></i> Payment Details</h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="placeOrder" method="post" id="paymentForm">

                            <!-- Buyer Details Section -->
                            <h6 class="mb-3 fw-bold text-success">
                                <i class="fas fa-user"></i> Buyer Information
                            </h6>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">Full Name *</label>
                                <input type="text" name="buyerName" class="form-control" placeholder="Enter your full name" required>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">Email Address *</label>
                                    <input type="email" name="buyerEmail" class="form-control" placeholder="your@email.com" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">Phone Number *</label>
                                    <input type="tel" name="buyerPhone" class="form-control" pattern="[0-9]{10}" placeholder="10-digit number" required>
                                </div>
                            </div>

                            <!-- Delivery Address Section -->
                            <h6 class="mb-3 fw-bold text-success mt-4">
                                <i class="fas fa-map-marker-alt"></i> Delivery Address
                            </h6>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">Street Address *</label>
                                <input type="text" name="street" class="form-control" placeholder="House no., Building name" required>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">City *</label>
                                    <input type="text" name="city" class="form-control" placeholder="City name" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-semibold">Postal Code *</label>
                                    <input type="text" name="postalCode" class="form-control" placeholder="Postal code" pattern="[0-9]{6}" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">State *</label>
                                <input type="text" name="state" class="form-control" placeholder="State name" required>
                            </div>

                            <!-- Payment Method Section -->
                            <h6 class="mb-3 fw-bold text-success mt-4">
                                <i class="fas fa-wallet"></i> Payment Method
                            </h6>

                            <div class="mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" id="card" value="Credit/Debit Card" checked required>
                                    <label class="form-check-label" for="card">
                                        <i class="fas fa-credit-card"></i> Credit/Debit Card
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" id="upi" value="UPI" required>
                                    <label class="form-check-label" for="upi">
                                        <i class="fas fa-mobile-alt"></i> UPI
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="paymentMethod" id="netbanking" value="Net Banking" required>
                                    <label class="form-check-label" for="netbanking">
                                        <i class="fas fa-university"></i> Net Banking
                                    </label>
                                </div>
                            </div>

                            <!-- Card Details (shown when card is selected) -->
                            <div id="cardDetails" class="border p-3 rounded mb-3">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Cardholder Name *</label>
                                    <input type="text" name="cardholderName" class="form-control" placeholder="Name on card">
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Card Number *</label>
                                    <input type="text" name="cardNumber" class="form-control" placeholder="1234 5678 9012 3456" maxlength="19">
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-semibold">Expiry Date *</label>
                                        <input type="text" name="expiryDate" class="form-control" placeholder="MM/YY" maxlength="5">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label fw-semibold">CVV *</label>
                                        <input type="password" name="cvv" class="form-control" placeholder="123" maxlength="3">
                                    </div>
                                </div>
                            </div>

                            <!-- UPI Details (hidden by default) -->
                            <div id="upiDetails" class="border p-3 rounded mb-3" style="display:none;">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">UPI ID *</label>
                                    <input type="text" name="upiId" class="form-control" placeholder="username@upi">
                                </div>
                            </div>

                            <!-- Hidden Fields for Order -->
                            <input type="hidden" name="cropName" value="<%= cropName %>">
                            <input type="hidden" name="price" value="<%= price %>">
                            <input type="hidden" name="quantity" value="<%= quantity %>">
                            <input type="hidden" name="totalAmount" value="<%= totalPrice %>">

                            <!-- Terms & Conditions -->
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="terms" name="terms" required>
                                <label class="form-check-label" for="terms">
                                    I agree to the <a href="#" target="_blank">Terms & Conditions</a> and <a href="#" target="_blank">Privacy Policy</a>
                                </label>
                            </div>

                            <!-- Action Buttons -->
                            <div class="d-grid gap-2 d-md-flex justify-content-md-between mt-4">
                                <a href="/SmartFarmer/crops.jsp" class="btn btn-outline-secondary">
                                    <i class="fas fa-arrow-left"></i> Back to Marketplace
                                </a>
                                <button type="submit" class="btn btn-checkout btn-lg">
                                    <i class="fas fa-lock"></i> Place Order (₹<%= String.format("%.2f", totalPrice) %>)
                                </button>
                            </div>

                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>
</main>

<!-- Footer -->
<footer class="footer-custom mt-auto">
    <div class="container-fluid py-4">
        <div class="text-center">
            <p class="mb-0">&copy; 2026 SmartFarmer Platform. All rights reserved.</p>
            <small>Secure Marketplace for Direct Farm Products</small>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Toggle payment method details
    document.querySelectorAll('input[name="paymentMethod"]').forEach(radio => {
        radio.addEventListener('change', function() {
            document.getElementById('cardDetails').style.display = this.value === 'Credit/Debit Card' ? 'block' : 'none';
            document.getElementById('upiDetails').style.display = this.value === 'UPI' ? 'block' : 'none';
        });
    });

    // Format card number with spaces
    document.querySelector('input[name="cardNumber"]').addEventListener('input', function(e) {
        let value = e.target.value.replace(/\s/g, '');
        let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
        e.target.value = formattedValue;
    });

    // Format expiry date
    document.querySelector('input[name="expiryDate"]').addEventListener('input', function(e) {
        let value = e.target.value.replace(/\D/g, '');
        if (value.length >= 2) {
            value = value.slice(0, 2) + '/' + value.slice(2, 4);
        }
        e.target.value = value;
    });

    // Form validation
    document.getElementById('paymentForm').addEventListener('submit', function(e) {
        let paymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;
        
        if (paymentMethod === 'Credit/Debit Card') {
            let cardNumber = document.querySelector('input[name="cardNumber"]').value.replace(/\s/g, '');
            if (cardNumber.length !== 16) {
                e.preventDefault();
                alert('Please enter a valid 16-digit card number');
            }
        }
    });
</script>

</body>
</html>
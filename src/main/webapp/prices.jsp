<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Crop Market Prices</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f4f4;
    margin:0;
    padding:20px;
}

h1{
    text-align:center;
    color:#2e7d32;
}

table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

th{
    background:#2e7d32;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
    border:1px solid #ddd;
}

tr:nth-child(even){
    background:#f9f9f9;
}

.updated{
    text-align:center;
    margin:15px;
    color:#555;
}
</style>

</head>
<body>

<h1>Current Crop Market Prices</h1>

<div class="updated">
    Market Prices (Sample Data)
</div>

<table>

<tr>
    <th>Crop</th>
    <th>Category</th>
    <th>Price (Rs./Quintal)</th>
</tr>

<tr>
    <td>Wheat</td>
    <td>Cereal</td>
    <td>2450</td>
</tr>

<tr>
    <td>Rice</td>
    <td>Cereal</td>
    <td>3200</td>
</tr>

<tr>
    <td>Maize</td>
    <td>Cereal</td>
    <td>2200</td>
</tr>

<tr>
    <td>Bajra</td>
    <td>Cereal</td>
    <td>2350</td>
</tr>

<tr>
    <td>Jowar</td>
    <td>Cereal</td>
    <td>2800</td>
</tr>

<tr>
    <td>Gram</td>
    <td>Pulse</td>
    <td>5400</td>
</tr>

<tr>
    <td>Tur Dal</td>
    <td>Pulse</td>
    <td>7200</td>
</tr>

<tr>
    <td>Moong</td>
    <td>Pulse</td>
    <td>7600</td>
</tr>

<tr>
    <td>Urad</td>
    <td>Pulse</td>
    <td>7000</td>
</tr>

<tr>
    <td>Soybean</td>
    <td>Oil Seed</td>
    <td>4500</td>
</tr>

<tr>
    <td>Groundnut</td>
    <td>Oil Seed</td>
    <td>6200</td>
</tr>

<tr>
    <td>Mustard</td>
    <td>Oil Seed</td>
    <td>5900</td>
</tr>

<tr>
    <td>Cotton</td>
    <td>Cash Crop</td>
    <td>7100</td>
</tr>

<tr>
    <td>Sugarcane</td>
    <td>Cash Crop</td>
    <td>380</td>
</tr>

<tr>
    <td>Potato</td>
    <td>Vegetable</td>
    <td>1800</td>
</tr>

<tr>
    <td>Onion</td>
    <td>Vegetable</td>
    <td>2400</td>
</tr>

<tr>
    <td>Tomato</td>
    <td>Vegetable</td>
    <td>2100</td>
</tr>

<tr>
    <td>Cabbage</td>
    <td>Vegetable</td>
    <td>1600</td>
</tr>

<tr>
    <td>Cauliflower</td>
    <td>Vegetable</td>
    <td>1900</td>
</tr>

<tr>
    <td>Green Peas</td>
    <td>Vegetable</td>
    <td>2800</td>
</tr>

</table>

<br>

<div style="text-align:center;">
    <a href="index.jsp">
        <button style="
            background:#2e7d32;
            color:white;
            border:none;
            padding:10px 20px;
            border-radius:5px;
            cursor:pointer;">
            Back to Home
        </button>
    </a>
</div>

</body>
</html>
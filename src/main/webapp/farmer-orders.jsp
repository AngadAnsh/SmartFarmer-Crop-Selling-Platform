<%@ page import="java.sql.*" %>
<%@ page import="smartFarmer.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Orders Received</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f4f6f9;
    padding:40px;
}

.container{
    width:95%;
    max-width:1400px;
    margin:auto;
    background:#fff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#2c3e50;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#27ae60;
    color:white;
    padding:14px;
    text-align:center;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:nth-child(even){
    background:#f9f9f9;
}

tr:hover{
    background:#eefaf1;
}

.crop-img{
    width:70px;
    height:70px;
    object-fit:cover;
    border-radius:10px;
    border:1px solid #ddd;
}

.btn{
    display:inline-block;
    margin-top:20px;
    padding:12px 25px;
    background:#27ae60;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

.btn:hover{
    background:#219150;
}

.no-orders{
    text-align:center;
    color:#666;
    padding:20px;
}
</style>
</head>

<body>

<div class="container">

<h2>Orders Received</h2>

<table>

<tr>
    <th>Order ID</th>
    <th>Image</th>
    <th>Crop Name</th>
    <th>Buyer Name</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Order Date</th>
</tr>

<%
try{

    Connection con = DBConnection.getConnection();

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(
    	    "SELECT o.id, o.buyer_name, o.quantity, " +
    	    "o.total_price, o.order_date, " +
    	    "c.crop_name, c.image " +
    	    "FROM orders o " +
    	    "JOIN crops c ON o.crop_id = c.id " +
    	    "ORDER BY o.id DESC"
    	);

    boolean found = false;

    while(rs.next()){

        found = true;
%>

<tr>
    <td><%= rs.getInt("id") %></td>

    <td>
        <img src="marketplace/<%= rs.getString("image") %>"
     class="crop-img">
    </td>

    <td><%= rs.getString("crop_name") %></td>

    <td><%= rs.getString("buyer_name") %></td>

    <td>Rs. <%= rs.getDouble("total_price") %></td>
    
    <td><%= rs.getInt("quantity") %></td>

    <td><%= rs.getTimestamp("order_date") %></td>
</tr>

<%
    }

    if(!found){
%>

<tr>
    <td colspan="7" class="no-orders">
        No orders found.
    </td>
</tr>

<%
    }

    rs.close();
    st.close();
    con.close();

}catch(Exception e){
%>

<tr>
    <td colspan="7">
        Error: <%= e.getMessage() %>
    </td>
</tr>

<%
}
%>

</table>

<a href="index.jsp" class="btn">Back</a>

</div>

</body>
</html>
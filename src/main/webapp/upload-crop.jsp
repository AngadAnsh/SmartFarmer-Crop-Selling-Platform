<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Crop</title>

<style>
body{
    background:#f4f6f9;
    font-family:Arial,sans-serif;
}

.container{
    width:600px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.1);
}

h2{
    text-align:center;
    color:#2e7d32;
}

input,
textarea{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:8px;
    box-sizing:border-box;
}

button{
    background:#2e7d32;
    color:white;
    border:none;
    padding:12px 25px;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#1b5e20;
}
</style>

</head>
<body>

<div class="container">

<h2>Upload Crop</h2>

<form action="uploadCrop1"
      method="post"
      enctype="multipart/form-data">

  
    <input type="text" name="cropName" placeholder="Crop Name" required>

    <input type="number" name="quantity" placeholder="Quantity (Kg)" required>

    <input type="number" step="0.01" name="price" placeholder="Price Per Kg" required>

    <input type="text" name="contactNo" placeholder="Contact Number" required>

    <textarea name="description" placeholder="Crop Description"></textarea>

    <input type="file" name="image" required>

    <button type="submit">Upload Crop</button>



<textarea
       name="description"
       placeholder="Crop Description"></textarea>
   

</form>
</div>

</body>
</html>
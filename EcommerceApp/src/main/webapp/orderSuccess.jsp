<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    String productName = request.getParameter("productName");
    String totalPriceStr = request.getParameter("totalPrice");
    int totalPrice = 0;

    if (totalPriceStr != null) {
        try {
            totalPrice = Integer.parseInt(totalPriceStr);
        } catch (NumberFormatException e) {
            totalPrice = 0; // fallback if parsing fails
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f2f5; margin:0; }
        .container { width: 80%; max-width: 500px; margin: 50px auto; background: #fff; padding: 30px; border-radius: 10px; text-align: center; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { color: #28a745; margin-bottom: 20px; }
        p { font-size: 1.1em; margin-bottom: 20px; }
        .btn { padding: 10px 20px; background: #007bff; color: #fff; border: none; border-radius: 5px; text-decoration: none; cursor: pointer; }
        .btn:hover { background: #0056b3; }
    </style>
</head>
<body>
<div class="container">
    <h2>Order Successful!</h2>
    <p>Your order for <b><%= productName != null ? productName : "product" %></b> <br>
       Total Price: <b>₹<%= totalPrice %></b><br>is confirmed.</p>
    <a href="Categories" class="btn">Continue Shopping</a>
</div>
</body>
</html>

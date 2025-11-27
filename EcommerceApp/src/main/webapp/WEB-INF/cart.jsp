<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.Ecommerce.Controller.Product" %>
<%
    List<Product> cart = (List<Product>) session.getAttribute("cart");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Cart</title>
    <style>
        body { font-family: Arial, sans-serif; margin:0; background:#f4f4f4; }
        .container { width: 80%; margin: 20px auto; background:#fff; padding:20px; border-radius:10px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 10px; text-align: center; border-bottom: 1px solid #ddd; }
        th { background: #007bff; color: #fff; }
        .btn { padding: 5px 10px; background:#28a745; color:#fff; border:none; border-radius:5px; cursor:pointer; text-decoration:none; }
        .btn:hover { background:#218838; }
        .remove-btn { background:#dc3545; }
        .remove-btn:hover { background:#c82333; }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Cart</h2>
    <% if(cart != null && !cart.isEmpty()) { %>
    <table>
        <tr>
            <th>Name</th>
            <th>Price</th>
            <th>Action</th>
        </tr>
        <% int total = 0;
           for(Product p : cart) { 
               total += p.getPrice();
        %>
        <tr>
            <td><%= p.getName() %></td>
            <td>₹<%= p.getPrice() %></td>
            <td>
                <form action="RemoveFromCart" method="post">
                    <input type="hidden" name="productId" value="<%= p.getId() %>">
                    <button type="submit" class="btn remove-btn">Remove</button>
                </form>
            </td>
        </tr>
        <% } %>
        <tr>
            <th>Total</th>
            <th>₹<%= total %></th>
            <th>
                <form action="checkout.jsp" method="get">
                    <button type="submit" class="btn">Proceed to Checkout</button>
                </form>
            </th>
        </tr>
    </table>
    <% } else { %>
        <p>Your cart is empty.</p>
    <% } %>
</div>
</body>
</html>

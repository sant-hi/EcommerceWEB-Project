<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.Ecommerce.Controller.Product" %>
<%
    Product[] products = (Product[]) request.getAttribute("products");
    String category = (String) request.getAttribute("category");
    String subCategory = (String) request.getAttribute("subCategory");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Products - <%= category %> / <%= subCategory %></title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 0; padding: 0; }
        .container { width: 80%; margin: 20px auto; background: #fff; padding: 20px; border-radius: 10px; }
        h2 { color: #333; }
        .product-grid { display: flex; flex-wrap: wrap; gap: 20px; }
        .product-card { background: #fafafa; padding: 15px; border-radius: 10px; width: 200px; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .product-card h3 { font-size: 18px; margin: 10px 0; }
        .product-card p { font-size: 16px; margin: 5px 0; color: #555; }
        .btn { display: inline-block; padding: 8px 12px; background: #28a745; color: #fff; text-decoration: none; border-radius: 5px; border: none; cursor: pointer; }
        .btn:hover { background: #218838; }
    </style>
</head>
<body>
<div class="container">
    <h2>Products in <%= category %> → <%= subCategory %></h2>
    <div class="product-grid">
        <% if (products != null && products.length > 0) {
               for (Product p : products) { %>
            <div class="product-card">
                <h3><%= p.getName() %></h3>
                <p>₹<%= p.getPrice() %></p>
                <form action="Checkout" method="get">
                    <input type="hidden" name="productName" value="<%= p.getName() %>">
                    <input type="hidden" name="price" value="<%= p.getPrice() %>">
                    <button type="submit" class="btn">Buy Now</button>
                </form>
                
                <form action="AddToCart" method="post">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <input type="hidden" name="productName" value="<%= p.getName() %>">
                        <input type="hidden" name="price" value="<%= p.getPrice() %>">
                        <input type="hidden" name="category" value="<%= category %>">
                        <input type="hidden" name="sub_category" value="<%= subCategory %>">
                        <button type="submit" class="btn" style="background:#007bff;">Add to Cart</button>
                    </form>
            </div>
        <%   }
           } else { %>
            <p>No products found for this subcategory.</p>
        <% } %>
    </div>
</div>
</body>
</html>

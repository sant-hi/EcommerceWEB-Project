<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String category = (String) request.getAttribute("category");
String[] subCategories = (String[]) request.getAttribute("subCategories");
%>
<!DOCTYPE html>
<html>
<head>
  <title>Select Subcategory - MyShop</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
  <h2>Select Subcategory for <%= category %></h2>
 <form action="Products" method="get">
    <input type="hidden" name="category" value="<%= category %>">
    <select name="sub_category" required>
        <% for(String sub : subCategories) { %>
            <option value="<%= sub %>"><%= sub %></option>
        <% } %>
    </select>
    <input type="submit" value="View Products">
</form>

</div>
</body>
</html>

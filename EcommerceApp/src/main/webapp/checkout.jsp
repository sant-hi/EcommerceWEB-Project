<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List, com.Ecommerce.Controller.Product" %>
<%
    List<Product> cart = (List<Product>) session.getAttribute("cart");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: #f0f2f5; 
            margin: 0; 
            color: #333;
        }

        .container { 
            width: 90%; 
            max-width: 800px; 
            margin: 40px auto; 
            background: #fff; 
            padding: 30px; 
            border-radius: 12px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.1); 
        }

        h2 { 
            text-align: center; 
            margin-bottom: 25px; 
            color: #007bff;
        }

        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-bottom: 20px;
        }

        th, td { 
            padding: 12px 15px; 
            text-align: center; 
            border-bottom: 1px solid #ddd; 
        }

        th { 
            background: #007bff; 
            color: #fff; 
            font-weight: 600;
            text-transform: uppercase;
        }

        tr:hover { background: #f1f1f1; }

        .btn { 
            display: block;
            width: 200px;
            margin: 0 auto;
            padding: 10px 0; 
            background: #28a745; 
            color: #fff; 
            border: none; 
            border-radius: 5px; 
            font-size: 1em;
            font-weight: bold;
            cursor: pointer; 
            transition: all 0.2s ease-in-out;
            text-decoration: none;
            text-align: center;
        }

        .btn:hover { background: #218838; transform: translateY(-2px); }

        .total-row td { 
            font-weight: bold; 
            font-size: 1.1em; 
            color: #000; 
        }

        p.empty-cart { 
            text-align: center; 
            font-size: 1.2em; 
            margin-top: 20px; 
            color: #555; 
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Checkout</h2>

    <% if (cart != null && !cart.isEmpty()) { %>
        <table>
            <tr>
                <th>Product Name</th>
                <th>Price</th>
            </tr>
            <%
                int total = 0;
                for(Product p : cart) { 
                    total += p.getPrice();
            %>
            <tr>
                <td><%= p.getName() %></td>
                <td>₹<%= p.getPrice() %></td>
            </tr>
            <% } %>
            <tr class="total-row">
                <td>Total</td>
                <td>₹<%= total %></td>
            </tr>
        </table>
       <form action="orderSuccess.jsp" method="get">
    <input type="hidden" name="productName" value="<%= cart.size() == 1 ? cart.get(0).getName() : "Multiple Products" %>">
    <input type="hidden" name="totalPrice" value="<%= total %>">
    <button type="submit" class="btn">Confirm Order</button>
</form>
    <% } else { %>
        <p class="empty-cart">Your cart is empty.</p>
    <% } %>

</div>
</body>
</html>

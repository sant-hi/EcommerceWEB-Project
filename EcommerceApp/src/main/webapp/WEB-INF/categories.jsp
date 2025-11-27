<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
String[] categories = (String[]) request.getAttribute("categories");
%>
<!DOCTYPE html>
<html>
<head>
  <title>Categories - MyShop</title>
  <link rel="stylesheet" href="style.css">
  <style>
    /* Reset & base styling */
    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      background-color: #fff;
      padding: 40px 50px;
      border-radius: 20px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
      text-align: center;
      width: 380px;
      animation: fadeIn 0.8s ease-in-out;
    }

    h2 {
      margin-bottom: 25px;
      color: #333;
      font-size: 26px;
      letter-spacing: 1px;
    }

    select {
      width: 100%;
      padding: 12px;
      font-size: 16px;
      border: 2px solid #ddd;
      border-radius: 8px;
      outline: none;
      transition: all 0.3s ease;
      margin-bottom: 25px;
    }

    select:focus {
      border-color: #6a11cb;
      box-shadow: 0 0 8px rgba(106, 17, 203, 0.3);
    }

    button {
      width: 100%;
      padding: 12px;
      background: linear-gradient(135deg, #6a11cb, #2575fc);
      border: none;
      color: white;
      font-size: 16px;
      font-weight: 600;
      border-radius: 8px;
      cursor: pointer;
      transition: transform 0.2s ease, background 0.3s ease;
    }

    button:hover {
      transform: scale(1.05);
      background: linear-gradient(135deg, #2575fc, #6a11cb);
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Select a Category</h2>
    <form action="Products" method="get">
      <select name="category" required>
        <% if (categories != null) {
             for(String cat : categories) { %>
               <option value="<%=cat%>"><%=cat%></option>
        <%   }
           } else { %>
             <option disabled>No categories available</option>
        <% } %>
      </select>
      <button type="submit">View Products</button>
    </form>
  </div>
</body>
</html>

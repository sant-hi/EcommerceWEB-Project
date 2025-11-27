package com.Control;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddToCart")
public class AddToCart extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        int id = Integer.parseInt(req.getParameter("productId"));
        String name = req.getParameter("productName");
        double price = Double.parseDouble(req.getParameter("price"));

        Product p = new Product();
        p.setId(id);
        p.setName(name);
        p.setPrice(price);

        cart.add(p);
        session.setAttribute("cart", cart);

        res.sendRedirect("cart.jsp");

    }
}


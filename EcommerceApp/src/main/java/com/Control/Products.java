package com.Control;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.Model.Model;


@WebServlet("/Products")
public class Products extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String category = req.getParameter("category");
       

        System.out.println("Category: " + category);
       

        Model model = new Model();
       
        model.closeResources();

        req.setAttribute("category", category);
      
        Object products = null;
		req.setAttribute("products", products);

        req.getRequestDispatcher("products.jsp").forward(req, res);
    }
}

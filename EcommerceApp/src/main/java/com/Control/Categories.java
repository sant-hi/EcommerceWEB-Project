package com.Control;


import java.io.IOException;

import com.Model.Model;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/Categories")
public class Categories extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            res.sendRedirect("Login.html");
            return;
        }

        Model model = new Model();
        String[] categories = model.getCategories();
        model.closeResources();

        req.setAttribute("categories", categories);
        req.getRequestDispatcher("Categories.jsp").forward(req, res);
    }
}

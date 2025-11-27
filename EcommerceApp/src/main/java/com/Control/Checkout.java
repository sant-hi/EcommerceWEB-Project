package com.Control;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/Checkout")
public class Checkout extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	
    	HttpSession session = req.getSession(false);
    	if (session == null || session.getAttribute("userEmail") == null) {
    	    res.sendRedirect("Login.html");
    	    return;
    	}

    	
        String productId = req.getParameter("productId");
        String price = req.getParameter("price");
        req.setAttribute("productId", productId);
        req.setAttribute("price", price);
        req.getRequestDispatcher("orderSuccess.jsp").forward(req, res);
    }
}

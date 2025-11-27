package com.Control;

import java.io.IOException;

import com.Model.Model;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/Login")
public class Login extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        Model model = new Model();
        model.setEmail(email);
        model.setPassword(password);

        try {
            if (model.loginUser()) {
                HttpSession session = req.getSession();
                session.setAttribute("userEmail", email);
                res.sendRedirect("Categories");
            } else {
                res.getWriter().println("<h3>Login Failed! <a href='Login.html'>Try Again</a></h3>");
            }
        } finally {
            model.closeResources();
        }
    }
}

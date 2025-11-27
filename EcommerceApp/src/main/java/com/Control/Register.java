package com.Control;

import java.io.IOException;

import com.Model.Model;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Register")
public class Register extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String uname = req.getParameter("uname");
        String email = req.getParameter("email");
        long phone = Long.parseLong(req.getParameter("phone"));
        String password = req.getParameter("password");

        Model model = new Model();
        model.setUname(uname);
        model.setEmail(email);
        model.setPhn(phone);
        model.setPassword(password);

        if (model.registerUser()) {
        	 res.sendRedirect("/EcommerceApp/RegisterSuccess.html");
        } else {
        	 res.sendRedirect("/EcommerceApp/RegisterFail.html");
        }
        model.closeResources();
    }
}

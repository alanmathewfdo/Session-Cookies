package com.moodify.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");

        // Save in session
        HttpSession session = req.getSession();
        session.setAttribute("username", username);

        // Fix: encode spaces in cookie value
        String encodedUsername = username.replace(" ", "_");

        // Save cookie
        Cookie userCookie = new Cookie("moodifyUser", encodedUsername);
        userCookie.setMaxAge(7 * 24 * 60 * 60);
        res.addCookie(userCookie);

        res.sendRedirect("mood.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("index.jsp");
    }
}
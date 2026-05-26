package com.moodify.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/clear")
public class ClearServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        // 1. Destroy Session
        HttpSession session = req.getSession(false);
        if(session != null) {
            session.invalidate();
        }

        // 2. Clear all Cookies
        Cookie[] cookies = req.getCookies();
        if(cookies != null) {
            for(Cookie c : cookies) {
                c.setMaxAge(0);  // Delete cookie
                res.addCookie(c);
            }
        }

        // 3. Go back to home
        res.sendRedirect("index.jsp");
    }
}
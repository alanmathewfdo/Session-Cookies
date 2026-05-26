package com.moodify.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/mood")
public class MoodServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        // 1. Get mood from form
        String mood = req.getParameter("mood");

        // 2. Get existing session
        HttpSession session = req.getSession();

        // 3. Check username exists
        if(session.getAttribute("username") == null) {
            res.sendRedirect("index.jsp");
            return;
        }

        // 4. Save mood in session
        session.setAttribute("userMood", mood);

        // 5. Save mood in cookie (remember for next visit)
        Cookie moodCookie = new Cookie("lastMood", mood);
        moodCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
        res.addCookie(moodCookie);

        // 6. Go to artist selection
        res.sendRedirect("artists.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("mood.jsp");
    }
}
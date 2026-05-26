package com.moodify.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.net.URLEncoder;

@WebServlet("/artists")
public class ArtistServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        // 1. Get selected artists
        String[] artists = req.getParameterValues("artists");

        // 2. Get session
        HttpSession session = req.getSession();

        // 3. Check session valid
        if(session.getAttribute("username") == null) {
            res.sendRedirect("index.jsp");
            return;
        }

        // 4. Save artists in session
        if(artists != null) {
            session.setAttribute("userArtists", artists);

            // Fix: encode artist name before saving to cookie
            // "Taylor Swift" → "Taylor+Swift" ✅
            String encodedArtist = URLEncoder
                    .encode(artists[0], "UTF-8");

            Cookie artistCookie = new Cookie("favoriteArtist",
                    encodedArtist);
            artistCookie.setMaxAge(7 * 24 * 60 * 60);
            res.addCookie(artistCookie);
        }

        // 5. Go to result page
        res.sendRedirect("result.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("artists.jsp");
    }
}
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.net.URLDecoder" %>
<!DOCTYPE html>
<html>
<head>
    <title>Moodify - Your Personality!</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        .container {
            text-align: center;
            padding: 50px;
            background: rgba(255,255,255,0.1);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            width: 600px;
        }
        .personality-card {
            padding: 30px;
            border-radius: 15px;
            margin: 20px 0;
        }
        .happy-card {
            background: linear-gradient(135deg, #f7971e, #ffd200);
            color: #1a1a2e;
        }
        .sad-card {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            color: #1a1a2e;
        }
        .energetic-card {
            background: linear-gradient(135deg, #f953c6, #b91d73);
            color: white;
        }
        .chill-card {
            background: linear-gradient(135deg, #43e97b, #38f9d7);
            color: #1a1a2e;
        }
        .personality-emoji { font-size: 5rem; margin-bottom: 15px; }
        .personality-title { font-size: 2rem; font-weight: bold; }
        .personality-desc { font-size: 1rem; margin-top: 10px; }
        .artists-section { margin: 25px 0; }
        .artists-section h3 { color: #a8a8b3; margin-bottom: 15px; }
        .artist-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: center;
        }
        .tag {
            padding: 8px 20px;
            background: rgba(233,69,96,0.3);
            border: 1px solid #e94560;
            border-radius: 20px;
            color: #e94560;
            font-size: 0.9rem;
        }
        .info-box {
            background: rgba(255,255,255,0.05);
            border-radius: 10px;
            padding: 15px;
            margin: 15px 0;
            font-size: 0.85rem;
            color: #a8a8b3;
            text-align: left;
        }
        .info-box h4 { color: white; margin-bottom: 10px; }
        .buttons {
            display: flex;
            gap: 15px;
            margin-top: 25px;
        }
        .btn-restart {
            flex: 1;
            padding: 15px;
            background: #e94560;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            cursor: pointer;
            text-decoration: none;
            display: block;
        }
        .btn-clear {
            flex: 1;
            padding: 15px;
            background: transparent;
            color: #a8a8b3;
            border: 1px solid #a8a8b3;
            border-radius: 10px;
            font-size: 1rem;
            cursor: pointer;
            text-decoration: none;
            display: block;
        }
    </style>
</head>
<body>

<%
    String username = (String) session.getAttribute("username");
    String userMood = (String) session.getAttribute("userMood");
    String[] userArtists = (String[]) session.getAttribute("userArtists");

    if (username == null || userMood == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String personality = "";
    String emoji = "";
    String description = "";
    String cardClass = "";

    if (userMood.equals("Happy")) {
        personality = "The Sunshine Listener";
        emoji = "SUN";
        description = "You spread positive vibes! Music is your daily energy boost!";
        cardClass = "happy-card";
    } else if (userMood.equals("Sad")) {
        personality = "The Deep Soul";
        emoji = "WAVE";
        description = "You feel music deeply. Every lyric touches your heart!";
        cardClass = "sad-card";
    } else if (userMood.equals("Energetic")) {
        personality = "The Hype Machine";
        emoji = "ZAP";
        description = "You live life at full volume! Music fuels your energy!";
        cardClass = "energetic-card";
    } else if (userMood.equals("Chill")) {
        personality = "The Vibe Curator";
        emoji = "LEAF";
        description = "You create perfect atmospheres. Your playlist is always on point!";
        cardClass = "chill-card";
    }

    String cookieUser = null;
    String cookieMood = null;
    String cookieArtist = null;

    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if (c.getName().equals("moodifyUser")) {
                cookieUser = URLDecoder.decode(c.getValue(), "UTF-8");
            }
            if (c.getName().equals("lastMood")) {
                cookieMood = URLDecoder.decode(c.getValue(), "UTF-8");
            }
            if (c.getName().equals("favoriteArtist")) {
                cookieArtist = URLDecoder.decode(c.getValue(), "UTF-8");
            }
        }
    }
%>

<div class="container">

    <h1>Your Music Personality!</h1>

    <div class="personality-card <%= cardClass %>">
        <div class="personality-emoji"><%= emoji %></div>
        <div class="personality-title"><%= personality %></div>
        <div class="personality-desc"><%= description %></div>
    </div>

    <% if (userArtists != null) { %>
    <div class="artists-section">
        <h3>Your Favorite Artists</h3>
        <div class="artist-tags">
            <% for (String artist : userArtists) { %>
                <span class="tag"><%= artist %></span>
            <% } %>
        </div>
    </div>
    <% } %>

    <div class="info-box">
        <h4>Session Data (This Visit)</h4>
        <p>Username: <%= username %></p>
        <p>Mood: <%= userMood %></p>
        <p>Session ID: <%= session.getId().substring(0, 10) %>...</p>
        <p>Created: <%= new Date(session.getCreationTime()) %></p>
    </div>

    <div class="info-box">
        <h4>Cookie Data (Remembered)</h4>
        <p>Saved Name: <%= cookieUser != null ? cookieUser : "Not saved yet" %></p>
        <p>Last Mood: <%= cookieMood != null ? cookieMood : "Not saved yet" %></p>
        <p>Fav Artist: <%= cookieArtist != null ? cookieArtist : "Not saved yet" %></p>
        <p>Cookies last 7 days - close browser and come back!</p>
    </div>

    <div class="buttons">
        <a href="index.jsp" class="btn-restart">Try Again</a>
        <a href="clear" class="btn-clear">Clear and Logout</a>
    </div>

</div>

</body>
</html>
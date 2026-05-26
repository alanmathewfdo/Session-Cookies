<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Moodify 🎵</title>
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
            width: 450px;
        }

        h1 {
            font-size: 3rem;
            margin-bottom: 10px;
            color: #e94560;
        }

        p {
            color: #a8a8b3;
            margin-bottom: 30px;
            font-size: 1.1rem;
        }

        input {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: 10px;
            background: rgba(255,255,255,0.2);
            color: white;
            font-size: 1rem;
            margin-bottom: 20px;
            outline: none;
            text-align: center;
        }

        input::placeholder { color: #a8a8b3; }

        button {
            width: 100%;
            padding: 15px;
            background: #e94560;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover { background: #c73652; transform: scale(1.02); }

        .returning {
            margin-top: 20px;
            font-size: 0.9rem;
            color: #a8a8b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>🎵 Moodify</h1>
    <p>Discover your music personality!</p>

    <%-- Check if returning user via Cookie --%>
   <%
       String returningUser = null;
       Cookie[] cookies = request.getCookies();
       if(cookies != null) {
           for(Cookie c : cookies) {
               if(c.getName().equals("moodifyUser")) {
                   // Decode: replace _ back to space
                   returningUser = c.getValue().replace("_", " ");
               }
           }
       }
   %>

    <% if(returningUser != null) { %>
        <div class="returning">
             Welcome back, <strong><%= returningUser %>!</strong>
        </div>
        <br>
    <% } %>

    <form action="home" method="post">
        <input type="text"
               name="username"
               placeholder="Enter your name..."
               value="<%= returningUser != null ? returningUser : "" %>"
               required />
        <button type="submit">Let's Find Your Vibe 🎶</button>
    </form>
</div>

</body>
</html>
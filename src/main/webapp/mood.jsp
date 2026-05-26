<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Moodify 🎵 - Pick Your Mood</title>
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
            width: 550px;
        }

        h1 { font-size: 2rem; margin-bottom: 10px; }

        .subtitle {
            color: #a8a8b3;
            margin-bottom: 40px;
            font-size: 1.1rem;
        }

        .moods {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .mood-card {
            padding: 30px 20px;
            border-radius: 15px;
            cursor: pointer;
            transition: 0.3s;
            border: 3px solid transparent;
            font-size: 1rem;
        }

        .mood-card:hover {
            transform: scale(1.05);
            border-color: white;
        }

        .mood-card input[type="radio"] {
            display: none;
        }

        .mood-card.selected {
            border-color: #e94560;
            transform: scale(1.05);
        }

        .happy {
            background: linear-gradient(135deg, #f7971e, #ffd200);
            color: #1a1a2e;
        }

        .sad {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            color: #1a1a2e;
        }

        .energetic {
            background: linear-gradient(135deg, #f953c6, #b91d73);
            color: white;
        }

        .chill {
            background: linear-gradient(135deg, #43e97b, #38f9d7);
            color: #1a1a2e;
        }

        .emoji { font-size: 3rem; margin-bottom: 10px; }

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
    </style>
</head>
<body>

<%-- Protect page - redirect if no session --%>
<%
    String username = (String) session.getAttribute("username");
    if(username == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<div class="container">
    <h1>Hey, <%= username %>! </h1>
    <p class="subtitle">How are you feeling right now?</p>

    <form action="mood" method="post">
        <div class="moods">

            <label class="mood-card happy">
                <input type="radio" name="mood" value="Happy" required />
                <div class="emoji">😄</div>
                <strong>Happy</strong>
                <p>Upbeat & joyful</p>
            </label>

            <label class="mood-card sad">
                <input type="radio" name="mood" value="Sad" />
                <div class="emoji">😢</div>
                <strong>Sad</strong>
                <p>Emotional & deep</p>
            </label>

            <label class="mood-card energetic">
                <input type="radio" name="mood" value="Energetic" />
                <div class="emoji">⚡</div>
                <strong>Energetic</strong>
                <p>Pumped & ready</p>
            </label>

            <label class="mood-card chill">
                <input type="radio" name="mood" value="Chill" />
                <div class="emoji">😎</div>
                <strong>Chill</strong>
                <p>Relaxed & calm</p>
            </label>

        </div>

        <button type="submit">Next → Pick Artists 🎤</button>
    </form>
</div>

<script>
    // Highlight selected mood card
    document.querySelectorAll('.mood-card').forEach(card => {
        card.addEventListener('click', () => {
            document.querySelectorAll('.mood-card')
                    .forEach(c => c.classList.remove('selected'));
            card.classList.add('selected');
        });
    });
</script>

</body>
</html>
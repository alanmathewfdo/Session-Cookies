<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Moodify 🎵 - Pick Artists</title>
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
        h1 { font-size: 2rem; margin-bottom: 10px; }
        .subtitle { color: #a8a8b3; margin-bottom: 40px; }
        .artists {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 15px;
            margin-bottom: 30px;
        }
        .artist-card {
            padding: 20px 10px;
            border-radius: 15px;
            cursor: pointer;
            transition: 0.3s;
            border: 3px solid transparent;
            background: rgba(255,255,255,0.1);
        }
        .artist-card:hover {
            transform: scale(1.05);
            border-color: #e94560;
        }
        .artist-card.selected {
            border-color: #e94560;
            background: rgba(233,69,96,0.3);
        }
        .artist-card input[type="checkbox"] {
            display: none;
        }
        .emoji { font-size: 2.5rem; margin-bottom: 8px; }
        .mood-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            background: rgba(233,69,96,0.3);
            color: #e94560;
            margin-bottom: 20px;
            font-size: 0.9rem;
        }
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
        .selected-count {
            color: #a8a8b3;
            margin-bottom: 15px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

<%
    String username = (String) session.getAttribute("username");
    String userMood = (String) session.getAttribute("userMood");
    if(username == null || userMood == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<div class="container">
    <h1>Pick Your Artists 🎤</h1>
    <div class="mood-badge">Mood: <%= userMood %></div>
    <p class="subtitle">Select up to 3 artists you love!</p>
    <p class="selected-count">Selected: <span id="count">0</span>/3</p>

    <form action="artists" method="post">
        <div class="artists">

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Taylor Swift"/>
                <div class="emoji">🎸</div>
                <strong>Taylor Swift</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Drake"/>
                <div class="emoji">🎤</div>
                <strong>Drake</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="BTS"/>
                <div class="emoji">⭐</div>
                <strong>BTS</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Ed Sheeran"/>
                <div class="emoji">🎵</div>
                <strong>Ed Sheeran</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Billie Eilish"/>
                <div class="emoji">🖤</div>
                <strong>Billie Eilish</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="The Weeknd"/>
                <div class="emoji">🌙</div>
                <strong>The Weeknd</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Ariana Grande"/>
                <div class="emoji">💫</div>
                <strong>Ariana Grande</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Eminem"/>
                <div class="emoji">🔥</div>
                <strong>Eminem</strong>
            </label>

            <label class="artist-card">
                <input type="checkbox" name="artists" value="Cold Play"/>
                <div class="emoji">🌈</div>
                <strong>Coldplay</strong>
            </label>

        </div>

        <button type="submit">See My Personality! 🎭</button>
    </form>
</div>

<script>
    const checkboxes = document.querySelectorAll('input[type="checkbox"]');
    const count = document.getElementById('count');

    checkboxes.forEach(cb => {
        cb.addEventListener('change', () => {
            const checked = document.querySelectorAll(
                'input[type="checkbox"]:checked').length;

            // Max 3 selection
            if(checked > 3) {
                cb.checked = false;
                return;
            }

            count.textContent = checked;

            // Toggle selected style
            cb.closest('.artist-card').classList
              .toggle('selected', cb.checked);
        });
    });
</script>

</body>
</html>
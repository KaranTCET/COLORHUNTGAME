<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.colorhunt.model.User, com.colorhunt.model.Score, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Score> topScores = (List<Score>) request.getAttribute("topScores");
    List<Score> myScores = (List<Score>) request.getAttribute("myScores");
    int bestScore = (Integer) request.getAttribute("bestScore");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Color Hunt - Leaderboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: white;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            background: rgba(255,255,255,0.05);
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .navbar .logo {
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(90deg, #ff6b6b, #ffe66d, #4ecdc4);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .btn {
            padding: 8px 18px;
            border-radius: 8px;
            font-size: 0.85rem;
            text-decoration: none;
            cursor: pointer;
            border: none;
            transition: all 0.3s;
            display: inline-block;
        }

        .btn-nav { background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.2); color: white; }
        .btn-nav:hover { background: rgba(255,255,255,0.18); }
        .btn-green { background: linear-gradient(135deg, #4ecdc4, #44a08d); color: white; }
        .btn-green:hover { transform: translateY(-1px); box-shadow: 0 5px 15px rgba(78,205,196,0.3); }

        .content {
            max-width: 900px;
            margin: 0 auto;
            padding: 30px 20px;
        }

        .page-title {
            text-align: center;
            margin-bottom: 30px;
        }

        .page-title h1 {
            font-size: 2.2rem;
            background: linear-gradient(90deg, #ffe66d, #ff6b6b);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-title p {
            color: rgba(255,255,255,0.5);
            margin-top: 5px;
        }

        /* My Best Score banner */
        .my-best {
            background: linear-gradient(135deg, rgba(108,92,231,0.3), rgba(162,155,254,0.2));
            border: 1px solid rgba(162,155,254,0.4);
            border-radius: 15px;
            padding: 20px 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 25px;
        }

        .my-best .info { font-size: 0.9rem; color: rgba(255,255,255,0.6); }
        .my-best .info strong { color: white; font-size: 1rem; }
        .my-best .score-big {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(90deg, #a29bfe, #6c5ce7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* Tabs */
        .tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .tab {
            padding: 10px 22px;
            border-radius: 10px;
            cursor: pointer;
            border: 1px solid rgba(255,255,255,0.15);
            background: rgba(255,255,255,0.05);
            color: rgba(255,255,255,0.6);
            font-size: 0.9rem;
            transition: all 0.3s;
        }

        .tab.active {
            background: rgba(78,205,196,0.2);
            border-color: rgba(78,205,196,0.5);
            color: #4ecdc4;
        }

        .tab-content { display: none; }
        .tab-content.active { display: block; }

        /* Table */
        .score-table {
            width: 100%;
            border-collapse: collapse;
        }

        .score-table thead tr {
            background: rgba(255,255,255,0.05);
        }

        .score-table th {
            padding: 12px 16px;
            text-align: left;
            font-size: 0.78rem;
            color: rgba(255,255,255,0.4);
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .score-table td {
            padding: 13px 16px;
            border-bottom: 1px solid rgba(255,255,255,0.06);
            font-size: 0.9rem;
            color: rgba(255,255,255,0.8);
        }

        .score-table tbody tr:hover {
            background: rgba(255,255,255,0.04);
        }

        .rank {
            font-weight: 700;
            font-size: 1rem;
        }

        .rank-1 { color: #ffd700; }
        .rank-2 { color: #c0c0c0; }
        .rank-3 { color: #cd7f32; }

        .score-val {
            font-weight: 700;
            color: #4ecdc4;
        }

        .my-row td { background: rgba(162,155,254,0.1); }

        .empty-msg {
            text-align: center;
            padding: 40px;
            color: rgba(255,255,255,0.3);
            font-size: 0.9rem;
        }

        .nav-btns {
            display: flex;
            gap: 10px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="logo">🎨 COLOR HUNT</div>
        <div class="nav-btns">
            <a href="<%= request.getContextPath() %>/game.jsp" class="btn btn-green">🎮 Play</a>
            <a href="<%= request.getContextPath() %>/logout" class="btn btn-nav">Logout</a>
        </div>
    </nav>

    <div class="content">
        <div class="page-title">
            <h1>🏆 Leaderboard</h1>
            <p>Top players in Color Hunt</p>
        </div>

        <div class="my-best">
            <div class="info">
                <strong>👤 <%= user.getUsername() %></strong><br>
                Your personal best
            </div>
            <div class="score-big"><%= bestScore %> pts</div>
        </div>

        <div class="tabs">
            <div class="tab active" onclick="showTab('global')">🌍 Global Top 10</div>
            <div class="tab" onclick="showTab('my')">📋 My History</div>
        </div>

        <!-- Global Leaderboard -->
        <div class="tab-content active" id="tab-global">
            <% if (topScores == null || topScores.isEmpty()) { %>
                <div class="empty-msg">No scores yet! Be the first to play! 🎮</div>
            <% } else { %>
            <table class="score-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Player</th>
                        <th>Score</th>
                        <th>Difficulty</th>
                        <th>Level</th>
                        <th>Time</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% int rank = 1;
                       for (Score s : topScores) { %>
                    <tr class="<%= s.getUserId() == user.getId() ? "my-row" : "" %>">
                        <td class="rank rank-<%= rank %>">
                            <%= rank == 1 ? "🥇" : rank == 2 ? "🥈" : rank == 3 ? "🥉" : "#" + rank %>
                        </td>
                        <td>
                            <%= s.getUsername() %>
                            <%= s.getUserId() == user.getId() ? " <span style='color:#a29bfe;font-size:0.75rem;'>(You)</span>" : "" %>
                        </td>
                        <td class="score-val"><%= s.getScore() %></td>
                        <td><%
                            String diff = s.getDifficulty() != null ? s.getDifficulty() : "Easy";
                            String col  = diff.equals("Hard") ? "#ff6b6b" : diff.equals("Medium") ? "#ffe66d" : "#4ecdc4";
                        %><span style="color:<%= col %>;font-weight:600;font-size:0.82rem;"><%= diff %></span></td>
                        <td>Level <%= s.getLevel() %></td>
                        <td><%= s.getTimeTaken() %>s</td>
                        <td style="color:rgba(255,255,255,0.4); font-size:0.8rem;">
                            <%= s.getPlayedAt() != null ? s.getPlayedAt().toString().substring(0, 16) : "—" %>
                        </td>
                    </tr>
                    <% rank++; } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <!-- My History -->
        <div class="tab-content" id="tab-my">
            <% if (myScores == null || myScores.isEmpty()) { %>
                <div class="empty-msg">You haven't played yet! <a href="<%= request.getContextPath() %>/game.jsp" style="color:#4ecdc4;">Play now →</a></div>
            <% } else { %>
            <table class="score-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Score</th>
                        <th>Difficulty</th>
                        <th>Level</th>
                        <th>Time</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i = 1;
                       for (Score s : myScores) { %>
                    <tr>
                        <td style="color:rgba(255,255,255,0.4)"><%= i++ %></td>
                        <td class="score-val"><%= s.getScore() %></td>
                        <td><%
                            String d2 = s.getDifficulty() != null ? s.getDifficulty() : "Easy";
                            String c2 = d2.equals("Hard") ? "#ff6b6b" : d2.equals("Medium") ? "#ffe66d" : "#4ecdc4";
                        %><span style="color:<%= c2 %>;font-weight:600;font-size:0.82rem;"><%= d2 %></span></td>
                        <td>Level <%= s.getLevel() %></td>
                        <td><%= s.getTimeTaken() %>s</td>
                        <td style="color:rgba(255,255,255,0.4); font-size:0.8rem;">
                            <%= s.getPlayedAt() != null ? s.getPlayedAt().toString().substring(0, 16) : "—" %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } %>
        </div>
    </div>

    <script>
        function showTab(name) {
            document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
            document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));
            document.getElementById('tab-' + name).classList.add('active');
            event.target.classList.add('active');
        }
    </script>
</body>
</html>

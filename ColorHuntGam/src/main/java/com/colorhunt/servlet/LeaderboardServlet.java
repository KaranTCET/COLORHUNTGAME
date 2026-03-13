package com.colorhunt.servlet;

import com.colorhunt.dao.ScoreDAO;
import com.colorhunt.model.Score;
import com.colorhunt.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class LeaderboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        ScoreDAO dao = new ScoreDAO();
        List<Score> topScores = dao.getTopScores(10);

        User user = (User) session.getAttribute("user");
        List<Score> myScores = dao.getUserScores(user.getId());
        int bestScore = dao.getUserBestScore(user.getId());

        req.setAttribute("topScores", topScores);
        req.setAttribute("myScores", myScores);
        req.setAttribute("bestScore", bestScore);
        req.getRequestDispatcher("/leaderboard.jsp").forward(req, resp);
    }
}

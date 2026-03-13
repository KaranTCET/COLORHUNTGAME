package com.colorhunt.servlet;

import com.colorhunt.dao.ScoreDAO;
import com.colorhunt.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

public class ScoreServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Prevent caching
        resp.setContentType("application/json;charset=UTF-8");
        resp.setHeader("Cache-Control", "no-cache");
        resp.setHeader("Pragma", "no-cache");

        PrintWriter out = resp.getWriter();

        // Check session
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print("{\"status\":\"error\",\"message\":\"Not logged in\"}");
            return;
        }

        try {
            User user = (User) session.getAttribute("user");

            String scoreParam = req.getParameter("score");
            String levelParam = req.getParameter("level");
            String timeParam  = req.getParameter("timeTaken");
            String difficulty = req.getParameter("difficulty");

            if (scoreParam == null || levelParam == null || timeParam == null) {
                out.print("{\"status\":\"error\",\"message\":\"Missing parameters\"}");
                return;
            }

            int score     = Integer.parseInt(scoreParam.trim());
            int level     = Integer.parseInt(levelParam.trim());
            int timeTaken = Integer.parseInt(timeParam.trim());
            if (difficulty == null || difficulty.trim().isEmpty()) difficulty = "Easy";

            ScoreDAO dao = new ScoreDAO();
            boolean saved = dao.saveScore(user.getId(), score, level, timeTaken, difficulty);
            int bestScore = dao.getUserBestScore(user.getId());

            if (saved) {
                out.print("{\"status\":\"success\",\"bestScore\":" + bestScore + "}");
            } else {
                out.print("{\"status\":\"error\",\"message\":\"DB insert returned false\"}");
            }

        } catch (NumberFormatException e) {
            out.print("{\"status\":\"error\",\"message\":\"Invalid number: " + e.getMessage() + "\"}");
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Server error: " + e.getMessage().replace("\"","'") + "\"}");
        }
    }
}

package com.colorhunt.dao;

import com.colorhunt.model.Score;
import com.colorhunt.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ScoreDAO {

    public boolean saveScore(int userId, int score, int level, int timeTaken, String difficulty) {
        String sql = "INSERT INTO scores (user_id, score, level, time_taken, difficulty) VALUES (?, ?, ?, ?, ?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, score);
            ps.setInt(3, level);
            ps.setInt(4, timeTaken);
            ps.setString(5, difficulty != null ? difficulty : "Easy");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("[ScoreDAO] saveScore error: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }

    public List<Score> getTopScores(int limit) {
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT s.id, s.user_id, u.username, s.score, s.level, s.time_taken, s.difficulty, s.played_at " +
                     "FROM scores s JOIN users u ON s.user_id = u.id " +
                     "ORDER BY s.score DESC, s.time_taken ASC LIMIT ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Score s = new Score();
                s.setId(rs.getInt("id"));
                s.setUserId(rs.getInt("user_id"));
                s.setUsername(rs.getString("username"));
                s.setScore(rs.getInt("score"));
                s.setLevel(rs.getInt("level"));
                s.setTimeTaken(rs.getInt("time_taken"));
                s.setDifficulty(rs.getString("difficulty"));
                s.setPlayedAt(rs.getTimestamp("played_at"));
                scores.add(s);
            }
        } catch (SQLException e) {
            System.err.println("[ScoreDAO] getTopScores error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return scores;
    }

    public List<Score> getUserScores(int userId) {
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT s.*, u.username FROM scores s JOIN users u ON s.user_id = u.id " +
                     "WHERE s.user_id = ? ORDER BY s.played_at DESC LIMIT 10";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Score s = new Score();
                s.setId(rs.getInt("id"));
                s.setUserId(rs.getInt("user_id"));
                s.setUsername(rs.getString("username"));
                s.setScore(rs.getInt("score"));
                s.setLevel(rs.getInt("level"));
                s.setTimeTaken(rs.getInt("time_taken"));
                s.setDifficulty(rs.getString("difficulty"));
                s.setPlayedAt(rs.getTimestamp("played_at"));
                scores.add(s);
            }
        } catch (SQLException e) {
            System.err.println("[ScoreDAO] getUserScores error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return scores;
    }

    public int getUserBestScore(int userId) {
        String sql = "SELECT COALESCE(MAX(score), 0) FROM scores WHERE user_id = ?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            System.err.println("[ScoreDAO] getUserBestScore error: " + e.getMessage());
        } finally {
            DBConnection.closeConnection(conn);
        }
        return 0;
    }
}

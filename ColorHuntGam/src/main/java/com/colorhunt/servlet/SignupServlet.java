package com.colorhunt.servlet;

import com.colorhunt.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class SignupServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/signup.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username").trim();
        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();
        String confirmPassword = req.getParameter("confirmPassword").trim();

        // Validation
        if (username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        if (username.length() < 3 || username.length() > 20) {
            req.setAttribute("error", "Username must be 3-20 characters.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        UserDAO dao = new UserDAO();

        if (dao.usernameExists(username)) {
            req.setAttribute("error", "Username already taken. Choose another.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        if (dao.emailExists(email)) {
            req.setAttribute("error", "Email already registered.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
            return;
        }

        boolean success = dao.registerUser(username, email, password);
        if (success) {
            req.setAttribute("success", "Account created! Please login.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("/signup.jsp").forward(req, resp);
        }
    }
}

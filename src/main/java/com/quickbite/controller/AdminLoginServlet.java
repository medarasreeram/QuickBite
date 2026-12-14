
package com.quickbite.controller;

import java.io.IOException;

import com.quickbite.model.User;
import com.quickbite.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserService userService;

    @Override
    public void init() {
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null
                && session.getAttribute("loggedInAdmin") != null) {
            response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
            return;
        }

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/login.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("===== ADMIN LOGIN DEBUG =====");
        System.out.println("Email received: " + email);
        System.out.println("Password received: "
                + (password == null ? "NULL" : "YES"));
        System.out.println("Password length: "
                + (password == null ? 0 : password.length()));

        User admin = userService.loginAdmin(email, password);

        System.out.println("Admin login result: "
                + (admin == null ? "FAILED" : "SUCCESS"));
        System.out.println("=============================");

        if (admin == null) {
            request.setAttribute("errorMessage",
                    "Invalid admin email or password.");
            request.setAttribute("enteredEmail", email);

            request.getRequestDispatcher(
                    "/WEB-INF/views/admin/login.jsp")
                    .forward(request, response);
            return;
        }

        HttpSession session = request.getSession(true);
        request.changeSessionId();

        admin.setPasswordHash(null);
        session.setAttribute("loggedInAdmin", admin);

        response.sendRedirect(
                request.getContextPath() + "/admin/dashboard");
    }
}

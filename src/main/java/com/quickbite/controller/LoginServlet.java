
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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserService userService;

    @Override
    public void init() {
        userService = new UserService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {

            if (session.getAttribute("loggedInAdmin") != null) {
                response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard");
                return;
            }

            if (session.getAttribute("loggedInUser") != null) {
                response.sendRedirect(
                        request.getContextPath() + "/restaurants");
                return;
            }
        }

        request.getRequestDispatcher(
                "/WEB-INF/views/auth/login.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // First, check customer credentials.
        User user = userService.loginUser(email, password);

        // If not a customer, check admin credentials.
        if (user == null) {

            User admin = userService.loginAdmin(email, password);

            if (admin != null) {

                HttpSession session = request.getSession(true);
                request.changeSessionId();

                session.removeAttribute("loggedInUser");

                admin.setPasswordHash(null);

                session.setAttribute("loggedInAdmin", admin);

                response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard");

                return;
            }

            // Neither customer nor admin credentials are valid.
            request.setAttribute(
                    "errorMessage",
                    "Invalid email or password.");

            request.setAttribute("enteredEmail", email);

            request.getRequestDispatcher(
                    "/WEB-INF/views/auth/login.jsp")
                    .forward(request, response);

            return;
        }

        // Customer login.
        HttpSession session = request.getSession(true);
        request.changeSessionId();

        session.removeAttribute("loggedInAdmin");

        user.setPasswordHash(null);

        session.setAttribute("loggedInUser", user);

        response.sendRedirect(
                request.getContextPath() + "/restaurants");
    }
}

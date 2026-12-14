
package com.quickbite.controller;

import java.io.IOException;

import com.quickbite.model.User;
import com.quickbite.service.UserService;
import com.quickbite.service.UserServiceInterface;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserServiceInterface userService;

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

        if (session != null
                && session.getAttribute("loggedInUser") != null) {

            response.sendRedirect(
                    request.getContextPath() + "/restaurants");
            return;
        }

        request.getRequestDispatcher(
                "/WEB-INF/views/auth/register.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        String result = userService.registerUser(
                fullName, email, phone, password, confirmPassword);

        if (UserService.SUCCESS.equals(result)) {

            User user = userService.loginUser(email, password);

            if (user != null) {

                HttpSession session = request.getSession(true);
                request.changeSessionId();

                user.setPasswordHash(null);
                session.setAttribute("loggedInUser", user);

                response.sendRedirect(
                        request.getContextPath() + "/restaurants");
                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("errorMessage", result);
        request.setAttribute("enteredName", fullName);
        request.setAttribute("enteredEmail", email);
        request.setAttribute("enteredPhone", phone);

        request.getRequestDispatcher(
                "/WEB-INF/views/auth/register.jsp")
                .forward(request, response);
    }
}

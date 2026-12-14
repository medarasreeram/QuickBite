
package com.quickbite.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import com.quickbite.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/db-test")
public class DBTestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (Connection con = DBConnection.getConnection()) {

            if (con != null && !con.isClosed()) {
                response.getWriter().println(
                    "<h2 style='color:green'>MySQL Connected Successfully!</h2>"
                );
            } else {
                response.getWriter().println(
                    "<h2 style='color:red'>Database Connection Failed!</h2>"
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println(
                "<h2 style='color:red'>Database Connection Failed!</h2>"
            );
        }
    }
}

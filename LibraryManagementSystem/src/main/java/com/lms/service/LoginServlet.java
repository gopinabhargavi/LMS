package com.lms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.lms.dao.BookDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if(email.equals("admin@gmail.com")
                && password.equals("admin123")) {

            HttpSession session = request.getSession();

            session.setAttribute("email", email);
            session.setAttribute("role", "admin");

            response.sendRedirect("admin.jsp");
        }
        else {

            BookDAO dao = new BookDAO();

            boolean status =
                    dao.checkLogin(email, password);

            if(status) {

                HttpSession session =
                        request.getSession();

                session.setAttribute("email", email);
                session.setAttribute("role", "librarian");

                response.sendRedirect("librarian.jsp");

            } else {

                request.setAttribute(
                        "status",
                        "Invalid Email or Password");

                RequestDispatcher rd =
                        request.getRequestDispatcher("login.jsp");

                rd.forward(request, response);
            }
        }
    }
}
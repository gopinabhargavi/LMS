package com.lms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.BookDAO;
import com.lms.model.Librarian;

@WebServlet("/registerLibrarian")
public class RegisterLibrarian extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");

        Librarian librarian = new Librarian();

        librarian.setName(name);
        librarian.setEmail(email);
        librarian.setPassword(password);
        librarian.setMobile(mobile);

        BookDAO dao = new BookDAO();

        boolean status = dao.saveLibrarian(librarian);

        if(status) {

            dao.commit();

            request.setAttribute("status",
                    "Librarian Registered Successfully");

        } else {

            dao.rollback();

            request.setAttribute("status",
                    "Registration Failed");
        }

        RequestDispatcher rd =
                request.getRequestDispatcher("librarianregister.jsp");

        rd.forward(request, response);
    }
}
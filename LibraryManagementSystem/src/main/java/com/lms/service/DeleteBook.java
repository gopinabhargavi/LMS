package com.lms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.BookDAO;

@WebServlet("/deleteBook")
public class DeleteBook extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        BookDAO dao = new BookDAO();

        boolean status = dao.deleteBook(id);

        if(status) {

            dao.commit();

            request.setAttribute("status",
                    "Book Deleted Successfully");

        } else {

            dao.rollback();

            request.setAttribute("status",
                    "Failed To Delete Book");
        }

        RequestDispatcher rd =
                request.getRequestDispatcher("findAllBooks");

        rd.forward(request, response);
    }
}
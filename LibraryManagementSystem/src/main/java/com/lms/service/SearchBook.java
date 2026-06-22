package com.lms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.BookDAO;
import com.lms.model.Book;

@WebServlet("/findBookByISBN")
public class SearchBook extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String isbn = request.getParameter("isbn");

        BookDAO dao = new BookDAO();

        Book book = dao.searchBook(isbn);

        if(book.getId() != 0) {

            request.setAttribute("book", book);

            RequestDispatcher rd =
                    request.getRequestDispatcher("viewbook.jsp");

            rd.forward(request, response);

        } else {

            request.setAttribute("status",
                    "Book Not Found");

            RequestDispatcher rd =
                    request.getRequestDispatcher("searchbook.jsp");

            rd.forward(request, response);
        }
    }
}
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

@WebServlet("/edit")
public class EditBook extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String bookName = request.getParameter("bookName");
        String author = request.getParameter("author");
        String isbn = request.getParameter("isbn");
        String category = request.getParameter("category");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String publisher = request.getParameter("publisher");
        String shelfNo = request.getParameter("shelfNo");

        Book book = new Book();

        book.setId(id);
        book.setBookName(bookName);
        book.setAuthor(author);
        book.setIsbn(isbn);
        book.setCategory(category);
        book.setQuantity(quantity);
        book.setPublisher(publisher);
        book.setShelfNo(shelfNo);

        BookDAO dao = new BookDAO();

        boolean status = dao.editBook(book);

        if(status) {

            dao.commit();

            request.setAttribute("status",
                    "Book Updated Successfully");

        } else {

            dao.rollback();

            request.setAttribute("status",
                    "Failed To Update Book");
        }

        RequestDispatcher rd =
                request.getRequestDispatcher("findAllBooks");

        rd.forward(request, response);
    }
}
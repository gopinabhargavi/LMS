package com.lms.service;

import java.io.IOException;
import java.util.List;

import com.lms.dao.BookDAO;
import com.lms.model.Librarian;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewLibrarians")
public class ViewLibrarians extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        BookDAO dao = new BookDAO();

        List<Librarian> list = dao.getAllLibrarians();

        request.setAttribute("librarianList", list);

        RequestDispatcher rd =
                request.getRequestDispatcher("viewlibrarians.jsp");

        rd.forward(request, response);
    }
}
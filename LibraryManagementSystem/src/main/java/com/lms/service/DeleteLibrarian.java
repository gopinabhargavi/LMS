package com.lms.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.lms.dao.BookDAO;

@WebServlet("/deleteLibrarian")
public class DeleteLibrarian extends HttpServlet {

	protected void doGet(HttpServletRequest request,
	        HttpServletResponse response)
	        throws ServletException, IOException {

	    System.out.println("Servlet Started");

	    int id = Integer.parseInt(request.getParameter("id"));
	    System.out.println("ID = " + id);

	    BookDAO dao = new BookDAO();

	    boolean result = dao.deleteLibrarian(id);
	    System.out.println("Delete Result = " + result);

	    if(result) {
	        response.sendRedirect("viewLibrarians");
	    } else {
	        response.getWriter().println("Delete Failed");
	    }
	}
}
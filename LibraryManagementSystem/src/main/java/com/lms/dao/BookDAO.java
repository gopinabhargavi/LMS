package com.lms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.lms.model.Book;
import com.lms.model.Librarian;

public class BookDAO {

    private Connection connection;

    // SAVE BOOK
    public boolean saveBook(Book book) {

        connection = ConnectionManager.getConnection();

        String query =
                "insert into book(book_name,author,isbn,category,quantity,publisher,shelf_no) values(?,?,?,?,?,?,?)";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setString(1, book.getBookName());
            ps.setString(2, book.getAuthor());
            ps.setString(3, book.getIsbn());
            ps.setString(4, book.getCategory());
            ps.setInt(5, book.getQuantity());
            ps.setString(6, book.getPublisher());
            ps.setString(7, book.getShelfNo());

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // VIEW ALL BOOKS
    public List<Book> getAllData() {

        connection = ConnectionManager.getConnection();

        List<Book> bookList = new ArrayList<>();

        String query = "select * from book";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Book book = new Book();

                book.setId(rs.getInt("id"));
                book.setBookName(rs.getString("book_name"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                book.setCategory(rs.getString("category"));
                book.setQuantity(rs.getInt("quantity"));
                book.setPublisher(rs.getString("publisher"));
                book.setShelfNo(rs.getString("shelf_no"));

                bookList.add(book);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bookList;
    }

    // SEARCH BOOK
    public Book searchBook(String isbn) {

        connection = ConnectionManager.getConnection();

        Book book = null;

        String query = "select * from book where isbn=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setString(1, isbn);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                book = new Book();

                book.setId(rs.getInt("id"));
                book.setBookName(rs.getString("book_name"));
                book.setAuthor(rs.getString("author"));
                book.setIsbn(rs.getString("isbn"));
                book.setCategory(rs.getString("category"));
                book.setQuantity(rs.getInt("quantity"));
                book.setPublisher(rs.getString("publisher"));
                book.setShelfNo(rs.getString("shelf_no"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return book;
    }

    // UPDATE BOOK
    public boolean editBook(Book book) {

        connection = ConnectionManager.getConnection();

        String query =
                "update book set book_name=?,author=?,isbn=?,category=?,quantity=?,publisher=?,shelf_no=? where id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setString(1, book.getBookName());
            ps.setString(2, book.getAuthor());
            ps.setString(3, book.getIsbn());
            ps.setString(4, book.getCategory());
            ps.setInt(5, book.getQuantity());
            ps.setString(6, book.getPublisher());
            ps.setString(7, book.getShelfNo());
            ps.setInt(8, book.getId());

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // DELETE BOOK
    public boolean deleteBook(int id) {

        connection = ConnectionManager.getConnection();

        String query = "delete from book where id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setInt(1, id);

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // LIBRARIAN LOGIN
    public boolean checkLogin(String email, String password) {

        connection = ConnectionManager.getConnection();

        String query =
                "select count(*) from librarian where email=? and password=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) == 1;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // SAVE LIBRARIAN
    public boolean saveLibrarian(Librarian librarian) {

        connection = ConnectionManager.getConnection();

        String query =
                "insert into librarian(name,email,password,mobile) values(?,?,?,?)";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setString(1, librarian.getName());
            ps.setString(2, librarian.getEmail());
            ps.setString(3, librarian.getPassword());
            ps.setString(4, librarian.getMobile());

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // VIEW ALL LIBRARIANS
    public List<Librarian> getAllLibrarians() {

        connection = ConnectionManager.getConnection();

        List<Librarian> list = new ArrayList<>();

        String query = "select * from librarian";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Librarian librarian = new Librarian();

                librarian.setId(rs.getInt("id"));
                librarian.setName(rs.getString("name"));
                librarian.setEmail(rs.getString("email"));
                librarian.setPassword(rs.getString("password"));
                librarian.setMobile(rs.getString("mobile"));

                list.add(librarian);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // DELETE LIBRARIAN
    public boolean deleteLibrarian(int id) {

        connection = ConnectionManager.getConnection();

        String query = "delete from librarian where id=?";

        try {

            PreparedStatement ps =
                    connection.prepareStatement(query);

            ps.setInt(1, id);

            int count = ps.executeUpdate();

            return count > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
 // COMMIT
    public void commit() {

        try {

            if(connection != null) {
                connection.commit();
                connection.close();
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // ROLLBACK
    public void rollback() {

        try {

            if(connection != null) {
                connection.rollback();
                connection.close();
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
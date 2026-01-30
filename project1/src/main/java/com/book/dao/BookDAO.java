package com.book.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.book.model.Book;
import com.book.util.DBUtil;

public class BookDAO {

    // Add a new book
    public int add(Book book) {
        int status = 0;
        try (Connection con = DBUtil.getConnection()) {
            String sql = "INSERT INTO books(title, borrower, returndate) VALUES(?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, book.getTitle());
            ps.setString(2, book.getBorrower());
            ps.setDate(3, book.getReturndate());
            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // List all books
    public List<Book> list() {
        List<Book> books = new ArrayList<>();
        try (Connection con = DBUtil.getConnection()) {
            String sql = "SELECT * FROM books";
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
                Book book = new Book();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setBorrower(rs.getString("borrower"));
                book.setReturndate(rs.getDate("returndate"));
                books.add(book);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return books;
    }

    // Update an existing book
    public int update(Book book) {
        int status = 0;
        try (Connection con = DBUtil.getConnection()) {
            String sql = "UPDATE books SET title=?, borrower=?, returndate=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, book.getTitle());
            ps.setString(2, book.getBorrower());
            ps.setDate(3, book.getReturndate());
            ps.setInt(4, book.getId());
            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // Delete a book by ID
    public int delete(int id) {
        int status = 0;
        try (Connection con = DBUtil.getConnection()) {
            String sql = "DELETE FROM books WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}

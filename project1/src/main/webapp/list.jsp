<%@ page import="com.book.dao.BookDAO,com.book.model.Book,java.util.List" %>
<html>
<head>
    <title>Book List</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Book List</h2>
    <table border="1">
        <tr>
            <th>ID</th><th>Title</th><th>Borrower</th><th>Return Date</th><th>Actions</th>
        </tr>
        <%
    BookDAO dao = new BookDAO();
    List<Book> books = dao.list(); // Using list() method
            for(Book b : books){
        %>
        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getTitle() %></td>
            <td><%= b.getBorrower() %></td>
            <td><%= b.getReturndate() %></td>
            <td>
                <a href="update.jsp?id=<%=b.getId()%>">Update</a> |
                <a href="delete.jsp?id=<%=b.getId()%>">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>
    <a href="add.jsp">Add New Book</a> | <a href="index.jsp">Home</a>
</body>
</html>

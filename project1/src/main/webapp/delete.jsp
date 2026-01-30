<%@ page import="com.book.dao.BookDAO" %>
<%@ page import="java.io.IOException" %>
<html>
<head>
    <title>Delete Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<%
    String idParam = request.getParameter("id");

    if(idParam != null) {
        try {
            int id = Integer.parseInt(idParam);
            BookDAO dao = new BookDAO();
            dao.delete(id);  // Call delete() method
%>
            <p>Book with ID <%= id %> has been deleted successfully.</p>
<%
        } catch (NumberFormatException e) {
%>
            <p>Invalid book ID!</p>
<%
        }
    } else {
%>
        <p>No book ID provided.</p>
<%
    }
%>
<p><a href="list.jsp">Back to Book List</a></p>
</body>
</html>

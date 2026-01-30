<%@ page import="com.book.dao.BookDAO,com.book.model.Book" %>
<%@ page import="java.sql.Date" %>
<html>
<head>
    <title>Update Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Update Book</h2>
    <%
    BookDAO dao = new BookDAO();
    int id = Integer.parseInt(request.getParameter("id"));

    // Find the book to update
    Book book = null;
    for(Book b : dao.list()) {
        if(b.getId() == id) {
            book = b;
            break;
        }
    }
%>
    <form method="post">
        Title: <input type="text" name="title" value="<%=book.getTitle()%>" required/><br/>
        Borrower: <input type="text" name="borrower" value="<%=book.getBorrower()%>" required/><br/>
        Return Date: <input type="date" name="returndate" value="<%=book.getReturndate()%>" required/><br/>
        <input type="submit" value="Update Book"/>
    </form>
    <%
    if(request.getMethod().equalsIgnoreCase("POST")){
        String title = request.getParameter("title");
        String borrower = request.getParameter("borrower");
        Date returndate = Date.valueOf(request.getParameter("returndate"));

        book.setTitle(title);
        book.setBorrower(borrower);
        book.setReturndate(returndate);

        dao.update(book);  // Using update() method
        response.sendRedirect("list.jsp");
    }
    %>
    <a href="list.jsp">Back to List</a> | <a href="index.jsp">Home</a>
</body>
</html>

<%@ page import="com.book.dao.BookDAO,com.book.model.Book" %>
<%@ page import="java.sql.Date" %>
<html>
<head>
    <title>Add Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Add Book</h2>
    <form method="post">
        Title: <input type="text" name="title" required/><br/>
        Borrower: <input type="text" name="borrower" required/><br/>
        Return Date: <input type="date" name="returndate" required/><br/>
        <input type="submit" value="Add Book"/>
    </form>
    <%
    if(request.getMethod().equalsIgnoreCase("POST")){
        String title = request.getParameter("title");
        String borrower = request.getParameter("borrower");
        Date returndate = Date.valueOf(request.getParameter("returndate"));

        Book book = new Book();
        book.setTitle(title);
        book.setBorrower(borrower);
        book.setReturndate(returndate);

        BookDAO dao = new BookDAO();
        int status = dao.add(book);  // Using add() method
        if(status > 0){
            response.sendRedirect("list.jsp");
        } else {
            out.println("<p>Error adding book!</p>");
        }
    }
%>
    <a href="index.jsp">Home</a>
    <a href="list.jsp">Book List</a>
</body>
</html>

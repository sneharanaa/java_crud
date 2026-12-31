<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit psgr</title>
    </head>
    <body>
        <h1>Update data</h1>
        <%
            String name = request.getParameter("bname");
            String author = request.getParameter("author");
            Double price = Double.parseDouble(request.getParameter("price"));
        %>
    </body>
</html>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="connection.DBconn"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP crud</title>
    </head>
    <body>
        <h1>JSP crud App</h1>
        <br><br>
        <a href="add.jsp">Add Book</a>
        <table border="1" cellpadding="10">
            <tr>
                <th>Book Name</th>
                <th>Author</th>
                <th>Price</th>
            </tr>
            
            <%
                Connection con = DBconn.getConnection();
                
                String sql = "SELECT * FROM `book`";
                PreparedStatement ps = con.prepareCall(sql);
                ResultSet rs = ps.executeQuery();
                
                while(rs.next()) {
            %>
            <tr>
                <td>
                    <%= rs.getString("bname") %>
                </td>
                <td>
                    <%= rs.getString("author") %>
                </td>
                <td>
                    <%= rs.getString("price") %>
                </td>
                
            </tr>
            <%
                }
            %>
        </table>
    </body>
</html>

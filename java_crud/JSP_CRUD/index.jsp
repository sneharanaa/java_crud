<%-- 
    Document   : index
    Created on : 20 Oct, 2026, 8:27:35 PM
    Author     : SNEHA RANA
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="connection.DBconnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Crud app</h1>
        <a href="insert.jsp">Add new Data</a>
        <hr>
        <table>
            <tr>
                <th>ID</th>
                <th>name</th>
                <th>Age</th>
                <th>Action</th>
            </tr>
            <%
                Connection con = DBconnection.getConnection();
                String sql = "SELECT * FROM `emp`";
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();
                while(rs.next())
                {
            %>
            <tr>
                <td><%= rs.getInt("id")%></td>
                <td><%= rs.getString("name")%></td>
                <td><%= rs.getInt("age")%></td>
                <td>
                    <a href="update.jsp?id=<%= rs.getInt("id")%>">Update</a> |
                    <a href="delete.jsp?id=<%= rs.getInt("id")%>">Delete</a>
                </td>
            </tr>
            <%}%>
        </table>
    </body>
</html>

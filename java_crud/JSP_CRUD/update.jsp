<%-- 
    Document   : update
    Created on : 21 Oct, 2026, 8:34:07 AM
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
        <%
            Connection con = DBconnection.getConnection();
            int id = Integer.parseInt(request.getParameter("id"));
            if(request.getMethod().equalsIgnoreCase("POST")){
                String name = request.getParameter("name");
                int age = Integer.parseInt(request.getParameter("age"));
                
                    String sqlu = "UPDATE `emp` SET `name`=?,`age`=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sqlu);
                    ps.setString(1 , name);
                    ps.setInt(2, age);
                    ps.setInt(3, id);
                    ps.executeUpdate();
                    response.sendRedirect("index.jsp");
            }
            String sql = "SELECT * FROM `emp` WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1 , id);
            ResultSet rs = ps.executeQuery();
            rs.next();
        %>
        <form method="POST">
            Name :
            <input type="text" name="name" value="<%= rs.getString("name")%>">
            <br><br>
            Age :
            <input type="number" name="age" value="<%= rs.getInt("age")%>">
            <br><br>
            <input type="submit" value="Update">
        </form>
    </body>
</html>

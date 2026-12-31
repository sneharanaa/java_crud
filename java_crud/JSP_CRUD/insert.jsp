<%-- 
    Document   : insert
    Created on : 20 Oct, 2026, 8:28:33 PM
    Author     : SNEHA RANA
--%>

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
        <form method="POST">
            Name :
            <input type="text" name="name">
            <br><br>
            Age :
            <input type="number" name="age">
            <br><br>
            <input type="submit" value="Insert">
        </form>
        <%
            if(request.getMethod().equalsIgnoreCase("POST")){
                String name = request.getParameter("name");
                int age = Integer.parseInt(request.getParameter("age"));
                
                try{
                    Connection con = DBconnection.getConnection();
                    String sql = "INSERT INTO `emp`(`name`, `age`) VALUES ( ? , ?)";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1 , name);
                    ps.setInt(2, age);
                    ps.executeUpdate();
                    response.sendRedirect("index.jsp");
                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        %>
    </body>
</html>

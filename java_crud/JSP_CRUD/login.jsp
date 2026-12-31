<%-- 


    Document   : login
    Created on : 30 Oct, 2026, 7:17:48 AM
    Author     : SNEHA RANA
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Connection"%>
<%@page import="connection.DBconnection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Login here</h1>
        <form method="POST">
            UserName :
            <input type="text" name="id">
            <br><br>
            Password :
            <input type="name" name="name">
            <br><br>
            <input type="submit" name="login" value="Login">
        </form>
        <%
            Connection con = DBconnection.getConnection();
            if(request.getParameter("login")!=null){
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                
                String sql = "select * from emp where id = ? and name = ?";
                PreparedStatement ps  = con.prepareStatement(sql);
                ps.setInt(1, id);
                ps.setString(2 , name);
                ResultSet rs = ps.executeQuery();
                
                if(rs.next()){
                    session.setAttribute("username", rs.getInt("id"));
                    response.sendRedirect("index.jsp");
                    return;
                }
                else{
                    out.println("invalid");
                }
                con.close();
                ps.close();
                rs.close();
//                String stuser = "admin";
//                String stpass = "admin123";
//                
//                if(stuser.equals(username) && stpass.equals(password)){
//                    session.setAttribute("id", 1);
//                    session.setAttribute("username", "admin");
//                    
//                    response.sendRedirect("index.jsp");
//                    return;
//                }else{
//                    out.println("<h3>Invalid Username or Password</h3>");
//                }
            }
        %>
    </body>
</html>

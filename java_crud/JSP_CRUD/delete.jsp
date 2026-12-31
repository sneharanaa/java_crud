<%-- 
    Document   : delete
    Created on : 21 Oct, 2026, 8:34:18 AM
    Author     : SNEHA RANA
--%>

<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="connection.DBconnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Connection con = DBconnection.getConnection();
    int id = Integer.parseInt(request.getParameter("id"));
    String sql = "DELETE FROM `emp` WHERE id = ?";
    PreparedStatement ps = con.prepareStatement(sql);
    ps.setInt(1 , id);
    ps.executeUpdate();
    response.sendRedirect("index.jsp");
%>

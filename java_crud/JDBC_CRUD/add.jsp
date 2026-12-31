<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="connection.DBconn"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Insert Data</title>
    </head>
    <body>
        <h1>Add Product</h1>
        <form method="post">
            
            Book Name :
            <input type="text" name="bname" required/>
            <br><br>
            
            Author Name :
            <input type="text" name="author" required=""/>
                        <br><br>

            
            Price :
            <input type="number" name="price" required/>
                        <br><br>

            
            <input type="submit" value="Insert"/>
        </form>
        
        <br><br>
        
        <a href="index.jsp">Back to Home</a>
        
        <%
            if(request.getMethod().equalsIgnoreCase("POST")){
                
                String name = request.getParameter("bname");
                String author = request.getParameter("author");
                Double price = Double.parseDouble(request.getParameter("price"));
                
                try {
                    
                    Connection con = DBconn.getConnection();
                    String sql = "INSERT INTO `book`(`name`, `author`, `price`) VALUES (? , ? , ?)";
                    
                    PreparedStatement ps = con.prepareStatement(sql);
                    
                    ps.setString(1 , name);
                    ps.setString(2, author);
                    ps.setDouble(3, price);
                    
                    ps.executeUpdate();
                    con.close();
                    
                    response.sendRedirect("index.jsp");
                    
                } catch(Exception e){
                    e.printStackTrace();
                }
            }            
            
        %>
        
    </body>
</html>

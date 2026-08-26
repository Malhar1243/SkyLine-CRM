<%@ page import="java.sql.*"%>

<%
     String fname=request.getParameter("fname"); 
     String lname=request.getParameter("lname"); 
     String email=request.getParameter("email"); 
     String phoneno=request.getParameter("phone_no"); 
     String uname=request.getParameter("uname");
     String pass=request.getParameter("pass");
     
     try{
           Class.forName("com.mysql.jdbc.Driver");


Connection conn = DriverManager.getConnection
("jdbc:mysql://localhost:3306/skyline_db", "root", "");

     Statement st=conn.createStatement();


     int i=st.executeUpdate("insert into users(FNAME,LNAME,EMAILID,PHONENO,USERNAME,PASSWORD )values('"+fname+"', '"+lname+"','"+email+"','"+phoneno+"','"+uname+"','"+pass+"')");

       //out.println("<h3>Record Inserted Successfully ..</h3>");
       response.sendRedirect("display_users.jsp");

     }
     catch(Exception e )
     {
         out.println(e);
     }
    
%>    
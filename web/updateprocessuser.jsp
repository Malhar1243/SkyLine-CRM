<%@ page import="java.sql.*"%>

<%
    
    int id=Integer.parseInt(request.getParameter("USER_ID")); 
    String FNAME=request.getParameter("FNAME");  
    String LNAME=request.getParameter("LNAME"); 
    String EMAILID=request.getParameter("EMAILID"); 
    String PHONENO =request.getParameter("PHONENO"); 
    String USERNAME=request.getParameter("USERNAME"); 
    String PASSWORD=request.getParameter("PASSWORD"); 

 try
{
   Class.forName("com.mysql.jdbc.Driver");


Connection conn = DriverManager.getConnection
("jdbc:mysql://localhost:3306/skyline_db", "root", "");

     Statement st=conn.createStatement();


       int i =st.executeUpdate
        ("update users  set FNAME='"+FNAME+"', LNAME ='"+LNAME+"'"
                + ", EMAILID='"+EMAILID+"', PHONENO='"+PHONENO+"' , "
                + "USERNAME='"+USERNAME+"', PASSWORD ='"+PASSWORD+"'"
                + "  where USER_ID="+id);

       
     response.sendRedirect("display_users.jsp");


}
 catch(Exception e)
        {
              System.out.print(e);               
        }

    
    
%>    
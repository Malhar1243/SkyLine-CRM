<%@ page import="java.sql.*"%>

<%
    
    int id=Integer.parseInt(request.getParameter("ENQUIRY_ID")); 
    String FNAME=request.getParameter("FNAME");  
    String LNAME=request.getParameter("LNAME"); 
    String EMAIL=request.getParameter("EMAIL"); 
    String PHONE_NO =request.getParameter("PHONE_NO"); 
    String PROPERTY=request.getParameter("PROPERTY"); 
    String MAX_BUDGET=request.getParameter("MAX_BUDGET"); 
    String MIN_BUDGET =request.getParameter("MIN_BUDGET"); 
    String STATUS =request.getParameter("STATUS"); 

 try
{
   Class.forName("com.mysql.jdbc.Driver");


Connection conn = DriverManager.getConnection
("jdbc:mysql://localhost:3306/skyline_db", "root", "");

     Statement st=conn.createStatement();


       int i =st.executeUpdate
        ("update all_enquiry  set FNAME='"+FNAME+"', LNAME ='"+LNAME+"'"
                + ", EMAIL='"+EMAIL+"', PHONE_NO='"+PHONE_NO+"' , "
                + "PROPERTY='"+PROPERTY+"', MAX_BUDGET ='"+MAX_BUDGET+"'"
                + ",  MIN_BUDGET ='"+MIN_BUDGET+"'"
                + " , STATUS='"+STATUS+"' where ENQUIRY_ID="+id);

       
     response.sendRedirect("display_all_enquiry.jsp");


}
 catch(Exception e)
        {
              System.out.print(e);               
        }

    
    
%>    
<%@ page import="java.sql.*"%>

<%
    
    int id=Integer.parseInt(request.getParameter("REQ_ID")); 
    String deptname =request.getParameter("deptname");  
    String req_description =request.getParameter("req_description"); 
    String req_status =request.getParameter("req_status"); 
    String req_raise_by =request.getParameter("req_raise_by"); 
    
 try
{
   Class.forName("com.mysql.jdbc.Driver");


Connection conn = DriverManager.getConnection
("jdbc:mysql://localhost:3306/skyline_db", "root", "");

     Statement st=conn.createStatement();


     int i =st.executeUpdate
        ("update request  set DNAME='"+deptname+"', DESCRIPTION ='"+req_description+"'"
                + ", STATUS='"+req_status+"', REQ_RAISE_BY='"+req_raise_by+"' where REQ_ID="+id);

       
     response.sendRedirect("request_entry_form.jsp");


}
 catch(Exception e)
        {
              System.out.print(e);               
        }

    
    
%>    
<%@ page import="java.sql.*"%>


<%

String id=request.getParameter("id");

try
{
Class.forName("com.mysql.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

Statement st=conn.createStatement();

int i=st.executeUpdate("DELETE FROM request WHERE REQ_ID="+id);

//out.println("Data Deleted Successfully!");

     response.sendRedirect("request_entry_form.jsp");

}
catch(Exception e)
{
System.out.print(e);
}
%>
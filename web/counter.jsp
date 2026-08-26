<%@ page import="java.sql.*"%>
<%
                try{
           Class.forName("com.mysql.jdbc.Driver");
           Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

Statement st=conn.createStatement();

String sql ="select count(*)as 'TotLead' from  all_enquiry where status='Lead'";

ResultSet  rs = st.executeQuery(sql);

 out.print("Total count "+rs.getDouble("TotLead"));    
    conn.close();
} // end of try
catch (Exception e) 
{
     System.out.println(e);
}
%>

<%@ page import="java.sql.*"%>


<%

    String fname = request.getParameter("fname");
    String lname = request.getParameter("lname");
    String email = request.getParameter("email");
    String phoneno = request.getParameter("phone_no");
    String property = request.getParameter("property");
    String max_budget = request.getParameter("max_budget");
    String min_budget= request.getParameter("min_budget");
    String status= request.getParameter("status");



    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into all_enquiry(FNAME,LNAME,EMAIL,PHONE_NO,PROPERTY,MAX_BUDGET,MIN_BUDGET,STATUS)values('" + fname + "', '" + lname + "','" + email + "','" + phoneno + "','" +property + "','" +max_budget + "','" +min_budget + "','" +status+ "')");

        //out.println("<h3>Record Inserted Successfully..</h3>");

        response.sendRedirect("display_all_enquiry.jsp");
    } 
    catch (Exception e) {
        out.println(e);
    }


%>
<%@ page import="java.sql.*"%>


<%

    String deptname = request.getParameter("deptname");
    String req_description = request.getParameter("req_description");
    String req_status = request.getParameter("req_status");
    String req_raise_by = request.getParameter("req_raise_by");

    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into request(DNAME,DESCRIPTION,STATUS,REQ_RAISE_BY,REQUEST_DATE_TIME)values('" + deptname + "', '" + req_description + "','" + req_status + "','" + req_raise_by +"',NOW())");


        response.sendRedirect("request_entry_form.jsp");
    } 
    catch (Exception e) {
        out.println(e);
    }


%>
<%@ page import="java.sql.*"%>


<%

    String cname = request.getParameter("cname");
    String phoneno = request.getParameter("phoneno");
    String email = request.getParameter("email");
    String payment = request.getParameter("payment");
    String payment_by = request.getParameter("payment_by");
    String property = request.getParameter("property");


    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into client_pay(C_NAME,C_PHONENO,C_EMAIL,C_PAYMENT,PAYMENT_BY,PROPERTY)values('" + cname + "', '" + phoneno + "','" + email + "','" + payment + "','" +payment_by + "','" +property + "')");

        response.sendRedirect("emp_dashboard.jsp");
    } 
    catch (Exception e) {
        out.println(e);
    }


%>
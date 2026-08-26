<%@ page import="java.sql.*"%>


<%

    String payment_date = request.getParameter("payment_date");
    String fname = request.getParameter("fname");
    String lname = request.getParameter("lname");
    String wages = request.getParameter("wages");
    String working_days = request.getParameter("working_days");
    String incentive = request.getParameter("incentive");
    String total_payment = request.getParameter("total_payment");
    String mode = request.getParameter("mode");
    String payment_by = request.getParameter("payment_by");



    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into employee_pay(PAYMENT_DATE,FNAME,LNAME,WAGES,WORKING_DAYS,INCENTIVE,TOTAL_PAYMENT,MODE,PAYMENT_BY)values('" + payment_date + "', '" + fname + "','" + lname + "','" + wages + "','" +working_days + "','" +incentive + "','" +total_payment + "','" +mode + "','" +payment_by + "')");

        response.sendRedirect("emp_dashboard.jsp");
    } 
    catch (Exception e) {
        out.println(e);
    }


%>
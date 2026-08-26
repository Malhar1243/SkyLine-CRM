<%@ page import="java.sql.*"%>


<%

    String vname = request.getParameter("vname");
    String v_company = request.getParameter("v_company");
    String v_service = request.getParameter("v_service");
    String v_payment = request.getParameter("v_payment");
    String payment_by = request.getParameter("payment_by");
    String mode = request.getParameter("mode");


    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into vendor_pay(V_NAME,V_COMPANY,V_SERVICE,V_PAYMENT,PAYMENT_BY,MODE)values('" + vname + "', '" + v_company + "','" + v_service + "','" + v_payment + "','" +payment_by + "','" +mode + "')");

        response.sendRedirect("emp_dashboard.jsp");
    } 
    catch (Exception e) {
        out.println(e);
    }


%>
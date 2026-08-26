<%@ page import="java.sql.*"%>


<%

    String dname = request.getParameter("dname");
    String pname = request.getParameter("pname");
    String rate = request.getParameter("rate");
    String qty = request.getParameter("qty");
    String bill_amount = request.getParameter("bill_amount");
    String descp = request.getParameter("descp");
    String purchased_by = request.getParameter("purchased_by");

   

    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

        Statement st = conn.createStatement();

        int i = st.executeUpdate("insert into petty_cash (DEPT_NAME , PRODUCT_NAME,"
                + "PRODUCT_RATE , PRODUCT_QUANTITY , BILL_AMOUNT, DESCRIPTION , PURCHASED_BY)"
                + "values( '" + dname + "','" + pname + "','" + rate + "','" +qty + "'"
                + ",'" +bill_amount + "','" + descp + "','" +purchased_by + "')");

        response.sendRedirect("Display_petty_cash.jsp");
    } 
    
    catch (Exception e) {
        out.println(e);
    }


%>
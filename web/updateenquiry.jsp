<%@ page import="java.sql.*"%>

<!DOCTYPE html>

<html>
    <head>
        <title> Update Enquiry </title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
    </head>

    <body>

        <div class="container-fluid p-3 bg-info text-white">
            <h2>Skyline</h2>
        </div>

        <%
            String id = request.getParameter("id");

            try {

                Class.forName("com.mysql.jdbc.Driver");

                Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/skyline_db",
                    "root",
                    ""
                );

                Statement st = conn.createStatement();

            
                String sql = "SELECT * FROM all_enquiry WHERE ENQUIRY_ID=" + id;

                ResultSet rs = st.executeQuery(sql);

                if (rs.next()) {
        %>

        <form name="f1" method="post" action="updateprocessenquiry.jsp" class="w-50 container bg-warning mt-5 p-3">

            <div class="form-group text-center">
                <h3>Update Enquiry Form</h3>
            </div>

            <input type="hidden" name="ENQUIRY_ID" value="<%=rs.getInt("ENQUIRY_ID")%>" class="form-control">

            <div class="form-group">
                <label>First Name</label>
                <input type="text" name="FNAME" value="<%=rs.getString("FNAME")%>" class="form-control">
            </div>

            <div class="form-group">
                <label> Last Name</label>
                <input type="text" name="LNAME" value="<%=rs.getString("LNAME")%>" class="form-control">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="EMAIL" value="<%=rs.getString("EMAIL")%>" class="form-control">
            </div>

            <div class="form-group">
                <label> Phone No</label>
                    <input type="text" name="PHONE_NO" value="<%=rs.getString("PHONE_NO")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Property</label>
                    <input type="text" name="PROPERTY" value="<%=rs.getString("PROPERTY")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Max Budget</label>
                    <input type="text" name="MAX_BUDGET" value="<%=rs.getString("MAX_BUDGET")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Min budget </label>
                    <input type="text" name="MIN_BUDGET" value="<%=rs.getString("MIN_BUDGET")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Status</label>
                    <input type="text" name="STATUS" value="<%=rs.getString("STATUS")%>" class="form-control">
            </div>

            <div class="form-group">
                <button type="submit" class="btn btn-success">
                    Update
                </button>

                <button type="reset" class="btn btn-secondary">
                    Reset
                </button>
            </div>

        </form>

        <%
                }

                rs.close();
                st.close();
                conn.close();

            } catch (Exception e) {
                System.out.println(e);
            }
        %>

    </body>
</html>
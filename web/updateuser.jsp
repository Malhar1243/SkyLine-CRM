<%@ page import="java.sql.*"%>

<!DOCTYPE html>

<html>
    <head>
        <title> Update Users </title>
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

            
                String sql = "SELECT * FROM users WHERE USER_ID=" + id;

                ResultSet rs = st.executeQuery(sql);

                if (rs.next()) {
        %>

        <form name="f1" method="post" action="updateprocessuser.jsp" class="w-50 container bg-warning mt-5 p-3">

            <div class="form-group text-center">
                <h3>Update User Form</h3>
            </div>

            <input type="hidden" name="USER_ID" value="<%=rs.getInt("USER_ID")%>" class="form-control">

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
                <input type="email" name="EMAILID" value="<%=rs.getString("EMAILID")%>" class="form-control">
            </div>

            <div class="form-group">
                <label> Phone No</label>
                    <input type="text" name="PHONENO" value="<%=rs.getString("PHONENO")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Username </label>
                    <input type="text" name="USERNAME" value="<%=rs.getString("USERNAME")%>" class="form-control">
            </div>
            
               <div class="form-group">
                <label> Password </label>
                    <input type="text" name="PASSWORD" value="<%=rs.getString("PASSWORD")%>" class="form-control">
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
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Client Entry Details | Skyline CRM</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                background: linear-gradient(rgba(255, 255, 255, 0.3), rgba(241, 245, 249, 0.4)), 
                            url("https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1920&q=80");
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                font-family: 'Plus Jakarta Sans', sans-serif;
                color: #334155;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* BRAND HEADER */
            #brandname {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                padding: 12px 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
                border-bottom: 3px solid #F59E0B;
                flex-shrink: 0;
            }

            #brandname h1 {
                margin: 0;
                font-size: 20px;
                font-weight: 800;
                letter-spacing: 0.5px;
                color: #FFFFFF;
            }

            #a {
                margin: 0;
                font-style: italic;
                font-size: 12px;
                font-weight: 600;
                color: #94A3B8;
            }

            /* CONTAINER CENTERED WITH CONTROLLED WIDTH */
            .container-fluid {
                padding: 30px 20px;
                max-width: 1200px;
                margin: auto auto;
                width: 100%;
            }

            /* CONCISED WHITE CONTAINER */
            .main {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(4px);
                -webkit-backdrop-filter: blur(4px);
                border-radius: 10px;
                border: 1px solid #CBD5E1;
                box-shadow: 0 10px 25px rgba(15, 23, 42, 0.12);
                padding: 24px 28px;
                width: 100%;
            }

            .dashboard-header-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }

            #emp_dash_id {
                font-size: 17px;
                font-weight: 800;
                margin: 0;
                color: #1E293B;
                letter-spacing: 0.5px;
            }

            /* Table Customizations */
            .table {
                font-size: 13px;
                color: #334155;
            }

            .table th {
                background-color: #1E293B;
                color: #FFFFFF;
                border-top: none;
                font-weight: 700;
                letter-spacing: 0.3px;
                vertical-align: middle;
            }

            .table td {
                vertical-align: middle;
            }

            .btn-warning-custom {
                background-color: #F59E0B;
                color: #FFFFFF;
                font-weight: 600;
                font-size: 12px;
                border: none;
            }
            .btn-warning-custom:hover {
                background-color: #D97706;
                color: #FFFFFF;
            }

            @media (max-width: 500px) {
                #brandname {
                    padding: 10px 15px;
                    flex-direction: column;
                    gap: 3px;
                    text-align: center;
                }
            }
        </style>
            </head>
            
    <body>

        <div id="brandname">
            <div>
                <h1>Skyline CRM</h1>
            </div>
            <div>
                <h4 id="a">Creating spaces you are proud to call home..</h4>
            </div>
        </div>

        <div class="container-fluid">
            <div class="main">
                <div class="dashboard-header-row">
                    <h2 id="emp_dash_id">Client Entry Details</h2>
                    <div>
                        <a href="emp_dashboard.jsp" class="btn btn-warning-custom btn-sm">
                            <span class="fa fa-th-large"></span> Dashboard Home
                        </a>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table table-bordered table-striped table-hover">
                        <tr class="text-center">
                            <th>REQUEST ID</th>
                            <th>DEPARTMENT NAME</th>
                            <th>DESCRIPTION</th>
                            <th>RAISED BY</th>
                            <th>DATE and TIME</th>
                            <th colspan="2">UPDATE STATUS</th>
                        </tr>
                        <%                  
                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

                            Statement st = conn.createStatement();
                            String sql = "select * from request";
                            ResultSet rs = st.executeQuery(sql);

                            while(rs.next()) {
                        %>
                        <tr>
                            <td class="text-center font-weight-bold"><%=rs.getInt("REQ_ID") %></td>
                            <td><%=rs.getString("DNAME") %></td>
                            <td><%=rs.getString("DESCRIPTION") %></td>
                            <td><%=rs.getString("REQ_RAISE_BY") %></td>
                            <td class="text-center"><%=rs.getString("REQUEST_DATE_TIME")%></td>
                            <td class="text-center">
                                <a href="update_request.jsp?id=<%=rs.getInt("REQ_ID")%>&status=Accepted"
                                   class="btn btn-success btn-sm"
                                   onclick="return confirm('Are you sure you want to approve this request?');">
                                    <span class="fa fa-check"></span> Approve
                                </a>
                            </td>
                            <td class="text-center">
                                <a href="update_request.jsp?id=<%=rs.getInt("REQ_ID")%>&status=Rejected"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Are you sure you want to reject this request?');">
                                    <span class="fa fa-times"></span> Reject
                                </a>
                            </td>
                        </tr>
                        <%
                           } //end of while loop
                           conn.close();
                        } // end of try
                        catch (Exception e) {
                            out.println("<tr><td colspan='7' class='text-danger text-center font-weight-bold'>Error: " + e.getMessage() + "</td></tr>");
                        }
                        %>
                    </table>
                </div>
            </div>
        </div>

    </body>
</html>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>All Lead Enquiries | Skyline CRM</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
                max-width: 1300px;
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

            .header-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 18px;
                flex-wrap: wrap;
                gap: 15px;
            }

            .header-actions h2 {
                margin: 0;
                font-size: 17px;
                font-weight: 800;
                color: #1E293B;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .header-actions h2 i {
                color: #D97706;
                font-size: 16px;
            }

            .btn-group {
                display: flex;
                gap: 10px;
                align-items: center;
            }

            a {
                text-decoration: none;
            }

            .btn {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                border: 1px solid #1E293B;
                padding: 7px 14px;
                border-radius: 6px;
                font-size: 12px;
                font-weight: 700;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                transition: all 0.2s ease;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
            }

            .btn:hover {
                background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
                border-color: #F59E0B;
                color: #FFFFFF;
            }

            .btn-secondary {
                background: #FFFFFF;
                color: #1E293B;
                border: 1px solid #CBD5E1;
            }

            .btn-secondary:hover {
                background: #F8FAFC;
                border-color: #F59E0B;
                color: #1E293B;
            }

            .btn i, .count-badge i {
                font-size: 12px;
                color: #F59E0B;
            }

            .btn-secondary i {
                color: #D97706;
            }

            .count-badge {
                background: #FEF3C7;
                color: #B45309;
                padding: 7px 12px;
                border-radius: 6px;
                font-size: 12px;
                font-weight: 700;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                border: 1px solid #F59E0B;
            }

            /* MODERN TABLE STYLING */
            .table-responsive {
                width: 100%;
                overflow-x: auto;
                border-radius: 6px;
                border: 1px solid #CBD5E1;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                text-align: left;
                font-size: 12px;
                background: #FFFFFF;
            }

            th {
                background: #1E293B;
                color: #FFFFFF;
                padding: 10px 12px;
                font-weight: 700;
                letter-spacing: 0.3px;
                border: 1px solid #1E293B;
                white-space: nowrap;
            }

            td {
                padding: 10px 12px;
                color: #334155;
                border: 1px solid #CBD5E1;
                white-space: nowrap;
            }

            tr:nth-child(even) td {
                background: #F8FAFC;
            }

            tr:hover td {
                background: #FEF3C7;
            }

            /* STATUS BADGE */
            .badge {
                background: #FEF3C7;
                color: #B45309;
                padding: 3px 8px;
                border-radius: 4px;
                font-weight: 700;
                font-size: 11px;
                border: 1px solid #F59E0B;
                display: inline-block;
            }

            /* RESPONSIVE */
            @media (max-width: 900px) {
                .container-fluid {
                    padding: 15px 10px;
                }
                #brandname {
                    padding: 10px 15px;
                    flex-direction: column;
                    gap: 3px;
                    text-align: center;
                }
                .header-actions {
                    flex-direction: column;
                    align-items: stretch;
                }
                .btn-group {
                    flex-direction: column;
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
                <h4 id="a">Designed for durability, built for life..</h4>
            </div>
        </div>

        <div class="container-fluid">
            <div class="main">
                <div class="header-actions">
                    <h2><i class="fa-solid fa-users-line"></i> All Lead Enquiries</h2>
                    <div class="btn-group">
                        <%
                            int totalLeads = 0;
                            try {
                                Class.forName("com.mysql.jdbc.Driver");
                                Connection countConn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");
                                Statement countSt = countConn.createStatement();
                                ResultSet countRs = countSt.executeQuery("select count(*) from all_enquiry where status='Lead'");
                                if(countRs.next()) {
                                    totalLeads = countRs.getInt(1);
                                }
                                countConn.close();
                            } catch(Exception e) {
                                totalLeads = 0;
                            }
                        %>
                        <div class="count-badge">
                            <i class="fa-solid fa-users"></i> Leads: <%= totalLeads %>
                        </div>
                        <a href="emp_dashboard.jsp" class="btn btn-secondary">
                            <i class="fa-solid fa-arrow-left"></i> Go To Dashboard
                        </a>
                        <a href="all_enquiry_form.jsp" class="btn">
                            <i class="fa-solid fa-plus"></i> Add New Enquiry
                        </a>
                    </div>
                </div>

                <div class="table-responsive">
                    <table>
                        <tr>
                            <th>SR NO</th>
                            <th>ENQUIRY ID</th>
                            <th>FIRST NAME</th>
                            <th>LAST NAME</th>
                            <th>EMAIL ID</th>
                            <th>PHONE NO</th>
                            <th>PROPERTY</th>
                            <th>MAX BUDGET</th>
                            <th>MIN BUDGET</th>
                            <th>STATUS</th>
                        </tr>

                        <%
                            try {
                                Class.forName("com.mysql.jdbc.Driver");
                                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

                                Statement st = conn.createStatement();
                                String sql = "select * from all_enquiry where status='Lead' order by ENQUIRY_ID desc";
                                ResultSet rs = st.executeQuery(sql);

                                int x = 1;
                                while (rs.next()) {
                        %>
                        <tr>
                            <td align="center"><%=x%></td>
                            <td align="center"><%=rs.getInt("ENQUIRY_ID")%></td>
                            <td><%=rs.getString("FNAME")%></td>
                            <td><%=rs.getString("LNAME")%></td>
                            <td><%=rs.getString("EMAIL")%></td>
                            <td><%=rs.getString("PHONE_NO")%></td>
                            <td><%=rs.getString("PROPERTY")%></td>
                            <td><%=rs.getString("MAX_BUDGET")%></td>
                            <td><%=rs.getString("MIN_BUDGET")%></td>
                            <td align="center"><span class="badge"><%=rs.getString("STATUS")%></span></td>
                        </tr>
                        <%
                                    x++;
                                } //end of while loop

                                conn.close();
                            } // end of try
                            catch (Exception e) {
                                out.println("<tr><td colspan='10' style='color: red; text-align: center;'>Error: " + e.getMessage() + "</td></tr>");
                            }
                        %>
                    </table>
                </div>
            </div>
        </div>

    </body>
</html>
<%@ page import="java.sql.*"%>
<html>
    <head>
        <title>CRM User Details | Skyline CRM</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500;600;700;800&family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
        
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                min-height: 100vh;
                background: linear-gradient(rgba(18, 24, 27, 0.75), rgba(28, 38, 43, 0.8), rgba(18, 24, 27, 0.85)), url("pics/ui.jpg");
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                font-family: 'Poppins', sans-serif;
                color: #F8FAFC;
                display: flex;
                flex-direction: column;
                overflow-x: hidden;
            }

            /* TOP NAVBAR / BRAND HEADER */
            .brand-header {
                background: linear-gradient(135deg, #1E293B 0%, #2A3B4C 100%);
                color: #FFFFFF;
                padding: 18px 40px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
                border-bottom: 3px solid #14B8A6;
                flex-shrink: 0;
            }

            .brand-header h1 {
                margin: 0;
                font-size: 26px;
                font-weight: 800;
                letter-spacing: 0.5px;
                background: linear-gradient(135deg, #FFFFFF 30%, #5EEAD4 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                font-family: 'Montserrat', sans-serif;
            }

            .brand-header p {
                margin: 0;
                font-style: italic;
                font-size: 13px;
                font-weight: 600;
                color: #94A3B8;
                letter-spacing: 0.5px;
            }

            /* NAVIGATION BUTTONS BAR */
            .nav-actions {
                max-width: 1250px;
                width: 100%;
                margin: 20px auto 0 auto;
                padding: 0 20px;
                display: flex;
                gap: 15px;
            }

            .nav-actions .btn {
                background: linear-gradient(135deg, #1E293B 0%, #2A3B4C 100%);
                color: #FFFFFF;
                border: 1px solid rgba(20, 184, 166, 0.3);
                padding: 9px 18px;
                border-radius: 8px;
                font-family: 'Montserrat', sans-serif;
                font-size: 13px;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s ease;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            }

            .nav-actions .btn:hover {
                background: linear-gradient(135deg, #14B8A6 0%, #0D9488 100%);
                border-color: #14B8A6;
                transform: translateY(-1px);
                box-shadow: 0 6px 16px rgba(20, 184, 166, 0.35);
                color: #FFFFFF;
            }

            .nav-actions .btn i {
                color: #5EEAD4;
            }

            .nav-actions .btn:hover i {
                color: #FFFFFF;
            }

            /* CONTAINER & TABLE CONTAINER */
            .container-fluid-custom {
                padding: 20px 20px 40px 20px;
                max-width: 1250px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
            }

            .table-container {
                background: rgba(28, 38, 43, 0.9);
                backdrop-filter: blur(12px);
                -webkit-backdrop-filter: blur(12px);
                border-radius: 14px;
                border: 1px solid rgba(20, 184, 166, 0.3);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
                overflow: hidden;
                animation: formAppear 0.7s ease;
            }

            @keyframes formAppear {
                from {
                    opacity: 0;
                    transform: translateY(25px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* TABLE HEADER BAR */
            .table-header-bar {
                background: linear-gradient(135deg, #1E293B 0%, #2A3B4C 100%);
                padding: 20px 25px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 2px solid rgba(20, 184, 166, 0.3);
            }

            .crmheading {
                font-family: 'Montserrat', sans-serif;
                font-size: 20px;
                font-weight: 800;
                color: #FFFFFF;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 10px;
                margin: 0;
            }

            .crmheading i {
                color: #5EEAD4;
                font-size: 18px;
            }

            /* TABLE STYLING */
            .table {
                margin-bottom: 0;
                color: #F8FAFC;
                font-size: 13px;
                text-align: center;
            }

            .table th {
                background: rgba(18, 24, 27, 0.6);
                color: #5EEAD4;
                font-family: 'Montserrat', sans-serif;
                font-weight: 700;
                text-transform: uppercase;
                font-size: 11px;
                letter-spacing: 0.8px;
                border-top: none;
                border-bottom: 1px solid rgba(20, 184, 166, 0.2);
                padding: 14px 10px;
                vertical-align: middle;
            }

            .table td {
                border-top: 1px solid rgba(255, 255, 255, 0.05);
                padding: 12px 10px;
                vertical-align: middle;
                color: #E2E8F0;
            }

            .table tbody tr {
                transition: background 0.2s ease;
            }

            .table tbody tr:hover {
                background: rgba(20, 184, 166, 0.08);
            }

            /* ACTION BUTTONS IN TABLE */
            .btn-action-delete,
            .btn-action-update {
                padding: 6px 12px;
                border-radius: 6px;
                font-family: 'Montserrat', sans-serif;
                font-size: 12px;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                gap: 5px;
                transition: all 0.2s ease;
                border: none;
                color: white;
            }

            .btn-action-delete {
                background: rgba(239, 68, 68, 0.85);
                box-shadow: 0 2px 8px rgba(239, 68, 68, 0.3);
            }

            .btn-action-delete:hover {
                background: rgba(220, 38, 38, 1);
                transform: translateY(-1px);
                color: white;
            }

            .btn-action-update {
                background: linear-gradient(135deg, #14B8A6 0%, #0D9488 100%);
                box-shadow: 0 2px 8px rgba(20, 184, 166, 0.3);
            }

            .btn-action-update:hover {
                background: linear-gradient(135deg, #0D9488 0%, #0F766E 100%);
                transform: translateY(-1px);
                color: white;
            }

            /* RESPONSIVE DESIGN */
            @media (max-width: 768px) {
                body {
                    height: auto;
                    overflow: auto;
                }
                .container-fluid-custom {
                    padding: 15px;
                }
                .brand-header {
                    padding: 15px 20px;
                    flex-direction: column;
                    gap: 5px;
                    text-align: center;
                }
                .nav-actions {
                    padding: 0 15px;
                    flex-direction: column;
                }
                .nav-actions .btn {
                    width: 100%;
                    justify-content: center;
                }
                .table-header-bar {
                    flex-direction: column;
                    gap: 15px;
                    text-align: center;
                }
            }
        </style>
        
        <script>
            function getConfirmation() {
                return confirm("Are you sure you want to delete this user?");
            }
        </script>
    </head>
    <body>

        <div class="brand-header">
            <div>
                <h1>Skyline CRM</h1>
            </div>
            <div>
                <p>Smart Management. Strong Construction.</p>
            </div>
        </div>

        <div class="nav-actions">
            <a href="admin_dashboard.jsp" class="btn">
                <span class="fa fa-angle-double-left"></span> Go To Admin Dashboard
            </a>
            <a href="create_user_form.jsp" class="btn">
                <span class="fa fa-plus"></span> Add New User
            </a>
        </div>

        <div class="container-fluid-custom">
            <div class="table-container">
                <div class="table-header-bar">
                    <h4 class="crmheading">
                        <i class="fa-solid fa-users"></i>
                        CRM User Details
                    </h4>
                </div>

                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>User ID</th>
                                <th>First Name</th>
                                <th>Last Name</th>
                                <th>Email ID</th>
                                <th>Phone No</th>
                                <th>Username</th>
                                <th>Password</th>
                                <th>Action</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    Class.forName("com.mysql.jdbc.Driver");
                                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Skyline_db", "root", "");

                                    Statement st = conn.createStatement();
                                    String sql = "select * from users";
                                    ResultSet rs = st.executeQuery(sql);

                                    while (rs.next()) {
                            %>
                            <tr>
                                <td><%=rs.getInt("USER_ID")%></td>
                                <td><%=rs.getString("FNAME")%></td>
                                <td><%=rs.getString("LNAME")%></td>
                                <td><%=rs.getString("EMAILID")%></td>
                                <td><%=rs.getString("PHONENO")%></td>
                                <td><%=rs.getString("USERNAME")%></td>
                                <td><%=rs.getString("PASSWORD")%></td>
                                <td>
                                    <a href="deleteuser.jsp?id=<%=rs.getInt("USER_ID")%>" onclick="return getConfirmation()" class="btn-action-delete">
                                        <span class="fa fa-trash"></span> Delete
                                    </a>
                                </td>
                                <td>
                                    <a href="updateuser.jsp?id=<%=rs.getString("USER_ID")%>" class="btn-action-update">
                                        <span class="fa fa-pencil"></span> Update
                                    </a>
                                </td>
                            </tr>
                            <%
                                    } //end of while loop

                                    conn.close();
                                } // end of try
                                catch (Exception e) {
                                    System.out.println(e);
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>
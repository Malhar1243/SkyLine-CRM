<%@ page import="java.sql.*"%>
<html>
    <head>
        <title>All Enquiries | Skyline CRM</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
        
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                min-height: 100vh;
                background: linear-gradient(rgba(15, 23, 42, 0.8), rgba(15, 23, 42, 0.9)), url("pics/ui.jpg");
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                font-family: 'Plus Jakarta Sans', sans-serif;
                color: #F8FAFC;
                display: flex;
                flex-direction: column;
                overflow-x: hidden;
            }

            /* TOP NAVBAR / BRAND HEADER */
            .brand-header {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                padding: 18px 40px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.4);
                border-bottom: 3px solid #D4AF37;
                flex-shrink: 0;
            }

            .brand-header h1 {
                margin: 0;
                font-size: 24px;
                font-weight: 800;
                letter-spacing: 0.5px;
                background: linear-gradient(135deg, #FFFFFF 30%, #F3E5AB 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }

            .brand-header p {
                margin: 0;
                font-style: italic;
                font-size: 13px;
                font-weight: 600;
                color: #D4AF37;
                letter-spacing: 0.5px;
            }

            /* NAVIGATION BUTTONS BAR */
            .nav-actions {
                max-width: 1350px;
                width: 100%;
                margin: 20px auto 0 auto;
                padding: 0 20px;
                display: flex;
                gap: 15px;
            }

            .nav-actions .btn {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                border: 1px solid rgba(212, 175, 55, 0.4);
                padding: 9px 18px;
                border-radius: 8px;
                font-size: 13px;
                font-weight: 700;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s ease;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
            }

            .nav-actions .btn:hover {
                background: linear-gradient(135deg, #D4AF37 0%, #AA771C 100%);
                border-color: #D4AF37;
                transform: translateY(-1px);
                box-shadow: 0 6px 16px rgba(212, 175, 55, 0.4);
                color: #FFFFFF;
            }

            .nav-actions .btn i, .nav-actions .btn span.fa {
                color: #D4AF37;
            }

            .nav-actions .btn:hover i, .nav-actions .btn:hover span.fa {
                color: #FFFFFF;
            }

            /* CONTAINER & TABLE CONTAINER */
            .container-fluid-custom {
                padding: 20px 20px 40px 20px;
                max-width: 1350px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
            }

            .table-container {
                background: rgba(15, 23, 42, 0.92);
                backdrop-filter: blur(12px);
                -webkit-backdrop-filter: blur(12px);
                border-radius: 14px;
                border: 1px solid rgba(212, 175, 55, 0.4);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.5);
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
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                padding: 20px 25px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 2px solid rgba(212, 175, 55, 0.4);
            }

            .crmheading {
                font-size: 18px;
                font-weight: 800;
                color: #FFFFFF;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 10px;
                margin: 0;
            }

            .crmheading i {
                color: #D4AF37;
                font-size: 16px;
            }

            /* TABLE STYLING */
            .table {
                margin-bottom: 0;
                color: #F8FAFC;
                font-size: 13px;
                text-align: center;
            }

            .table th {
                background: rgba(10, 15, 30, 0.85);
                color: #F3E5AB;
                font-weight: 800;
                text-transform: uppercase;
                font-size: 11px;
                letter-spacing: 0.8px;
                border-top: none;
                border-bottom: 1px solid rgba(212, 175, 55, 0.3);
                padding: 14px 10px;
                vertical-align: middle;
            }

            .table td {
                border-top: 1px solid rgba(255, 255, 255, 0.06);
                padding: 12px 10px;
                vertical-align: middle;
                color: #E2E8F0;
                font-weight: 600;
            }

            .table tbody tr {
                transition: background 0.2s ease;
            }

            .table tbody tr:nth-child(even) {
                background-color: rgba(255, 255, 255, 0.02);
            }

            .table tbody tr:hover {
                background: rgba(212, 175, 55, 0.12);
            }

            /* ACTION BUTTONS IN TABLE */
            .btn-action-delete,
            .btn-action-update {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 11px;
                font-weight: 700;
                display: inline-flex;
                align-items: center;
                gap: 5px;
                transition: all 0.2s ease;
                border: none;
                color: white;
                text-decoration: none;
            }

            .btn-action-delete {
                background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
                box-shadow: 0 2px 8px rgba(239, 68, 68, 0.3);
            }

            .btn-action-delete:hover {
                background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
                transform: translateY(-1px);
                color: white;
            }

            .btn-action-update {
                background: linear-gradient(135deg, #D4AF37 0%, #AA771C 100%);
                box-shadow: 0 2px 8px rgba(212, 175, 55, 0.3);
            }

            .btn-action-update:hover {
                background: linear-gradient(135deg, #AA771C 0%, #855C12 100%);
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
                return confirm("Are you sure you want to delete this enquiry?");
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
            <a href="emp_dashboard.jsp" class="btn">
                <span class="fa fa-angle-double-left"></span> Go To Employee Dashboard
            </a>
            <a href="all_enquiry_form.jsp" class="btn">
                <span class="fa fa-plus"></span> Add New Enquiry
            </a>
        </div>

        <div class="container-fluid-custom">
            <div class="table-container">
                <div class="table-header-bar">
                    <h4 class="crmheading">
                        <i class="fa-solid fa-address-book"></i>
                        All Enquiry Details
                    </h4>
                </div>

                <div class="table-responsive">
                    <table class="table">
                        <thead>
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
                                <th>DELETE</th>
                                <th>UPDATE</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                try {
                                    Class.forName("com.mysql.jdbc.Driver");
                                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

                                    Statement st = conn.createStatement();
                                    String sql = "select * from all_enquiry order by ENQUIRY_ID desc ";
                                    ResultSet rs = st.executeQuery(sql);

                                    int x = 1;
                                    while (rs.next()) {
                            %>
                            <tr>
                                <td><%=x%></td>
                                <td><%=rs.getInt("ENQUIRY_ID")%></td>
                                <td><%=rs.getString("FNAME")%></td>
                                <td><%=rs.getString("LNAME")%></td>
                                <td><%=rs.getString("EMAIL")%></td>
                                <td><%=rs.getString("PHONE_NO")%></td>
                                <td><%=rs.getString("PROPERTY")%></td>
                                <td><%=rs.getString("MAX_BUDGET")%></td>
                                <td><%=rs.getString("MIN_BUDGET")%></td>
                                <td><%=rs.getString("STATUS")%></td>
                                <td>
                                    <a href="deletenquiry.jsp?id=<%=rs.getInt("ENQUIRY_ID")%>" onclick="return getConfirmation()" class="btn-action-delete">
                                        <span class="fa fa-trash"></span> Delete
                                    </a>
                                </td>
                                <td>
                                    <a href="updateenquiry.jsp?id=<%=rs.getString("ENQUIRY_ID")%>" class="btn-action-update">
                                        <span class="fa fa-pencil"></span> Update
                                    </a>
                                </td>
                            </tr>
                            <%
                                        x++;
                                    } //end of while loop

                                    conn.close();
                                } // end of try
                                catch (Exception e) {
                                    System.out.println(e);
                                }
                            %>
                        </body>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>
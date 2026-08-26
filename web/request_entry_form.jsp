<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <title>New Request | Skyline CRM</title>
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
            
            a{
                text-decoration: none;
                color: #1E293B;
                font-family: 'Plus Jakarta Sans', sans-serif;
            }
            
          
            /* NAVIGATION BUTTON BAR */
            .nav-bar-custom {
                padding: 20px 20px 0 20px;
                max-width: 1300px;
                margin: 0 auto;
                width: 100%;
            }

            .back-btn {
                background: #FFFFFF;
                border: 1px solid #CBD5E1;
                color: #1E293B;
                padding: 8px 16px;
                border-radius: 6px;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
                transition: all 0.2s ease;
            }

            .back-btn:hover {
                background: #F8FAFC;
                border-color: #F59E0B;
                color: #1E293B;
            }

            .back-btn i {
                color: #D97706;
            }

            /* CONTAINER CENTERED WITH CONTROLLED WIDTH */
            .container-fluid {
                padding: 20px;
                max-width: 1300px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
                display: flex;
                flex-direction: column;
            }

            /* FLEX LAYOUT FOR FORM AND TABLE */
            .content-grid {
                display: grid;
                grid-template-columns: 380px 1fr;
                gap: 20px;
                align-items: start;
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

            .section-title {
                font-size: 17px;
                font-weight: 800;
                text-align: left;
                margin-top: 0;
                margin-bottom: 18px;
                color: #1E293B;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 10px;
                border-bottom: 2px solid #F1F5F9;
                padding-bottom: 10px;
            }

            .section-title i {
                color: #D97706;
                font-size: 16px;
            }

            /* FORM LABELS AND CONTROLS */
            .form-group {
                margin-bottom: 14px;
            }

            label {
                font-size: 11px;
                font-weight: 700;
                color: #475569;
                letter-spacing: 0.5px;
                margin-bottom: 6px;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            label i {
                color: #D97706;
                font-size: 12px;
            }

            .form-control {
                width: 100%;
                height: 38px;
                border-radius: 6px;
                border: 1px solid #CBD5E1;
                background: #FFFFFF;
                color: #1E293B;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 500;
                padding: 8px 12px;
                transition: all 0.2s ease;
            }

            textarea.form-control {
                height: 75px;
                resize: none;
            }

            .form-control:focus {
                outline: none;
                border-color: #F59E0B;
                box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
            }

            /* BUTTONS */
            .button-group {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 10px;
                margin-top: 18px;
            }

            .btn-action, .btn-reset {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                padding: 9px 12px;
                border-radius: 6px;
                border: none;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                transition: all 0.2s ease;
            }

            .btn-action {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                border: 1px solid #1E293B;
            }

            .btn-action:hover {
                background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
                border-color: #F59E0B;
            }

            .btn-action i {
                color: #F59E0B;
            }

            .btn-reset {
                background: #F1F5F9;
                color: #475569;
                border: 1px solid #CBD5E1;
            }

            .btn-reset:hover {
                background: #E2E8F0;
                color: #1E293B;
            }

            .btn-reset i {
                color: #64748B;
            }

            /* TABLE STYLING */
            .table-container {
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                font-size: 12px;
                text-align: left;
            }

            th {
                background: #1E293B;
                color: #FFFFFF;
                font-weight: 700;
                padding: 10px 12px;
                border: 1px solid #1E293B;
                letter-spacing: 0.3px;
                white-space: nowrap;
                text-align: center;
            }

            td {
                padding: 10px 12px;
                border: 1px solid #CBD5E1;
                color: #334155;
                background: #FFFFFF;
            }

            tr:nth-child(even) td {
                background: #F8FAFC;
            }

            /* RESPONSIVE DESIGN */
            @media (max-width: 950px) {
                .content-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 500px) {
                .container-fluid, .nav-bar-custom {
                    padding: 10px;
                }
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
                <h4 id="a">Strength, reliability, and precision in every build.</h4>
            </div>
        </div>

        <div class="nav-bar-custom">
            <a href="emp_dashboard.jsp" class="back-btn">
                <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>

        <div class="container-fluid">
            <div class="content-grid">
                
                <!-- LEFT SIDE : FORM CONTAINER -->
                <div class="main">
                    <h2 class="section-title">
                        <i class="fa-solid fa-file-circle-plus"></i> Add New Request
                    </h2>

                    <form name="f1" action="addRequest.jsp">  
                        <div class="form-group">
                            <label><i class="fa-solid fa-building"></i> DEPARTMENT NAME</label>
                            <input type="text" name="deptname" class="form-control" placeholder="Enter department name" required>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-file-lines"></i> REQUEST DESCRIPTION</label>
                            <textarea name="req_description" class="form-control" placeholder="Enter description..."></textarea>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-spinner"></i> REQUEST STATUS</label>
                            <input type="text" name="req_status" value="In Progress" class="form-control" readonly>
                        </div>

                        <div class="form-group">
                            <label><i class="fa-solid fa-user"></i> REQUEST RAISE BY</label>
                            <input type="text" name="req_raise_by" class="form-control" placeholder="Raised by name" required>
                        </div>

                        <div class="button-group">
                            <button type="submit" class="btn-action">
                                <i class="fa-solid fa-check"></i> Submit
                            </button>
                            <button type="reset" class="btn-reset">
                                <i class="fa-solid fa-rotate-left"></i> Reset
                            </button>
                        </div>
                    </form>   
                </div>

                
                
                <!-- RIGHT SIDE : TABLE CONTAINER -->
                <div class="main">
                    <h2 class="section-title">
                        <i class="fa-solid fa-list"></i> Request Details
                    </h2>

                    <div class="table-container">
                        <table>
                            <tr>
                                <th>Request ID</th>
                                <th>Department</th>
                                <th>Description</th>
                                <th>Raised By</th>
                                <th>Date & Time</th>
                                <th>Status</th>
                                <th colspan="2">Action</th>
                            </tr>

                            <%
                                try {
                                    Class.forName("com.mysql.jdbc.Driver");
                                    Connection conn = DriverManager.getConnection(
                                            "jdbc:mysql://localhost:3306/skyline_db",
                                            "root",
                                            ""
                                    );
                                    Statement st = conn.createStatement();
                                    String sql = "SELECT * FROM request ORDER BY REQ_ID DESC";
                                    ResultSet rs = st.executeQuery(sql);

                                    while (rs.next()) {
                            %>
                            <tr>
                                <td align="center"><%=rs.getInt("REQ_ID")%></td>
                                <td><%=rs.getString("DNAME")%></td>
                                <td><%=rs.getString("DESCRIPTION")%></td>
                                <td><%=rs.getString("REQ_RAISE_BY")%></td>
                                <td><%=rs.getString("REQUEST_DATE_TIME")%></td>
                                <td align="center"><%=rs.getString("STATUS")%></td>
                                
                                <td>
                                <a href="deleteRequest.jsp?id=<%=rs.getInt("REQ_ID")%>" onclick="return getConfirmation()" class="btn-action-delete">
                                        <span class="fa fa-trash"></span>  Delete
                                    </a>
                                </td>
                                
                                <td>
                                    <a href="updaterequest.jsp?id=<%=rs.getString("REQ_ID")%>" class="btn-action-update">
                                        <span class="fa fa-pencil"></span>  Update
                                    </a>
                                </td>
                            </tr>
                            <%
                                    }
                                    rs.close();
                                    st.close();
                                    conn.close();
                                } catch (Exception e) {
                                    out.println("<tr><td colspan='6' style='color: red; text-align: center;'>Error loading requests: " + e.getMessage() + "</td></tr>");
                                }
                            %>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>
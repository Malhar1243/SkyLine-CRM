<%@ page import="java.sql.*"%>
<html>
    <head>
        <title>Display Employee Payment | Skyline CRM</title>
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
                overflow-x: hidden;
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

            .container-fluid-custom {
                padding: 20px 20px 30px 20px;
                max-width: 1350px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
                display: flex;
                flex-direction: column;
            }

            /* TABLE CONTAINER WITH FROSTED GLASS BACKGROUND */
            .form_color {
                width: 100%;
                border-collapse: collapse;
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(4px);
                -webkit-backdrop-filter: blur(4px);
                border-radius: 10px;
                border: 1px solid #CBD5E1;
                box-shadow: 0 10px 25px rgba(15, 23, 42, 0.12);
                overflow: hidden;
                color: #334155;
            }

            /* HEADER ROW */
            .headingback {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                border-bottom: 2px solid #F59E0B;
            }

            .headingback th {
                border: none !important;
                padding: 16px 20px;
            }

            .crmheading {
                font-size: 17px;
                font-weight: 800;
                color: black;
                letter-spacing: 0.5px;
                display: inline-flex;
                align-items: center;
                gap: 8px;
            }

            .crmheading i {
                color: #F59E0B;
                font-size: 16px;
            }

            /* TABLE HEADERS & CELLS */
            .form_color th,
            .form_color td {
                border: 1px solid #E2E8F0 !important;
                padding: 12px 14px;
                text-align: center;
                vertical-align: middle !important;
            }

            th {
                background-color: #F8FAFC;
                color: #1E293B;
                font-size: 11px;
                font-weight: 800;
                letter-spacing: 0.5px;
                text-transform: uppercase;
            }

            td {
                font-size: 12px;
                font-weight: 600;
                color: #334155;
            }

            tr:nth-child(even) {
                background-color: #F8FAFC;
            }

            tr:hover {
                background-color: #F1F5F9;
                transition: background 0.15s ease;
            }

            /* ACTION BUTTONS */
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
                cursor: pointer;
            }

            .btn:hover {
                background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
                border-color: #F59E0B;
                color: #FFFFFF;
            }

            .btn i, .fa {
                font-size: 12px;
                color: #F59E0B;
            }

            /* RESPONSIVE */
            @media (max-width: 900px) {
                .container-fluid-custom {
                    padding: 15px 10px;
                }
                #brandname {
                    padding: 10px 15px;
                    flex-direction: column;
                    gap: 3px;
                    text-align: center;
                }
                .form_color {
                    font-size: 11px;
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
                <h4 id="a">Built to last generations..</h4>
            </div>
        </div>

        <div class="container-fluid-custom mt-3">    
            <table class="table table-bordered text-center form_color">
                <tr class="headingback">
                    <th colspan="10">
                        <div style="display: flex; justify-content: space-between; align-items: center; width: 100%; flex-wrap: wrap; gap: 10px;">
                            <div style="display: flex; gap: 8px;">
                                <a href="emp_dashboard.jsp" class="btn">  
                                    <span class="fa fa-angle-double-left"></span> Go To Dashboard
                                </a>  
                                <a href="all_enquiry_form.jsp" class="btn">  
                                    <span class="fa fa-plus"></span> Add New Enquiry
                                </a>
                            </div>
                            <span class="crmheading">  
                                <i class="fa-solid fa-list"></i> All Employee Payment Details
                            </span>
                        </div>
                    </th>
                </tr>
                
                <tr>
                    <th> SR NO </th>
                    <th> EMPLOYEE_ID </th>
                    <th> PAYMENT_DATE </th>
                    <th> FNAME </th>
                    <th> LNAME</th>
                    <th> WAGES </th>
                    <th> WORKING_DAYS </th>
                    <th> INCENTIVE </th>     
                    <th> TOTAL_PAYMENT </th>     
                    <th> MODE </th>      
                    <th> PAYMENT_BY </th>     
                        
                </tr>

                <%
                    try {
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/skyline_db", "root", "");

                        Statement st = conn.createStatement();
                        String sql = "select * from employee_pay";
                        ResultSet rs = st.executeQuery(sql);

                        int x = 1;
                        while (rs.next()) {
                %>
                <tr>
                    <td><%=x%></td>
                    <td><%=rs.getInt("EMPLOYEE_ID")%></td>
                    <td><%=rs.getString("PAYMENT_DATE")%></td>
                    <td><%=rs.getString("FNAME")%></td>
                    <td><%=rs.getString("LNAME")%></td>
                    <td><%=rs.getString("WAGES")%></td>
                    <td><%=rs.getString("WORKING_DAYS")%></td>
                    <td><%=rs.getString("INCENTIVE")%></td>
                    <td><%=rs.getString("TOTAL_PAYMENT")%></td>
                    <td><%=rs.getString("MODE")%></td>
                    <td><%=rs.getString("PAYMENT_BY")%></td>
                    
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
            </table>
        </div>
    </body>
</html>
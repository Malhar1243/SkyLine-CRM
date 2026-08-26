<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard | Skyline CRM</title>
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
            max-width: 1050px;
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

        #emp_dash_id {
            font-size: 17px;
            font-weight: 800;
            text-align: left;
            margin-top: 0;
            margin-bottom: 18px;
            color: #1E293B;
            letter-spacing: 0.5px;
        }

        /* 4-COLUMN BALANCED GRID LAYOUT */
        .grid-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
        }

        /* COMPACT CARD STYLES */
        .card {
            background: #FFFFFF;
            border: 1px solid #CBD5E1;
            color: #1E293B;
            padding: 14px 10px;
            border-radius: 6px;
            text-align: center;
            font-size: 12px;
            font-weight: 600;
            transition: all 0.2s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
        }

        /* ACCENT VARIATION */
        .card.accent {
            background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
            border: 1px solid #1E293B;
            color: #FFFFFF;
        }

        .card.accent .icon {
            color: #F59E0B;
        }

        .card.accent a {
            color: #FFFFFF;
        }

        /* HOVER EFFECT */
        .card:hover {
            transform: translateY(-2px);
            border-color: #F59E0B;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.15);
        }

        .card.accent:hover {
            background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
        }

        /* LINKS */
        a {
            text-decoration: none;
            color: #1E293B;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 6px;
            font-size: inherit;
        }

        .icon {
            font-size: 16px;
            color: #D97706;
        }

        /* RESPONSIVE */
        @media (max-width: 900px) {
            .grid-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 500px) {
            .grid-container {
                grid-template-columns: 1fr;
            }
            .container-fluid {
                padding: 15px 10px;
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
            <h4 id="a">Designing dreams, constructing reality.</h4>
        </div>
    </div>

    <div class="container-fluid">
        <div class="main">
            <h2 id="emp_dash_id">Good day, Admin!</h2>

            <div class="grid-container">
                <!-- Card 1 -->
                <div class="card accent">
                    <a href="create_user_form.jsp">
                        <i class="fa-solid fa-user-plus icon"></i> Create User
                    </a>
                </div>
                <!-- Card 2 -->
                <div class="card">
                    <a href="display_users.jsp">
                        <i class="fa-solid fa-users icon"></i> Display Users
                    </a>
                </div>
                <!-- Card 3 -->
                <div class="card accent">
                    <a href="display_all_enquiry_admin.jsp">
                        <i class="fa-solid fa-clipboard-question icon"></i> All Enquiry
                    </a>
                </div>
                <!-- Card 4 -->
                <div class="card">
                    <a href="Display_follow_up_admin.jsp">
                        <i class="fa-solid fa-rotate-right icon"></i> All Follow Up
                    </a>
                </div>
                <!-- Card 5 -->
                <div class="card">
                    <a href="Display_lead_admin.jsp">
                        <i class="fa-solid fa-bullseye icon"></i> All Lead
                    </a>
                </div>
                <!-- Card 6 -->
         
                <!-- Card 7 -->
                <div class="card">
                    <a href="Display_client_payment_admin.jsp">
                        <i class="fa-solid fa-credit-card icon"></i> Client Payment
                    </a>
                </div>
                <!-- Card 8 -->
                <div class="card accent">
                    <a href="Display_vendor_payment_admin.jsp">
                        <i class="fa-solid fa-handshake icon"></i> Vendor Payment
                    </a>
                </div>
                <!-- Card 9 -->
                <div class="card accent">
                    <a href="Display_employee_payment_admin.jsp">
                        <i class="fa-solid fa-briefcase icon"></i> Emp Payment
                    </a>
                </div>
                <!-- Card 10 -->
                <div class="card">
                    <a href="Display_petty_cash_admin.jsp">
                        <i class="fa-solid fa-coins icon"></i> All Petty Cash
                    </a>
                </div>
                <!-- Card 11 -->
                <div class="card accent">
                    <a href="request_raised.jsp">
                        <i class="fa-solid fa-file-circle-exclamation icon"></i> Request Raised
                    </a>
                </div>
                <!-- Card 12 -->
                <div class="card">
                    <a href="DayBook.jsp">
                        <i class="fa-solid fa-book-open icon"></i> Day Book
                    </a>
                </div>
                <!-- Card 13 -->
                <div class="card">
                    <a href="notice_board.jsp">
                        <i class="fa-solid fa-thumbtack icon"></i> Notice Board
                    </a>
                </div>
               
            </div>
        </div>
    </div>

</body>
</html>
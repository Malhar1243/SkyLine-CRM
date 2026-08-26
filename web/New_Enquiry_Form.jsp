<!DOCTYPE html>
<html lang="en">
<head>
    <title>Skyline CRM - Enquiry Form</title>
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
            max-width: 900px;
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
            padding-bottom: 12px;
            border-bottom: 1px solid #E2E8F0;
            flex-shrink: 0;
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
            cursor: pointer;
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

        .btn-reset {
            background: #FFFFFF;
            color: #475569;
            border: 1px solid #CBD5E1;
        }

        .btn-reset:hover {
            background: #F8FAFC;
            border-color: #94A3B8;
            color: #1E293B;
        }

        .fa, .btn i {
            font-size: 12px;
            color: #F59E0B;
        }

        .btn-secondary i, .btn-reset i {
            color: #D97706;
        }

        /* FORM STYLING */
        .form-row {
            display: flex;
            gap: 16px;
            margin-bottom: 12px;
        }

        .form-group {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 5px;
            margin-bottom: 12px;
        }

        label {
            font-size: 12px;
            font-weight: 700;
            color: #1E293B;
            letter-spacing: 0.3px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        label i {
            color: #D97706;
            font-size: 11px;
        }

        .inputclass {
            width: 100%;
            padding: 8px 12px;
            border-radius: 6px;
            border: 1px solid #CBD5E1;
            background: #FFFFFF;
            color: #334155;
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 12px;
            transition: all 0.2s ease;
        }

        .inputclass:focus {
            outline: none;
            border-color: #F59E0B;
            box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
        }

        .inputclass::placeholder {
            color: #94A3B8;
            font-size: 11px;
        }

        .form-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
            justify-content: flex-end;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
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
                gap: 10px;
            }
            .btn-group {
                justify-content: center;
            }
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            .form-actions {
                flex-direction: column;
            }
            .form-actions .btn {
                width: 100%;
                justify-content: center;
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

    <div class="container-fluid">
        <div class="main">
            <div class="header-actions">
                <h2>
                    <i class="fa-solid fa-user-plus"></i> Add New Enquiry
                </h2>
                <div class="btn-group">
                    <a href="emp_dashboard.jsp" class="btn btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Go To Dashboard
                    </a>
                </div>
            </div>

            <form name="f1" method="post" action="addenquiry.jsp">
                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user"></i> First Name
                        </label>
                        <input type="text" name="fname" class="inputclass" placeholder="e.g. Snehal" required>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user"></i> Last Name
                        </label>
                        <input type="text" name="lname" class="inputclass" placeholder="e.g. Hajare" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-phone"></i> Phone Number
                        </label>
                        <input type="text" name="phone" class="inputclass" placeholder="+91 8767543210" required>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-envelope"></i> Email
                        </label>
                        <input type="email" name="email" class="inputclass" placeholder="name@gmail.com" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-indian-rupee-sign"></i> Min Budget
                        </label>
                        <input type="text" name="min_budget" class="inputclass" placeholder="40,00,000" required>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-indian-rupee-sign"></i> Max Budget
                        </label>
                        <input type="text" name="max_budget" class="inputclass" placeholder="75,00,000" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user-tie"></i> Handled By
                        </label>
                        <input type="text" name="handled_by" class="inputclass" placeholder="Agent Name" required>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="reset" class="btn btn-reset">
                        <i class="fa-solid fa-rotate-left"></i> Reset
                    </button>
                    <button type="submit" class="btn">
                        <i class="fa-solid fa-paper-plane"></i> Submit Enquiry
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
<html>
    <head>
        <title>Employee Payment Entry</title>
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

            /* CONTAINER CENTERED WITH CONTROLLED WIDTH */
            .container-fluid-custom {
                padding: 30px 20px;
                max-width: 900px;
                margin: auto;
                width: 100%;
                display: flex;
                flex-direction: column;
                justify-content: center;
                flex-grow: 1;
            }

            /* HEADER ROW WRAPPER FOR TITLE AND DASHBOARD BUTTON */
            .form-header-wrapper {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 18px;
                padding-bottom: 12px;
                border-bottom: 1px solid #E2E8F0;
                width: 100%;
            }

            .crmheading {
                margin: 0;
                padding: 0;
                border: none;
            }

            .crmheading h4 {
                margin: 0;
                font-size: 17px;
                font-weight: 800;
                color: #1E293B;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .crmheading i {
                color: #D97706;
                font-size: 16px;
            }

            /* DASHBOARD BACK BUTTON STYLING */
            .dashboard-btn {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                letter-spacing: 0.3px;
                padding: 7px 14px;
                border-radius: 6px;
                background: #001F3F;
                color: white;
                border: 1px solid #CBD5E1;
                cursor: pointer;
                transition: all 0.2s ease;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
                text-decoration: none !important;
            }

            .dashboard-btn:hover {
                background: #1E293B;
                color: #FFFFFF;
                border-color: #1E293B;
                box-shadow: 0 4px 12px rgba(30, 41, 59, 0.15);
            }

            .dashboard-btn:hover span {
                color: #F59E0B;
            }

            .dashboard-btn span {
                color: #D97706;
                font-size: 12px;
                transition: color 0.2s ease;
            }

            /* CONCISED WHITE CONTAINER */
            .form_color {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(4px);
                -webkit-backdrop-filter: blur(4px);
                border-radius: 10px;
                border: 1px solid #CBD5E1;
                box-shadow: 0 10px 25px rgba(15, 23, 42, 0.12);
                padding: 24px 28px !important;
                width: 100% !important;
                color: #334155;
            }

            /* FORM ROWS & GROUPS FOR SIDE-BY-SIDE ALIGNMENT */
            .form-row {
                display: flex;
                gap: 24px;
                margin-bottom: 12px;
            }

            .form-group {
                flex: 1;
                display: flex;
                align-items: center;
                gap: 12px;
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
                width: 140px;
                flex-shrink: 0;
                margin-bottom: 0;
            }

            label i {
                color: #D97706;
                font-size: 11px;
            }

            .form-control {
                flex: 1;
                height: 38px;
                border-radius: 6px;
                border: 1px solid #CBD5E1;
                background: #FFFFFF;
                color: #334155;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                padding: 8px 12px;
                transition: all 0.2s ease;
                width: 100%;
            }

            .form-control::placeholder {
                color: #94A3B8;
                font-size: 11px;
            }

            .form-control:focus {
                outline: none;
                border-color: #F59E0B;
                background: #FFFFFF;
                box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
                color: #334155;
            }

            /* SINGLE LINE RADIO OPTIONS CONTAINER */
            .mode-options {
                display: flex;
                gap: 6px;
                flex: 1;
                flex-wrap: nowrap;
            }

            .mode-option {
                position: relative;
                flex: 1;
                min-width: 0;
            }

            .mode-option input {
                position: absolute;
                opacity: 0;
            }

            .mode-option label {
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                padding: 8px 4px;
                margin: 0;
                border: 1px solid #CBD5E1;
                border-radius: 6px;
                background: #FFFFFF;
                color: #475569;
                cursor: pointer;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 11px;
                font-weight: 700;
                width: 100%;
                white-space: nowrap;
                transition: all 0.2s ease;
            }

            .mode-option label i {
                color: #D97706;
                margin-right: 4px;
                font-size: 11px;
            }

            .mode-option label:hover {
                background: #F8FAFC;
                border-color: #94A3B8;
                color: #1E293B;
            }

            .mode-option input:checked + label {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                border-color: #1E293B;
                color: #FFFFFF;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
            }

            .mode-option input:checked + label i {
                color: #F59E0B;
            }

            /* BUTTONS CONTAINER */
            .form-actions {
                display: flex;
                gap: 10px;
                margin-top: 20px;
                justify-content: flex-end;
            }

            .submit-btn,
            .reset-btn {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                letter-spacing: 0.3px;
                padding: 8px 16px;
                border-radius: 6px;
                border: 1px solid #1E293B;
                cursor: pointer;
                transition: all 0.2s ease;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
            }

            .submit-btn {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                color: #FFFFFF;
                border-color: #1E293B;
            }

            .submit-btn:hover {
                background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
                border-color: #F59E0B;
                color: #FFFFFF;
            }

            .reset-btn {
                background: #FFFFFF;
                color: #475569;
                border: 1px solid #CBD5E1;
            }

            .reset-btn:hover {
                background: #F8FAFC;
                border-color: #94A3B8;
                color: #1E293B;
            }

            .submit-btn i,
            .reset-btn i {
                font-size: 12px;
                color: #F59E0B;
            }

            .reset-btn i {
                color: #D97706;
            }

            /* RESPONSIVE DESIGN */
            @media (max-width: 768px) {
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
                    width: 100% !important;
                }
                .form-header-wrapper {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 12px;
                }
                .dashboard-btn {
                    width: 100%;
                    justify-content: center;
                }
                .form-row {
                    flex-direction: column;
                    gap: 0;
                }
                .form-group {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 5px;
                }
                label {
                    width: 100%;
                }
                .form-actions {
                    flex-direction: column;
                }
                .submit-btn, .reset-btn {
                    width: 100%;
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

        <div class="container-fluid-custom">
            <form name="f1" action="addEmployee.jsp" class="form_color">  
                <div class="form-header-wrapper">
                    <div class="crmheading">
                        <h4>
                            <i class="fa-solid fa-user-plus"></i>
                            Employee Payment Entry
                        </h4>
                    </div>
                    <a href="emp_dashboard.jsp" class="dashboard-btn">
                        Go To Dashboard <span class="fa fa-angle-double-right"></span>
                    </a>  
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-calendar-days"></i> PAYMENT DATE
                        </label>
                        <input type="text" name="payment_date" class="form-control" placeholder="DD/MM/YYYY" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user"></i> FIRST NAME
                        </label>
                        <input type="text" name="fname" class="form-control" placeholder="First Name" required>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user"></i> LAST NAME
                        </label>
                        <input type="text" name="lname" class="form-control" placeholder="Last Name" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-gears"></i> WAGES
                        </label>
                        <input type="text" name="wages" class="form-control" placeholder="Enter Wages" required>
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-calendar-check"></i> WORKING DAYS
                        </label>
                        <input type="text" name="working_days" class="form-control" placeholder="No. of days">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-indian-rupee-sign"></i> INCENTIVE
                        </label>
                        <input type="text" name="incentive" class="form-control" placeholder="Incentive Amount">
                    </div>
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-file-invoice-dollar"></i> TOTAL PAYMENT
                        </label>
                        <input type="text" name="total_payment" class="form-control" placeholder="Total Amount">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-credit-card"></i> PAYMENT MODE
                        </label>
                        <div class="mode-options">
                            <div class="mode-option">
                                <input type="radio" id="upi" name="mode" value="UPI" required>
                                <label for="upi">
                                    <i class="fa-solid fa-qrcode"></i> UPI
                                </label>
                            </div>

                            <div class="mode-option">
                                <input type="radio" id="net_banking" name="mode" value="Net Banking">
                                <label for="net_banking">
                                    <i class="fa-solid fa-building-columns"></i> Net Banking
                                </label>
                            </div>

                            <div class="mode-option">
                                <input type="radio" id="cheque" name="mode" value="Cheque">
                                <label for="cheque">
                                    <i class="fa-solid fa-money-check"></i> Cheque
                                </label>
                            </div>

                            <div class="mode-option">
                                <input type="radio" id="cash" name="mode" value="Cash">
                                <label for="cash">
                                    <i class="fa-solid fa-money-bill-wave"></i> Cash
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>
                            <i class="fa-solid fa-user-check"></i> PAYMENT ENTRY BY
                        </label>
                        <input type="text" name="payment_by" class="form-control" placeholder="Agent Name">
                    </div>
                </div>

                <div class="form-actions">
                    <button type="reset" class="reset-btn">
                        <i class="fa-solid fa-rotate-left"></i> Reset
                    </button>
                    <button type="submit" class="submit-btn">
                        <i class="fa-solid fa-paper-plane"></i> Submit 
                    </button>
                </div>
            </form>   
        </div>
    </body>
</html>
<html>
    <head>
        <title>Vendor Payment Entry</title>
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
                padding: 20px 20px 30px 20px;
                max-width: 900px;
                margin: auto;
                width: 100%;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                flex-grow: 1;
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
                width: 80% !important;
                color: #334155;
            }

            /* HEADER WITHIN FORM - ALIGNED ROW WITH BOLD LINE */
            .crmheading {
                margin: 0 0 15px 0;
                padding: 0 0 12px 0;
                border-bottom: 3px solid #CBD5E1; /* Made bolder here */
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 12px;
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

            /* LABELS & INPUTS */
            label {
                font-size: 12px;
                font-weight: 700;
                color: #1E293B;
                letter-spacing: 0.3px;
                margin-bottom: 5px;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            label i {
                color: #D97706;
                font-size: 11px;
            }

            .form-control {
                height: 38px;
                border-radius: 6px;
                border: 1px solid #CBD5E1;
                background: #FFFFFF;
                color: #334155;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                padding: 8px 12px;
                transition: all 0.2s ease;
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

            .form-group {
                margin-bottom: 12px;
            }

            /* SINGLE LINE RADIO OPTIONS CONTAINER */
            .mode-options {
                display: flex;
                gap: 6px;
                margin-top: 4px;
                margin-bottom: 12px;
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

            /* BUTTONS */
            .submit-btn,
            .reset-btn {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                letter-spacing: 0.3px;
                width: 100%;
                padding: 7px 14px;
                border-radius: 6px;
                border: 1px solid #1E293B;
                cursor: pointer;
                transition: all 0.2s ease;
                display: flex;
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

            /* DASHBOARD BUTTON */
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
                text-decoration: none !important;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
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
                    width: 95% !important;
                }
                .mode-options {
                    overflow-x: auto;
                    padding-bottom: 4px;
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
            <form name="f1" action="addVendor.jsp" class="form_color">  
                <div class="crmheading">
                    <h4>
                        <i class="fa-solid fa-user-plus"></i>
                        Vendor Payment Entry
                    </h4>
                    
                    <a href="emp_dashboard.jsp" class="dashboard-btn">
                        Go To Dashboard <span class="fa fa-angle-double-right"></span>
                    </a>  
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-user"></i>
                            VENDOR NAME
                        </label>
                        <input type="text" name="vname" class="form-control" placeholder="Enter vendor name">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-building"></i>
                            VENDOR COMPANY
                        </label>
                        <input type="text" name="v_company" class="form-control" placeholder="Enter company name">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-gears"></i>
                            VENDOR SERVICE
                        </label>
                        <input type="text" name="v_service" class="form-control" placeholder="Enter service provided" required>
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-indian-rupee-sign"></i>
                            VENDOR PAYMENT
                        </label>
                        <input type="text" name="v_payment" class="form-control" placeholder="Enter payment amount">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-user-check"></i>
                            PAYMENT BY
                        </label>
                        <input type="text" name="payment_by" class="form-control" placeholder="Enter processed by">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-credit-card"></i>
                            PAYMENT MODE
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

                <div class="row form-group mt-4">
                    <div class="col-sm-6 mb-2 mb-sm-0">
                        <button type="submit" class="submit-btn">
                            <i class="fa-solid fa-paper-plane"></i> Submit 
                        </button>
                    </div>

                    <div class="col-sm-6">
                        <button type="reset" class="reset-btn">
                            <i class="fa-solid fa-rotate-left"></i> Reset
                        </button>
                    </div>
                </div>
            </form>   
        </div>
    </body>
</html>
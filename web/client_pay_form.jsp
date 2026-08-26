<html>
    <head>
        <title>Client Payment Entry</title>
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
                background: linear-gradient(rgba(255, 255, 255, 0.4), rgba(241, 245, 249, 0.6)), 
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
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
                border-bottom: 3px solid #F59E0B;
            }

            #brandname h1 {
                margin: 0;
                font-size: 20px;
                font-weight: 800;
                letter-spacing: 0.5px;
            }

            #a {
                margin: 0;
                font-style: italic;
                font-size: 13px;
                font-weight: 600;
                color: #94A3B8;
            }

            /* CONTAINER WITH MORE BREATHING ROOM */
            .container-fluid-custom {
                padding: 40px 20px;
                max-width: 850px;
                margin: 0 auto;
                width: 100%;
                display: flex;
                flex-direction: column;
                align-items: center;
            }

            /* SPACIOUS WHITE CONTAINER */
            .form_color {
                background: rgba(255, 255, 255, 0.98);
                backdrop-filter: blur(8px);
                border-radius: 14px;
                border: 1px solid #E2E8F0;
                box-shadow: 0 15px 35px rgba(15, 23, 42, 0.08);
                padding: 36px 40px !important;
                width: 80% !important;
            }

            /* HEADER WITHIN FORM - ALIGNED ROW */
            .crmheading {
                margin: 0 0 24px 0;
                padding: 0 0 16px 0;
                border-bottom: 2px solid #F1F5F9;
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 12px;
            }

            .crmheading h4 {
                margin: 0;
                font-size: 20px;
                font-weight: 800;
                color: #1E293B;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .crmheading i {
                color: #D97706;
                font-size: 18px;
            }

            /* LABELS & INPUTS */
            label {
                font-size: 12px;
                font-weight: 700;
                color: #475569;
                letter-spacing: 0.5px;
                margin-bottom: 8px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            label i {
                color: #D97706;
                font-size: 12px;
            }

            .form-control {
                height: 46px;
                border-radius: 8px;
                border: 1px solid #CBD5E1;
                background: #FFFFFF;
                color: #334155;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 14px;
                padding: 10px 16px;
                transition: all 0.2s ease;
            }

            .form-control::placeholder {
                color: #94A3B8;
                font-size: 13px;
            }

            .form-control:focus {
                outline: none;
                border-color: #F59E0B;
                background: #FFFFFF;
                box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.12);
                color: #334155;
            }

            .form-group {
                margin-bottom: 20px;
            }

            /* RADIO / PILL OPTIONS CONTAINER */
            .property-options {
                display: flex;
                gap: 12px;
                margin-top: 6px;
                flex-wrap: wrap;
            }

            .property-option {
                position: relative;
                flex: 1;
                min-width: 130px;
            }

            .property-option input {
                position: absolute;
                opacity: 0;
            }

            .property-option label {
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                padding: 12px 16px;
                margin: 0;
                border: 1px solid #CBD5E1;
                border-radius: 8px;
                background: #FFFFFF;
                color: #475569;
                cursor: pointer;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 13px;
                font-weight: 700;
                transition: all 0.2s ease;
            }

            .property-option label i {
                color: #D97706;
                margin-right: 8px;
                font-size: 13px;
            }

            .property-option label:hover {
                background: #F8FAFC;
                border-color: #94A3B8;
                color: #1E293B;
            }

            .property-option input:checked + label {
                background: #1E293B;
                border-color: #1E293B;
                color: #FFFFFF;
                box-shadow: 0 4px 12px rgba(30, 41, 59, 0.15);
            }

            .property-option input:checked + label i {
                color: #F59E0B;
            }

            /* BUTTONS */
            .submit-btn,
            .reset-btn {
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 14px;
                font-weight: 700;
                letter-spacing: 0.3px;
                width: 100%;
                padding: 12px 20px;
                border-radius: 8px;
                cursor: pointer;
                transition: all 0.2s ease;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
            }

            .submit-btn {
                background: #1E293B;
                color: #FFFFFF;
                border: 1px solid #1E293B;
            }

            .submit-btn:hover {
                background: #334155;
                border-color: #334155;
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
                font-size: 13px;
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
                    padding: 20px 15px;
                }
                .form_color {
                    padding: 24px 20px !important;
                }
                #brandname {
                    padding: 12px 20px;
                    flex-direction: column;
                    gap: 4px;
                    text-align: center;
                }
                .property-options {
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
                <h4 id="a">Built to last generations..</h4>
            </div>
        </div>

        <div class="container-fluid-custom">
            <form name="f1" action="addClient.jsp" class="form_color">  
                <div class="crmheading">
                    <h4>
                        <i class="fa-solid fa-user-plus"></i>
                        Client Payment Entry
                    </h4>
                    
                    <a href="emp_dashboard.jsp" class="dashboard-btn">
                        Go To Dashboard <span class="fa fa-angle-double-right"></span>
                    </a>  
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-user"></i>
                            CLIENT NAME
                        </label>
                        <input type="text" name="cname" class="form-control" placeholder="Enter client full name">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-phone"></i>
                            CLIENT PHONE NO
                        </label>
                        <input type="text" name="phoneno" class="form-control" placeholder="Enter phone number">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-envelope"></i>
                            CLIENT EMAIL ID
                        </label>
                        <input type="email" name="email" class="form-control" placeholder="name@gmail.com" required>
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-indian-rupee-sign"></i>
                            PAYMENT
                        </label>
                        <input type="text" name="payment" class="form-control" placeholder="Enter payment amount">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-credit-card"></i>
                            PAYMENT BY
                        </label>
                        <input type="text" name="payment_by" class="form-control" placeholder="e.g., UPI, Bank Transfer, Cash">
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-12">
                        <label>
                            <i class="fa-solid fa-building"></i>
                            Property Type
                        </label>
                        <div class="property-options">
                            <div class="property-option">
                                <input type="radio" id="bhk1" name="property" value="1-BHK" required>
                                <label for="bhk1">
                                    <i class="fa-solid fa-house"></i> 1-BHK Flat
                                </label>
                            </div>

                            <div class="property-option">
                                <input type="radio" id="bhk2" name="property" value="2-BHK">
                                <label for="bhk2">
                                    <i class="fa-solid fa-house"></i> 2-BHK Flat
                                </label>
                            </div>

                            <div class="property-option">
                                <input type="radio" id="bhk3" name="property" value="3-BHK">
                                <label for="bhk3">
                                    <i class="fa-solid fa-house"></i> 3-BHK Flat
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row form-group mt-4 pt-2">
                    <div class="col-sm-6 mb-3 mb-sm-0">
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
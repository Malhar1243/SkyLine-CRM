<!DOCTYPE html>
<html lang="en">
    <head>
        <title>New Enquiry</title>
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

            /* NAVIGATION BUTTONS BAR */
            .nav-actions {
                max-width: 900px;
                width: 100%;
                margin: 20px auto 0 auto;
                padding: 0 20px;
                display: flex;
                gap: 10px;
            }

            .nav-actions .btn {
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

            .nav-actions .btn:hover {
                background: linear-gradient(135deg, #334155 0%, #1E293B 100%);
                border-color: #F59E0B;
                color: #FFFFFF;
            }

            .nav-actions .btn i {
                font-size: 12px;
                color: #F59E0B;
            }

            /* CONTAINER CENTERED WITH CONTROLLED WIDTH */
            .container-fluid-custom {
                padding: 20px 20px 30px 20px;
                max-width: 900px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
                display: flex;
                flex-direction: column;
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

            /* HEADER WITHIN FORM */
            .crmheading {
                margin: 0 0 15px 0;
                padding: 0 0 12px 0;
                border-bottom: 1px solid #E2E8F0;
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

            .section-title {
                font-size: 12px;
                color: #D97706;
                letter-spacing: 0.5px;
                text-transform: uppercase;
                margin-bottom: 12px;
                margin-top: 5px;
                font-weight: 700;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .section-title i {
                color: #D97706;
                font-size: 11px;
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

            /* RADIO / PILL OPTIONS CONTAINER */
            .property-options {
                display: flex;
                gap: 10px;
                margin-top: 4px;
                margin-bottom: 12px;
                flex-wrap: wrap;
            }

            .property-option {
                position: relative;
                flex: 1;
                min-width: 120px;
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
                padding: 8px 12px;
                margin: 0;
                border: 1px solid #CBD5E1;
                border-radius: 6px;
                background: #FFFFFF;
                color: #475569;
                cursor: pointer;
                font-family: 'Plus Jakarta Sans', sans-serif;
                font-size: 12px;
                font-weight: 700;
                transition: all 0.2s ease;
            }

            .property-option label i {
                color: #D97706;
                margin-right: 6px;
                font-size: 11px;
            }

            .property-option label:hover {
                background: #F8FAFC;
                border-color: #94A3B8;
                color: #1E293B;
            }

            .property-option input:checked + label {
                background: linear-gradient(135deg, #1E293B 0%, #0F172A 100%);
                border-color: #1E293B;
                color: #FFFFFF;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
            }

            .property-option input:checked + label i {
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
                .nav-actions {
                    padding: 0 10px;
                    flex-direction: column;
                }
                .nav-actions .btn {
                    width: 100%;
                    justify-content: center;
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

        <div class="nav-actions">
            <a href="admin_dashboard.jsp" class="btn">
                <span class="fa fa-angle-double-left"></span> Go To Admin Dashboard
            </a>
            <a href="display_all_enquiry.jsp" class="btn">
                <span class="fa fa-users"></span> Display All Enquiry
            </a>
        </div>

        <div class="container-fluid-custom">
            <form name="f1" action="addenquiry.jsp" class="form_color">  
                <div class="crmheading">
                    <h4>
                        <i class="fa-solid fa-user-plus"></i>
                        Create CRM User
                    </h4>
                </div>

                <div class="section-title">
                    <i class="fa-solid fa-id-card"></i>
                    User Information
                </div>

                <div class="row form-group">
                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-user"></i>
                            FIRST NAME
                        </label>
                        <input type="text" name="fname" class="form-control" placeholder="e.g. Snehal" required>
                    </div>

                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-user"></i>
                            LAST NAME
                        </label>
                        <input type="text" name="lname" class="form-control" placeholder="e.g. Hajare" required>
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-envelope"></i>
                            Email 
                        </label>
                        <input type="email" name="email" class="form-control" placeholder="name@gmail.com" required>
                    </div>

                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-phone"></i>
                            Phone No
                        </label>
                        <input type="tel" name="phone_no" class="form-control" placeholder="+91 8790776543" required>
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

                <div class="row form-group">
                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-arrow-up"></i>
                            Maximum Budget
                        </label>
                        <input type="text" name="max_budget" class="form-control" placeholder="&#8377;70,00,000" required>
                    </div>

                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-arrow-down"></i>
                            Minimum Budget
                        </label>
                        <input type="text" name="min_budget" class="form-control" placeholder="&#8377;40,00,000" required>
                    </div>
                </div>

                <label>
                    <i class="fa-solid fa-user-check"></i>
                    Select Status
                </label>
                <div class="property-options">
                    <div class="property-option">
                        <input type="radio" id="lead" name="status" value="Lead" required>
                        <label for="lead">
                            <i class="fa-solid fa-user-plus"></i> Lead
                        </label>
                    </div>

                    <div class="property-option">
                        <input type="radio" id="followup" name="status" value="Follow Up">
                        <label for="followup">
                            <i class="fa-solid fa-clock"></i> Follow Up
                        </label>
                    </div>

                    <div class="property-option">
                        <input type="radio" id="notinterested" name="status" value="Not Interested">
                        <label for="notinterested">
                            <i class="fa-solid fa-user-xmark"></i> Not Interested
                        </label>
                    </div>
                </div>

                <div class="row form-group mt-4">
                    <div class="col-sm-6 mb-2 mb-sm-0">
                        <button type="submit" class="submit-btn">
                            <i class="fa-solid fa-paper-plane"></i> Submit Enquiry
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
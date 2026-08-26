<!DOCTYPE html>
<html>
    <head>
        <title>Create User | Skyline CRM</title>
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
                max-width: 900px;
                width: 100%;
                margin: 20px auto 0 auto;
                padding: 0 40px;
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

            /* CONTAINER & FROSTED GLASS FORM CONTAINER */
            .container-fluid-custom {
                padding: 20px 40px 40px 40px;
                max-width: 900px;
                margin: 0 auto;
                width: 100%;
                flex-grow: 1;
                display: flex;
                flex-direction: column;
            }

            .form_color {
                background: rgba(28, 38, 43, 0.9);
                backdrop-filter: blur(12px);
                -webkit-backdrop-filter: blur(12px);
                border-radius: 14px;
                border: 1px solid rgba(20, 184, 166, 0.3);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
                padding: 30px 35px !important;
                width: 100% !important;
                color: #F8FAFC;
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

            /* HEADER WITHIN FORM */
            .crmheading {
                margin: 0 0 15px 0;
                padding: 0;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                padding-bottom: 15px;
            }

            .crmheading h4 {
                margin: 0;
                font-family: 'Montserrat', sans-serif;
                font-size: 20px;
                font-weight: 800;
                color: #FFFFFF;
                letter-spacing: 0.5px;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .crmheading i {
                color: #5EEAD4;
                font-size: 18px;
            }

            .section-title {
                font-family: 'Montserrat', sans-serif;
                font-size: 13px;
                color: #5EEAD4;
                letter-spacing: 1px;
                text-transform: uppercase;
                margin-bottom: 15px;
                margin-top: 10px;
                font-weight: 700;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .section-title i {
                color: #99F6E4;
                font-size: 13px;
            }

            /* LABELS & INPUTS */
            label {
                font-family: 'Montserrat', sans-serif;
                text-align: left;
                font-size: 13px;
                font-weight: 700;
                color: #5EEAD4;
                letter-spacing: 0.5px;
                margin-bottom: 6px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            label i {
                color: #99F6E4;
                font-size: 13px;
            }

            .form-control {
                height: 42px;
                border-radius: 8px;
                border: 1px solid rgba(255, 255, 255, 0.1);
                background: rgba(18, 24, 27, 0.8);
                color: #F8FAFC;
                transition: all 0.2s ease;
                font-family: 'Poppins', sans-serif;
                font-size: 13px;
            }

            .form-control::placeholder {
                color: #64748B;
                font-size: 12px;
            }

            .form-control:focus {
                outline: none;
                border-color: #14B8A6;
                background: rgba(18, 24, 27, 0.95);
                box-shadow: 0 0 0 3px rgba(20, 184, 166, 0.2);
                color: #F8FAFC;
            }

            .form-group {
                margin-bottom: 15px;
            }

            /* BUTTONS */
            .create-btn,
            .reset-btn {
                font-family: 'Montserrat', sans-serif;
                font-size: 13px;
                font-weight: 600;
                letter-spacing: 0.3px;
                width: 100%;
                padding: 10px 16px;
                border-radius: 8px;
                border: none;
                color: white;
                cursor: pointer;
                transition: all 0.2s ease;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
            }

            .create-btn {
                background: linear-gradient(135deg, #14B8A6 0%, #0D9488 100%);
                box-shadow: 0 4px 12px rgba(20, 184, 166, 0.25);
            }

            .create-btn:hover {
                background: linear-gradient(135deg, #0D9488 0%, #0F766E 100%);
                transform: translateY(-1px);
                box-shadow: 0 6px 16px rgba(20, 184, 166, 0.35);
            }

            .reset-btn {
                background: linear-gradient(135deg, #334155 100%, #1E293B 0%);
                border: 1px solid rgba(255, 255, 255, 0.1);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            }

            .reset-btn:hover {
                background: linear-gradient(135deg, #475569 100%, #334155 0%);
                transform: translateY(-1px);
            }

            .create-btn i,
            .reset-btn i {
                font-size: 13px;
                color: #99F6E4;
            }

            .reset-btn i {
                color: #94A3B8;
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
            }
        </style>
    </head>
    <body>

        <div class="brand-header">
            <div>
                <h1>Skyline CRM</h1>
            </div>
            <div>
                <p>Turning blueprints into reality.</p>
            </div>
        </div>

        <div class="nav-actions">
            <a href="admin_dashboard.jsp" class="btn">
                <span class="fa fa-th-large"></span> Go To Admin Dashboard
            </a>
            <a href="display_users.jsp" class="btn">
                <span class="fa fa-users"></span> Display Registered CRM User
            </a>
        </div>

        <div class="container-fluid-custom">
            <form name="f1" action="adduser.jsp" class="form_color">  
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
                            EMAIL ID
                        </label>
                        <input type="email" name="email" class="form-control" placeholder="name@gmail.com" required>
                    </div>

                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-phone"></i>
                            PHONE NO
                        </label>
                        <input type="tel" name="phone_no" class="form-control" placeholder="+91 8790776543" required>
                    </div>
                </div>

                <div class="row form-group">
                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-user-tag"></i>
                            USERNAME
                        </label>
                        <input type="text" name="uname" class="form-control" placeholder="e.g. snehal" required>
                    </div>

                    <div class="col-sm-6">
                        <label>
                            <i class="fa-solid fa-lock"></i>
                            PASSWORD
                        </label>
                        <input type="password" name="pass" class="form-control" placeholder="e.g. snehal@123" required>
                    </div>
                </div>

                <div class="row form-group mt-4">
                    <div class="col-sm-6 mb-2 mb-sm-0">
                        <button type="submit" class="create-btn">
                            <i class="fa-solid fa-user-plus"></i> Create User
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
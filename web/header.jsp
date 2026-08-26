<html>
    <head>
        <title>Admin Dashboard</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.slim.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

        <style>



            .abc:hover {
                background: linear-gradient(135deg, #5BC0EB, #8DD8F7);
                color: #08243D;
                transform: translateY(-8px) scale(1.05);
                box-shadow: 0 12px 25px rgba(11, 45, 77, 0.3);
            }

            .xyz:hover {
                background: linear-gradient(135deg, #08243D, #0B2D4D);
                color: #FFFFFF;
                transform: translateY(-8px) scale(1.05);
                box-shadow: 0 12px 25px rgba(11, 45, 77, 0.3);
            }

             #brandname {
                background: linear-gradient(135deg, #38452A, #4A573B);
                color: #F4F1EA;
                padding: 12px 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
                flex-shrink: 0;
            }

            #brandname h1 {
                margin: 0;
                font-size: 20px;
                font-weight: 700;
            }
            
              #a {
                margin: 0;
                font-style: italic;
                font-size: 13px;
                font-weight: 400;
                color: #C2C9B4;
                text-decoration: none;
            }

            .main{

                padding: 50px 5px;
            }

            .row{
                margin-top: 15px;
                text-align: left;

            }

            .abc{
                background: linear-gradient(135deg, #0B2D4D, #164F75);
                color: #FFFFFF;
                padding: 25px 5px;
                width: 15%;
                display: inline-block;
                text-align: center;
                font-size: 20px;
                border-radius:5px;
                box-shadow:0 8px 20px rgba(0,0,0,.3);
                font-weight:bold;
            }

            .xyz{
                background: linear-gradient(135deg, #5BC0EB, #8DD8F7);
                color: #08243D;
                padding: 25px 5px;
                width: 15%;
                display: inline-block;
                text-align: center;
                font-size: 20px;
                border-radius:5px;
                box-shadow:0 8px 20px rgba(0,0,0,.3);
                font-weight:bold;
            }

        </style>
    </head>


    <body>
         <div id="brandname">
            <div>
                <h1>Skyline CRM</h1>
            </div>
            <div>
                <h4 id="a">Smart Management. Strong Construction.</h4>
            </div>
        </div>


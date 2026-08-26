<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>

<%
/* =========================================================
   SKYLINE CRM - DAY BOOK
   DATABASE: skyline_db
   ========================================================= */

double clientPayment = 0.0;
double employeePayment = 0.0;
double pettyCash = 0.0;
double vendorPayment = 0.0;

double totalIncome = 0.0;
double totalExpense = 0.0;
double netBalance = 0.0;

Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    /* =====================================================
       DATABASE CONNECTION
       ===================================================== */

    Class.forName("com.mysql.jdbc.Driver");

    conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/skyline_db",
        "root",
        ""
    );


    /* =====================================================
       1. TOTAL CLIENT PAYMENT
       Table: client_pay
       Column: C_PAYMENT
       ===================================================== */

    ps = conn.prepareStatement(
        "SELECT COALESCE(SUM(C_PAYMENT),0) AS total " +
        "FROM client_pay"
    );

    rs = ps.executeQuery();

    if (rs.next()) {
        clientPayment = rs.getDouble("total");
    }

    rs.close();
    ps.close();


    /* =====================================================
       2. TOTAL EMPLOYEE PAYMENT
       Table: employee_pay
       Column: TOTAL_PAYMENT
       ===================================================== */

    ps = conn.prepareStatement(
        "SELECT COALESCE(SUM(TOTAL_PAYMENT),0) AS total " +
        "FROM employee_pay"
    );

    rs = ps.executeQuery();

    if (rs.next()) {
        employeePayment = rs.getDouble("total");
    }

    rs.close();
    ps.close();


    /* =====================================================
       3. TOTAL PETTY CASH
       Table: petty_cash
       Column: BILL_AMOUNT
       ===================================================== */

    ps = conn.prepareStatement(
        "SELECT COALESCE(SUM(BILL_AMOUNT),0) AS total " +
        "FROM petty_cash"
    );

    rs = ps.executeQuery();

    if (rs.next()) {
        pettyCash = rs.getDouble("total");
    }

    rs.close();
    ps.close();


    /* =====================================================
       4. TOTAL VENDOR PAYMENT
       Table: vendor_pay
       Column: V_PAYMENT
       ===================================================== */

    ps = conn.prepareStatement(
        "SELECT COALESCE(SUM(V_PAYMENT),0) AS total " +
        "FROM vendor_pay"
    );

    rs = ps.executeQuery();

    if (rs.next()) {
        vendorPayment = rs.getDouble("total");
    }

    rs.close();
    ps.close();


    /* =====================================================
       FINANCIAL CALCULATIONS
       ===================================================== */

    // Client Payment = Income
    totalIncome = clientPayment;

    // Employee + Vendor + Petty Cash = Expense
    totalExpense =
            employeePayment
            + vendorPayment
            + pettyCash;

    // Net Balance
    netBalance =
            totalIncome
            - totalExpense;


} catch (Exception e) {

    out.println(
        "<div style='background:#fee2e2;color:#991b1b;" +
        "padding:15px;margin:20px;border-radius:8px;'>" +
        "<strong>Database Error:</strong> " +
        e.getMessage() +
        "</div>"
    );

} finally {

    try {
        if (rs != null) rs.close();
    } catch (Exception e) {}

    try {
        if (ps != null) ps.close();
    } catch (Exception e) {}

    try {
        if (conn != null) conn.close();
    } catch (Exception e) {}

}


/* =========================================================
   INDIAN CURRENCY FORMAT
   ========================================================= */

NumberFormat currency =
    NumberFormat.getCurrencyInstance(
        new Locale("en", "IN")
    );

%>


<!DOCTYPE html>

<html lang="en">

<head>

    <title>Skyline CRM - Day Book</title>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">


    <!-- GOOGLE FONT -->

    <link
        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
        rel="stylesheet">


    <!-- FONT AWESOME -->

    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">


<style>

/* =========================================================
   GLOBAL
========================================================= */

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}


body {

    background:

        linear-gradient(
            rgba(241,245,249,.94),
            rgba(241,245,249,.96)
        ),

        url("https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1920&q=80");

    background-size: cover;

    background-position: center;

    background-attachment: fixed;

    font-family:
        'Plus Jakarta Sans',
        sans-serif;

    color: #334155;

    min-height: 100vh;
}


/* =========================================================
   BRAND HEADER
========================================================= */

#brandname {

    background:
        linear-gradient(
            135deg,
            #1E293B 0%,
            #0F172A 100%
        );

    color: #FFFFFF;

    padding: 13px 30px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    box-shadow:
        0 3px 12px rgba(0,0,0,.15);

    border-bottom:
        3px solid #F59E0B;
}


#brandname h1 {

    font-size: 20px;

    font-weight: 800;

    letter-spacing: .5px;
}


#brandname h1 i {

    color: #F59E0B;

    margin-right: 7px;
}


#a {

    margin: 0;

    font-style: italic;

    font-size: 11px;

    font-weight: 600;

    color: #94A3B8;
}


/* =========================================================
   MAIN CONTAINER
========================================================= */

.container {

    width: 94%;

    max-width: 1250px;

    margin: 30px auto 50px;
}


/* =========================================================
   PAGE HEADER
========================================================= */

.page-header {

    background:
        rgba(255,255,255,.97);

    border:
        1px solid #E2E8F0;

    border-radius: 12px;

    padding: 20px 25px;

    margin-bottom: 20px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    box-shadow:
        0 5px 20px rgba(15,23,42,.06);
}


.page-title {

    display: flex;

    align-items: center;

    gap: 12px;
}


.page-title-icon {

    width: 44px;

    height: 44px;

    border-radius: 10px;

    background: #FFF7ED;

    color: #D97706;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 18px;
}


.page-title h2 {

    color: #0F172A;

    font-size: 20px;

    font-weight: 800;
}


.page-title p {

    color: #64748B;

    font-size: 10px;

    margin-top: 4px;
}


.dashboard-btn {

    background:
        linear-gradient(
            135deg,
            #1E293B,
            #0F172A
        );

    color: #FFFFFF;

    padding: 9px 15px;

    border-radius: 7px;

    text-decoration: none;

    font-size: 11px;

    font-weight: 700;

    display: inline-flex;

    align-items: center;

    gap: 7px;

    transition: .2s;
}


.dashboard-btn:hover {

    background: #F59E0B;

    color: #0F172A;
}


/* =========================================================
   KPI GRID
========================================================= */

.kpi-grid {

    display: grid;

    grid-template-columns:
        repeat(4,1fr);

    gap: 18px;

    margin-bottom: 20px;
}


/* =========================================================
   KPI CARD
========================================================= */

.kpi-card {

    background: #FFFFFF;

    border:
        1px solid #E2E8F0;

    border-radius: 12px;

    padding: 20px;

    box-shadow:
        0 5px 18px rgba(15,23,42,.06);

    transition:
        transform .25s,
        box-shadow .25s;
}


.kpi-card:hover {

    transform:
        translateY(-4px);

    box-shadow:
        0 10px 28px rgba(15,23,42,.10);
}


.kpi-icon {

    width: 44px;

    height: 44px;

    border-radius: 10px;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 17px;
}


/* CLIENT */

.client-icon {

    background: #FFF7ED;

    color: #EA580C;
}


/* EMPLOYEE */

.employee-icon {

    background: #EFF6FF;

    color: #2563EB;
}


/* VENDOR */

.vendor-icon {

    background: #F5F3FF;

    color: #7C3AED;
}


/* PETTY CASH */

.petty-icon {

    background: #FEF2F2;

    color: #DC2626;
}


.kpi-title {

    margin-top: 16px;

    color: #64748B;

    font-size: 10px;

    font-weight: 800;

    letter-spacing: .3px;
}


.kpi-value {

    margin-top: 6px;

    color: #0F172A;

    font-size: 21px;

    font-weight: 800;
}


.kpi-description {

    margin-top: 6px;

    color: #94A3B8;

    font-size: 9px;
}


/* =========================================================
   SUMMARY GRID
========================================================= */

.summary-grid {

    display: grid;

    grid-template-columns:
        repeat(3,1fr);

    gap: 18px;

    margin-bottom: 20px;
}


.summary-card {

    background: #FFFFFF;

    border:
        1px solid #E2E8F0;

    border-radius: 12px;

    padding: 20px;

    box-shadow:
        0 5px 18px rgba(15,23,42,.06);
}


.summary-card.income {

    border-left:
        5px solid #16A34A;
}


.summary-card.expense {

    border-left:
        5px solid #DC2626;
}


.summary-card.balance {

    border-left:
        5px solid #F59E0B;
}


.summary-title {

    color: #64748B;

    font-size: 10px;

    font-weight: 800;

    letter-spacing: .3px;
}


.summary-value {

    margin-top: 7px;

    color: #0F172A;

    font-size: 24px;

    font-weight: 800;
}


/* =========================================================
   DAY BOOK TABLE
========================================================= */

.daybook {

    background: #FFFFFF;

    border:
        1px solid #E2E8F0;

    border-radius: 12px;

    overflow: hidden;

    box-shadow:
        0 5px 18px rgba(15,23,42,.06);
}


.daybook-header {

    padding: 18px 22px;

    border-bottom:
        1px solid #E2E8F0;

    display: flex;

    justify-content: space-between;

    align-items: center;
}


.daybook-header h3 {

    color: #0F172A;

    font-size: 15px;

    font-weight: 800;
}


.daybook-header h3 i {

    color: #F59E0B;

    margin-right: 7px;
}


.daybook-header span {

    font-size: 10px;

    color: #64748B;
}


.table-wrapper {

    width: 100%;

    overflow-x: auto;
}


table {

    width: 100%;

    border-collapse: collapse;
}


thead {

    background: #F8FAFC;
}


th {

    padding: 13px 18px;

    text-align: left;

    color: #64748B;

    font-size: 9px;

    font-weight: 800;

    text-transform: uppercase;

    letter-spacing: .4px;
}


td {

    padding: 15px 18px;

    border-top:
        1px solid #F1F5F9;

    color: #334155;

    font-size: 11px;
}


td strong {

    color: #1E293B;
}


.income {

    color: #16A34A;

    font-weight: 800;
}


.expense {

    color: #DC2626;

    font-weight: 800;
}


.amount {

    color: #0F172A;

    font-size: 12px;

    font-weight: 800;
}


/* =========================================================
   TOTAL ROW
========================================================= */

.total-row {

    background: #F8FAFC;
}


.total-row td {

    font-weight: 800;

    color: #0F172A;
}


/* =========================================================
   RESPONSIVE
========================================================= */

@media(max-width:1000px) {

    .kpi-grid {

        grid-template-columns:
            repeat(2,1fr);
    }

    .summary-grid {

        grid-template-columns:
            1fr;
    }
}


@media(max-width:600px) {

    #brandname {

        flex-direction: column;

        gap: 5px;

        text-align: center;

        padding: 12px 15px;
    }


    .container {

        width: 94%;

        margin-top: 15px;
    }


    .page-header {

        flex-direction: column;

        align-items: flex-start;

        gap: 15px;
    }


    .kpi-grid {

        grid-template-columns:
            1fr;
    }


    .dashboard-btn {

        width: 100%;

        justify-content: center;
    }


    .daybook-header {

        flex-direction: column;

        align-items: flex-start;

        gap: 5px;
    }
}

</style>

</head>


<body>


<!-- ======================================================
     SKYLINE CRM HEADER
======================================================= -->

<div id="brandname">

    <div>

        <h1>

            <i class="fa-solid fa-chart-line"></i>

            Skyline CRM

        </h1>

    </div>


    <div>

        <h4 id="a">

            Built to last generations..

        </h4>

    </div>

</div>



<!-- ======================================================
     MAIN CONTAINER
======================================================= -->

<div class="container">


    <!-- ==================================================
         PAGE HEADER
    =================================================== -->

    <div class="page-header">


        <div class="page-title">


            <div class="page-title-icon">

                <i class="fa-solid fa-book-open"></i>

            </div>


            <div>

                <h2>
                    Day Book
                </h2>

                <p>
                    Financial income and expense overview
                </p>

            </div>


        </div>


        <a
            href="dashboard.jsp"
            class="dashboard-btn"
        >

            <i class="fa-solid fa-arrow-left"></i>

            Dashboard

        </a>


    </div>



    <!-- ==================================================
         KPI CARDS
    =================================================== -->

    <div class="kpi-grid">


        <!-- CLIENT PAYMENT -->

        <div class="kpi-card">


            <div class="kpi-icon client-icon">

                <i class="fa-solid fa-users"></i>

            </div>


            <div class="kpi-title">

                TOTAL CLIENT PAYMENT

            </div>


            <div class="kpi-value">

                <%= currency.format(clientPayment) %>

            </div>


            <div class="kpi-description">

                Total amount received from clients

            </div>


        </div>



        <!-- EMPLOYEE PAYMENT -->

        <div class="kpi-card">


            <div class="kpi-icon employee-icon">

                <i class="fa-solid fa-user-tie"></i>

            </div>


            <div class="kpi-title">

                TOTAL EMPLOYEE PAYMENT

            </div>


            <div class="kpi-value">

                <%= currency.format(employeePayment) %>

            </div>


            <div class="kpi-description">

                Total wages and incentives

            </div>


        </div>



        <!-- VENDOR PAYMENT -->

        <div class="kpi-card">


            <div class="kpi-icon vendor-icon">

                <i class="fa-solid fa-truck"></i>

            </div>


            <div class="kpi-title">

                TOTAL VENDOR PAYMENT

            </div>


            <div class="kpi-value">

                <%= currency.format(vendorPayment) %>

            </div>


            <div class="kpi-description">

                Total vendor and service payments

            </div>


        </div>



        <!-- PETTY CASH -->

        <div class="kpi-card">


            <div class="kpi-icon petty-icon">

                <i class="fa-solid fa-money-bill-wave"></i>

            </div>


            <div class="kpi-title">

                TOTAL PETTY CASH

            </div>


            <div class="kpi-value">

                <%= currency.format(pettyCash) %>

            </div>


            <div class="kpi-description">

                Total petty cash expenses

            </div>


        </div>


    </div>



    <!-- ==================================================
         FINANCIAL SUMMARY
    =================================================== -->

    <div class="summary-grid">


        <!-- TOTAL INCOME -->

        <div class="summary-card income">


            <div class="summary-title">

                <i class="fa-solid fa-arrow-trend-up"></i>

                TOTAL INCOME

            </div>


            <div class="summary-value">

                <%= currency.format(totalIncome) %>

            </div>


        </div>



        <!-- TOTAL EXPENSE -->

        <div class="summary-card expense">


            <div class="summary-title">

                <i class="fa-solid fa-arrow-trend-down"></i>

                TOTAL EXPENSE

            </div>


            <div class="summary-value">

                <%= currency.format(totalExpense) %>

            </div>


        </div>



        <!-- NET BALANCE -->

        <div class="summary-card balance">


            <div class="summary-title">

                <i class="fa-solid fa-scale-balanced"></i>

                NET BALANCE

            </div>


            <div class="summary-value">

                <%= currency.format(netBalance) %>

            </div>


        </div>


    </div>



    <!-- ==================================================
         DAY BOOK TABLE
    =================================================== -->

    <div class="daybook">


        <div class="daybook-header">


            <h3>

                <i class="fa-solid fa-list-check"></i>

                Day Book Summary

            </h3>


            <span>

                Database Total

            </span>


        </div>



        <div class="table-wrapper">


            <table>


                <thead>

                    <tr>

                        <th>
                            Transaction Type
                        </th>

                        <th>
                            Description
                        </th>

                        <th>
                            Category
                        </th>

                        <th>
                            Amount
                        </th>

                    </tr>

                </thead>



                <tbody>


                    <!-- CLIENT PAYMENT -->

                    <tr>

                        <td>

                            <strong>
                                Client Payment
                            </strong>

                        </td>


                        <td>

                            Client Receipts

                        </td>


                        <td>

                            <span class="income">
                                Income
                            </span>

                        </td>


                        <td class="amount">

                            <%= currency.format(clientPayment) %>

                        </td>

                    </tr>



                    <!-- EMPLOYEE PAYMENT -->

                    <tr>

                        <td>

                            <strong>
                                Employee Payment
                            </strong>

                        </td>


                        <td>

                            Employee Wages & Incentives

                        </td>


                        <td>

                            <span class="expense">
                                Expense
                            </span>

                        </td>


                        <td class="amount">

                            <%= currency.format(employeePayment) %>

                        </td>

                    </tr>



                    <!-- VENDOR PAYMENT -->

                    <tr>

                        <td>

                            <strong>
                                Vendor Payment
                            </strong>

                        </td>


                        <td>

                            Vendor & Service Payments

                        </td>


                        <td>

                            <span class="expense">
                                Expense
                            </span>

                        </td>


                        <td class="amount">

                            <%= currency.format(vendorPayment) %>

                        </td>

                    </tr>



                    <!-- PETTY CASH -->

                    <tr>

                        <td>

                            <strong>
                                Petty Cash
                            </strong>

                        </td>


                        <td>

                            Daily Business Expenses

                        </td>


                        <td>

                            <span class="expense">
                                Expense
                            </span>

                        </td>


                        <td class="amount">

                            <%= currency.format(pettyCash) %>

                        </td>

                    </tr>



                    <!-- TOTAL EXPENSE -->

                    <tr class="total-row">

                        <td colspan="3">

                            TOTAL EXPENSE

                        </td>


                        <td class="amount">

                            <%= currency.format(totalExpense) %>

                        </td>

                    </tr>



                    <!-- NET BALANCE -->

                    <tr class="total-row">

                        <td colspan="3">

                            NET BALANCE

                        </td>


                        <td class="amount">

                            <%= currency.format(netBalance) %>

                        </td>

                    </tr>


                </tbody>


            </table>


        </div>


    </div>


</div>


</body>

</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kinini Sacco | Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-orange: #FF6B00;
            --sidebar-dark: #1A1A1A;
            --bg-light: #F8F9FA;
            --text-main: #2D3436;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Kumbh Sans', sans-serif;
        }

        body {
            display: flex;
            background-color: var(--bg-light);
            height: 100vh;
            overflow: hidden;
        }

        /* --- Sidebar Styles --- */
        .sidebar {
            width: 260px;
            background-color: var(--sidebar-dark);
            color: white;
            display: flex;
            flex-direction: column;
            padding: 25px;
            transition: all 0.3s;
        }

        .sidebar h2 {
            color: var(--primary-orange);
            font-size: 22px;
            margin-bottom: 40px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .nav-links {
            list-style: none;
            flex-grow: 1;
        }

        .nav-links li {
            margin-bottom: 15px;
        }

        .nav-links a {
            color: #bdc3c7;
            text-decoration: none;
            display: block;
            padding: 12px 15px;
            border-radius: 8px;
            transition: 0.3s;
            font-weight: 400;
        }

        .nav-links a.active, .nav-links a:hover {
            background: var(--primary-orange);
            color: white;
        }

        .logout-btn {
            color: #ff4d4d;
            text-decoration: none;
            font-weight: 600;
            padding-top: 20px;
            border-top: 1px solid #333;
        }

        /* --- Main Content --- */
        .main-content {
            flex-grow: 1;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }

        /* --- Top Bar --- */
        header {
            background: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-profile .avatar {
            width: 40px;
            height: 40px;
            background: var(--primary-orange);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        /* --- Dashboard Content --- */
        .dashboard-wrapper {
            padding: 40px;
        }

        .welcome-msg h1 {
            font-size: 26px;
            color: var(--text-main);
        }

        /* Stat Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            border-left: 5px solid var(--primary-orange);
        }

        .card h3 {
            font-size: 14px;
            color: #7f8c8d;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .card .value {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-main);
        }

        /* Recent Activity Table */
        .content-section {
            margin-top: 40px;
            background: white;
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
        }

        .content-section h2 {
            margin-bottom: 20px;
            font-size: 18px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        table th {
            text-align: left;
            padding: 12px;
            border-bottom: 2px solid var(--bg-light);
            color: #7f8c8d;
            font-size: 14px;
        }

        table td {
            padding: 15px 12px;
            border-bottom: 1px solid var(--bg-light);
            font-size: 15px;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-success { background: #e8f5e9; color: #2e7d32; }
        .status-pending { background: #fff3e0; color: #ef6c00; }

    </style>
</head>
<body>

    <div class="sidebar">
        <h2>Kinini Sacco</h2>
        <ul class="nav-links">
            <li><a href="#" class="active">Overview</a></li>
            <li><a href="#">Savings</a></li>
            <li><a href="#">Loans</a></li>
            <li><a href="#">Members</a></li>
            <li><a href="#">Reports</a></li>
            <li><a href="#">Settings</a></li>
        </ul>
        <a href="login.html" class="logout-btn">Logout</a>
    </div>

    <div class="main-content">
        <header>
            <div class="search-bar">
                <strong>Dashboard</strong>
            </div>
            <div class="user-profile">
                <span>Welcome, <strong>Admin</strong></span>
                <div class="avatar">AD</div>
            </div>
        </header>

        <div class="dashboard-wrapper">
            <div class="welcome-msg">
                <h1>Financial Summary</h1>
                <p>Here is what's happening with Kinini Sacco today.</p>
            </div>

            <div class="stats-grid">
                <div class="card">
                    <h3>Total Deposits</h3>
                    <div class="value">KES 1,240,500</div>
                </div>
                <div class="card">
                    <h3>Active Loans</h3>
                    <div class="value">42 Active</div>
                </div>
                <div class="card">
                    <h3>Total Members</h3>
                    <div class="value">1,102</div>
                </div>
                <div class="card">
                    <h3>Pending Approvals</h3>
                    <div class="value">12</div>
                </div>
            </div>

            <div class="content-section">
                <h2>Recent Transactions</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Member Name</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Type</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>John Doe</td>
                            <td>Oct 24, 2023</td>
                            <td>KES 5,000</td>
                            <td>Deposit</td>
                            <td><span class="status-badge status-success">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Jane Smith</td>
                            <td>Oct 23, 2023</td>
                            <td>KES 12,000</td>
                            <td>Loan Repayment</td>
                            <td><span class="status-badge status-success">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Peter Kamau</td>
                            <td>Oct 23, 2023</td>
                            <td>KES 50,000</td>
                            <td>Loan Request</td>
                            <td><span class="status-badge status-pending">Pending</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>
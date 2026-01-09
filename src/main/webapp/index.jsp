<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Professional Login</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kumbh+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">

    <style>
        /* CSS Variables for easy color management */
        :root {
            --primary-orange: #FF6B00;
            --dark-orange: #E65100;
            --soft-white: #FFFFFF;
            --light-gray: #F4F7F6;
            --text-dark: #2D3436;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Kumbh Sans', sans-serif;
            /* Professional Gradient Background */
            background: linear-gradient(135deg, #FF6B00 0%, #FF9E00 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* The Card */
        .login-card {
            background: var(--soft-white);
            width: 100%;
            max-width: 420px;
            padding: 50px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        .login-card h1 {
            font-weight: 800;
            font-size: 28px;
            color: var(--text-dark);
            margin-bottom: 8px;
        }

        .login-card p {
            color: #7f8c8d;
            font-size: 15px;
            margin-bottom: 35px;
        }

        /* Input Styling */
        .input-group {
            position: relative;
            margin-bottom: 25px;
            text-align: left;
        }

        .input-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .input-group input {
            width: 100%;
            padding: 14px 16px;
            font-family: 'Kumbh Sans', sans-serif;
            font-size: 16px;
            border: 2px solid #E0E0E0;
            border-radius: 12px;
            outline: none;
            transition: all 0.3s ease;
            background: var(--light-gray);
        }

        .input-group input:focus {
            border-color: var(--primary-orange);
            background: #fff;
            box-shadow: 0 0 0 4px rgba(255, 107, 0, 0.1);
        }

        /* Action Buttons */
        .btn-login {
            width: 100%;
            padding: 16px;
            background: var(--primary-orange);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s ease, background 0.3s ease;
            box-shadow: 0 8px 15px rgba(255, 107, 0, 0.3);
        }

        .btn-login:hover {
            background: var(--dark-orange);
            transform: translateY(-2px);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        /* Footer Links */
        .options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            font-size: 14px;
        }

        .options a {
            color: var(--primary-orange);
            text-decoration: none;
            font-weight: 600;
        }

        .options a:hover {
            text-decoration: underline;
        }

        .signup-text {
            margin-top: 30px;
            font-size: 14px;
            color: #7f8c8d;
        }

        .signup-text span {
            color: var(--primary-orange);
            cursor: pointer;
            font-weight: 600;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <h1>Welcome back, Kinini Sacco</h1>
        <p>Access your professional dashboard</p>
    <% String error = request.getParameter("error");
       if(error != null) { %>
        <p style="color:red; text-align:center;"><%= error %></p>
    <% } %>

        <form method="POST" action="LoginServlet">
            <div class="input-group">
                 <label for="username">Username or Email</label>
                 <input type="text" id="username" name="username" placeholder="buban@gmail.com" required>
             </div>

             <div class="input-group">
                 <label for="password">Password</label>
                 <input type="password" id="password" name="password" placeholder="enter your password" required>
             </div>

            <button type="submit" class="btn-login">Sign In</button>

            <div class="options">
                <label style="color: #7f8c8d; cursor: pointer;">
                    <input type="checkbox" style="accent-color: var(--primary-orange);"> Remember me
                </label>
                <a href="#">Forgot Password?</a>
            </div>
        </form>

        <div class="signup-text">
            Don't have an account? <span>Create one</span>
        </div>
    </div>

</body>
</html>
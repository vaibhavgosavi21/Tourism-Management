<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Travel Management System - Select Role</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow-x: hidden;
            padding: 20px 0;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><defs><radialGradient id="a" cx="50%" cy="50%"><stop offset="0%" stop-color="%23ffffff" stop-opacity="0.1"/><stop offset="100%" stop-color="%23ffffff" stop-opacity="0"/></radialGradient></defs><circle cx="200" cy="200" r="100" fill="url(%23a)"/><circle cx="800" cy="300" r="150" fill="url(%23a)"/><circle cx="400" cy="700" r="120" fill="url(%23a)"/><circle cx="700" cy="800" r="80" fill="url(%23a)"/></svg>') no-repeat center center;
            background-size: cover;
            opacity: 0.3;
        }

        .role-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 100%;
            max-width: 420px;
            position: relative;
            animation: slideUp 0.8s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: #2c3e50;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .header p {
            color: #7f8c8d;
            font-size: 16px;
            font-weight: 400;
        }

        .travel-icon {
            font-size: 48px;
            color: #667eea;
            margin-bottom: 20px;
        }

        .role-options {
            display: flex;
            flex-direction: column;
            gap: 20px;
            margin-bottom: 30px;
        }

        .role-option {
            border: 2px solid #e1e8ed;
            border-radius: 15px;
            padding: 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            background: #f8f9fa;
            text-align: center;
            position: relative;
        }

        .role-option:hover {
            border-color: #667eea;
            background: white;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.1);
        }

        .role-option.selected {
            border-color: #667eea;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .role-icon {
            font-size: 36px;
            margin-bottom: 15px;
            color: #667eea;
        }

        .role-option.selected .role-icon {
            color: white;
        }

        .role-title {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #2c3e50;
        }

        .role-option.selected .role-title {
            color: white;
        }

        .role-description {
            font-size: 14px;
            color: #7f8c8d;
            line-height: 1.4;
        }

        .role-option.selected .role-description {
            color: rgba(255, 255, 255, 0.9);
        }

        .continue-btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
            opacity: 0.5;
            pointer-events: none;
        }

        .continue-btn.active {
            opacity: 1;
            pointer-events: auto;
        }

        .continue-btn.active:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .links {
            text-align: center;
        }

        .links a {
            color: #667eea;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.3s ease;
        }

        .links a:hover {
            color: #764ba2;
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .role-container {
                margin: 20px;
                padding: 30px 25px;
            }

            .header h1 {
                font-size: 24px;
            }

            .travel-icon {
                font-size: 40px;
            }

            .role-icon {
                font-size: 30px;
            }

            .role-title {
                font-size: 18px;
            }
        }

        .floating-elements {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            overflow: hidden;
        }

        .floating-elements::before,
        .floating-elements::after {
            content: '';
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            animation: float 6s ease-in-out infinite;
        }

        .floating-elements::before {
            width: 100px;
            height: 100px;
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }

        .floating-elements::after {
            width: 150px;
            height: 150px;
            top: 60%;
            right: 10%;
            animation-delay: 3s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }
    </style>
</head>
<body>
    <div class="floating-elements"></div>
    
    <div class="role-container">
        <div class="header">
            <i class="fas fa-users travel-icon"></i>
            <h1>Select Your Role</h1>
            <p>Choose how you want to access the system</p>
        </div>

        <form id="roleForm">
            <div class="role-options">
                <div class="role-option" data-role="admin">
                    <i class="fas fa-user-shield role-icon"></i>
                    <div class="role-title">Admin</div>
                    <div class="role-description">Manage the system, users, and travel packages</div>
                </div>

                <div class="role-option" data-role="customer">
                    <i class="fas fa-user role-icon"></i>
                    <div class="role-title">Customer</div>
                    <div class="role-description">Browse and book travel packages</div>
                </div>
            </div>

            <button type="submit" class="continue-btn" id="continueBtn">
                <i class="fas fa-arrow-right"></i> Continue
            </button>
        </form>

    </div>

    <script>
        const roleOptions = document.querySelectorAll('.role-option');
        const continueBtn = document.getElementById('continueBtn');
        const roleForm = document.getElementById('roleForm');
        let selectedRole = null;

        roleOptions.forEach(option => {
            option.addEventListener('click', () => {
                // Remove selected class from all options
                roleOptions.forEach(opt => opt.classList.remove('selected'));
                
                // Add selected class to clicked option
                option.classList.add('selected');
                
                // Store selected role
                selectedRole = option.dataset.role;
                
                // Enable continue button
                continueBtn.classList.add('active');
            });
        });

        roleForm.addEventListener('submit', (e) => {
            e.preventDefault();
            
            if (selectedRole) {
                // Redirect based on selected role
                if (selectedRole === 'admin') {
                    window.location.href = ' ';
                } else if (selectedRole === 'customer') {
                    window.location.href = 'userRegister.jsp';
                }
            }
        });
    </script>
</body>
</html>
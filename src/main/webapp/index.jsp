<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Murach's Java Servlets and JSP</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        html, body {
            height: 100%;
            width: 100%;
        }

        body {
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, sans-serif;
            background: linear-gradient(135deg, #cffafe 0%, #e0e7ff 50%, #fce7f3 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        /* Card Container Centered */
        .card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 20px 45px -10px rgba(30, 41, 59, 0.15), 0 10px 20px -5px rgba(30, 41, 59, 0.08);
            border: 1px solid rgba(226, 232, 240, 0.9);
            width: 100%;
            max-width: 500px;
            padding: 46px 42px;
            position: relative;
            overflow: hidden;
            margin: auto;
        }

        /* Decorative Rainbow Top Bar */
        .card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 8px;
            background: linear-gradient(90deg, #0d9488, #2563eb, #7c3aed, #ec4899);
        }

        /* Header */
        .card-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 64px;
            height: 64px;
            border-radius: 50%;
            margin-bottom: 16px;
            font-size: 30px;
            background: linear-gradient(135deg, #ccfbf1 0%, #dbeafe 100%);
            box-shadow: 0 6px 16px rgba(13, 148, 136, 0.2);
        }

        h1.title {
            font-size: 26px;
            font-weight: 800;
            letter-spacing: -0.025em;
            background: linear-gradient(135deg, #0f766e 0%, #1d4ed8 50%, #7c3aed 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #64748b;
            font-size: 14.5px;
            line-height: 1.5;
            max-width: 380px;
            margin: 0 auto;
        }

        /* Form & Inputs */
        form {
            margin-top: 10px;
        }

        .form-group {
            margin-bottom: 22px;
            text-align: left;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 700;
            color: #334155;
            margin-bottom: 8px;
        }

        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 13px 18px;
            font-size: 15px;
            color: #0f172a;
            background-color: #f8fafc;
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            outline: none;
            transition: all 0.25s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus {
            background-color: #ffffff;
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.18);
        }

        input[type="text"]::placeholder,
        input[type="email"]::placeholder {
            color: #94a3b8;
        }

        /* Submit Button */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            padding: 14px 28px;
            font-size: 16px;
            font-weight: 700;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.25s ease;
            margin-top: 12px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #0d9488 0%, #2563eb 100%);
            color: #ffffff;
            box-shadow: 0 6px 18px rgba(37, 99, 235, 0.35);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #0f766e 0%, #1d4ed8 100%);
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(37, 99, 235, 0.45);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        /* Error Alert */
        .alert-error {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 18px;
            border-radius: 12px;
            margin-bottom: 22px;
            font-size: 14px;
            line-height: 1.5;
            background: linear-gradient(135deg, #fef2f2 0%, #fee2e2 100%);
            border: 1.5px solid #fca5a5;
            color: #991b1b;
        }
    </style>
</head>
<body>
<div class="card">
    <div class="card-header">
        <div class="header-icon">📧</div>
        <h1 class="title">Join our email list</h1>
        <p class="subtitle">To join our email list, enter your name and email address below.</p>
    </div>

    <% if (request.getAttribute("message") != null && !((String)request.getAttribute("message")).isEmpty()) { %>
        <div class="alert-error">
            <span>⚠ ${message}</span>
        </div>
    <% } %>

    <form action="emailList" method="post">
        <input type="hidden" name="action" value="add">

        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="${user.email}" placeholder="name@example.com" required>
        </div>

        <div class="form-group">
            <label for="firstName">First Name</label>
            <input type="text" id="firstName" name="firstName" value="${user.firstName}" placeholder="Your first name" required>
        </div>

        <div class="form-group">
            <label for="lastName">Last Name</label>
            <input type="text" id="lastName" name="lastName" value="${user.lastName}" placeholder="Your last name" required>
        </div>

        <button type="submit" class="btn btn-primary" id="submit">
            Join Now ➔
        </button>
    </form>
</div>
</body>
</html>
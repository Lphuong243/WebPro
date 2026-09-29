<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Murach's Java Servlets and JSP - Thanks</title>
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
            max-width: 520px;
            padding: 46px 42px;
            position: relative;
            overflow: hidden;
            margin: auto;
            text-align: center;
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
        }

        .header-icon.success-icon {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #ffffff;
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.35);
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
        }

        /* Information Summary Box */
        .info-list {
            background: linear-gradient(135deg, #f0fdfa 0%, #eff6ff 100%);
            border: 1.5px solid #bfdbfe;
            border-radius: 14px;
            padding: 20px 24px;
            margin-bottom: 24px;
            text-align: left;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.05);
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px dashed #cbd5e1;
            font-size: 14.5px;
        }

        .info-item:last-child {
            border-bottom: none;
            padding-bottom: 4px;
        }

        .info-item:first-child {
            padding-top: 4px;
        }

        .info-label {
            font-weight: 700;
            color: #0d9488;
        }

        .info-value {
            font-weight: 600;
            color: #1e293b;
            word-break: break-all;
        }

        /* Notification Banner */
        .alert {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            font-size: 14.5px;
            font-weight: 500;
            line-height: 1.5;
            text-align: center;
        }

        .alert-icon {
            font-size: 20px;
            flex-shrink: 0;
        }

        .alert-success {
            background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
            border: 1.5px solid #6ee7b7;
            color: #065f46;
            box-shadow: 0 4px 14px rgba(16, 185, 129, 0.18);
        }

        .help-text {
            font-size: 14px;
            color: #64748b;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        /* Return Button */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            padding: 14px 28px;
            font-size: 15.5px;
            font-weight: 700;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.25s ease;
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
    </style>
</head>

<body>
<div class="card">
    <div class="card-header">
        <div class="header-icon success-icon">✓</div>
        <h1 class="title">Thanks for joining!</h1>
        <p class="subtitle">Here is the information that you entered:</p>
    </div>

    <div class="info-list">
        <div class="info-item">
            <span class="info-label">Email:</span>
            <span class="info-value">${user.email}</span>
        </div>
        <div class="info-item">
            <span class="info-label">First Name:</span>
            <span class="info-value">${user.firstName}</span>
        </div>
        <div class="info-item">
            <span class="info-label">Last Name:</span>
            <span class="info-value">${user.lastName}</span>
        </div>
    </div>

    <% if (request.getAttribute("message") != null && !((String)request.getAttribute("message")).isEmpty()) { %>
        <div class="alert alert-success">
            <span class="alert-icon">✉</span>
            <span>${message}</span>
        </div>
    <% } %>

    <p class="help-text">To enter another email address, click on the Return button below.</p>

    <form action="emailList" method="get">
        <input type="hidden" name="action" value="join">
        <button type="submit" class="btn btn-primary">
            ⬅ Return
        </button>
    </form>
</div>
</body>
</html>

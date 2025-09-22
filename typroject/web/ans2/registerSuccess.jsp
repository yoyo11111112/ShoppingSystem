<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>注册成功</title>
  <style>
    :root {
      --primary-color: #4CAF50;
      --secondary-color: #2E7D32;
      --text-color: #333;
      --light-bg: #f8f9fa;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: var(--light-bg);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      color: var(--text-color);
    }

    .success-card {
      background-color: white;
      border-radius: 12px;
      box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
      padding: 40px;
      width: 450px;
      text-align: center;
      transition: transform 0.3s ease;
    }

    .success-card:hover {
      transform: translateY(-5px);
    }

    .success-icon {
      font-size: 72px;
      color: var(--primary-color);
      margin-bottom: 20px;
      animation: bounce 1s;
    }

    @keyframes bounce {
      0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
      40% {transform: translateY(-20px);}
      60% {transform: translateY(-10px);}
    }

    h2 {
      color: var(--primary-color);
      margin-bottom: 25px;
      font-size: 28px;
    }

    .user-info {
      background-color: #f1f8e9;
      border-radius: 8px;
      padding: 20px;
      margin: 25px 0;
      text-align: left;
    }

    .info-row {
      display: flex;
      margin-bottom: 12px;
      align-items: center;
    }

    .info-label {
      font-weight: 600;
      width: 80px;
      color: var(--secondary-color);
    }

    .info-value {
      flex: 1;
      padding: 8px 12px;
      background-color: white;
      border-radius: 4px;
      border: 1px solid #e0e0e0;
    }

    .btn {
      display: inline-block;
      background-color: var(--primary-color);
      color: white;
      padding: 12px 24px;
      text-decoration: none;
      border-radius: 6px;
      margin-top: 20px;
      font-weight: 500;
      transition: all 0.3s;
      border: none;
      cursor: pointer;
      font-size: 16px;
    }

    .btn:hover {
      background-color: var(--secondary-color);
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }

    .welcome-text {
      font-size: 18px;
      margin-bottom: 15px;
      color: #555;
    }
  </style>
</head>
<body>
<div class="success-card">
  <div class="success-icon">✓</div>
  <h2>注册成功!</h2>
  <p class="welcome-text">欢迎加入我们，以下是您的注册信息：</p>

  <div class="user-info">
    <div class="info-row">
      <span class="info-label">邮箱:</span>
      <span class="info-value"><%= request.getParameter("email") %></span>
    </div>
    <div class="info-row">
      <span class="info-label">性别:</span>
      <span class="info-value"><%= request.getParameter("gender") %></span>
    </div>
    <div class="info-row">
      <span class="info-label">城市:</span>
      <span class="info-value"><%= request.getParameter("city") %></span>
    </div>
  </div>

  <a href="register.jsp" class="btn">返回注册页面</a>
</div>
</body>
</html>
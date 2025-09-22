<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>注册失败</title>
  <style>
    body {
      font-family: 'Arial', sans-serif;
      background-color: #f5f5f5;
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }

    .container {
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      padding: 30px;
      width: 400px;
      text-align: center;
    }

    h2 {
      color: #e74c3c;
      margin-bottom: 20px;
    }

    .error-message {
      background-color: #fdecea;
      border-left: 4px solid #e74c3c;
      padding: 15px;
      margin: 20px 0;
      text-align: left;
    }

    .email {
      font-weight: bold;
      color: #e74c3c;
    }

    .btn {
      display: inline-block;
      background-color: #3498db;
      color: white;
      padding: 10px 20px;
      text-decoration: none;
      border-radius: 4px;
      margin-top: 20px;
      transition: background-color 0.3s;
    }

    .btn:hover {
      background-color: #2980b9;
    }

    .icon {
      font-size: 50px;
      color: #e74c3c;
      margin-bottom: 15px;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="icon">✕</div>
  <h2>注册失败</h2>

  <div class="error-message">
    <p>邮箱 <span class="email"><%= request.getParameter("email") %></span> 已被注册。</p>
    <p>请使用其他邮箱地址重新尝试。</p>
  </div>

  <a href="register.jsp" class="btn">返回注册页面</a>
</div>
</body>
</html>
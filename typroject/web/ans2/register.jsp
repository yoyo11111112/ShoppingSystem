<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>用户注册</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    :root {
      --primary-color: #4285f4;
      --secondary-color: #34a853;
      --error-color: #ea4335;
      --text-color: #333;
      --light-gray: #f5f5f5;
      --border-color: #ddd;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
      background-color: #f9f9f9;
      color: var(--text-color);
      line-height: 1.6;
      padding: 20px;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }

    .registration-container {
      background-color: white;
      border-radius: 10px;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
      padding: 30px;
      width: 100%;
      max-width: 500px;
      margin: 20px;
    }

    .registration-header {
      text-align: center;
      margin-bottom: 30px;
    }

    .registration-header h2 {
      color: var(--primary-color);
      font-size: 28px;
      margin-bottom: 10px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    label {
      display: block;
      margin-bottom: 8px;
      font-weight: 500;
      color: #555;
    }

    input[type="email"],
    input[type="password"],
    select {
      width: 100%;
      padding: 12px 15px;
      border: 1px solid var(--border-color);
      border-radius: 6px;
      font-size: 16px;
      transition: border-color 0.3s;
    }

    input[type="email"]:focus,
    input[type="password"]:focus,
    select:focus {
      border-color: var(--primary-color);
      outline: none;
      box-shadow: 0 0 0 3px rgba(66, 133, 244, 0.1);
    }

    .radio-group {
      display: flex;
      gap: 20px;
      margin-top: 10px;
    }

    .radio-option {
      display: flex;
      align-items: center;
    }

    .radio-option input {
      margin-right: 8px;
    }

    .submit-btn {
      width: 100%;
      padding: 14px;
      background-color: var(--primary-color);
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      font-weight: 500;
      cursor: pointer;
      transition: background-color 0.3s, transform 0.2s;
    }

    .submit-btn:hover {
      background-color: #3367d6;
      transform: translateY(-2px);
    }

    .submit-btn:active {
      transform: translateY(0);
    }

    .form-footer {
      text-align: center;
      margin-top: 20px;
      color: #666;
      font-size: 14px;
    }

    @media (max-width: 480px) {
      .registration-container {
        padding: 20px;
      }

      .radio-group {
        flex-direction: column;
        gap: 10px;
      }
    }
  </style>
</head>
<body>
<div class="registration-container">
  <div class="registration-header">
    <h2>用户注册</h2>
    <p>加入我们，开启全新体验</p>
  </div>

  <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
    <div class="form-group">
      <label for="email">邮箱</label>
      <input type="email" id="email" name="email" required placeholder="请输入您的邮箱">
    </div>

    <div class="form-group">
      <label for="password">密码</label>
      <input type="password" id="password" name="password" required placeholder="请输入密码">
    </div>

    <div class="form-group">
      <label>性别</label>
      <div class="radio-group">
        <div class="radio-option">
          <input type="radio" id="male" name="gender" value="male" checked>
          <label for="male">男</label>
        </div>
        <div class="radio-option">
          <input type="radio" id="female" name="gender" value="female">
          <label for="female">女</label>
        </div>
      </div>
    </div>

    <div class="form-group">
      <label for="city">城市</label>
      <select id="city" name="city">
        <option value="" disabled selected>请选择城市</option>
        <option value="beijing">北京</option>
        <option value="shanghai">上海</option>
        <option value="guangzhou">广州</option>
        <option value="shenzhen">深圳</option>
        <option value="hangzhou">杭州</option>
      </select>
    </div>

    <button type="submit" class="submit-btn">立即注册</button>
  </form>

  <div class="form-footer">
    已有账号？<a href="${pageContext.request.contextPath}/ans1/login.jsp">立即登录</a>
  </div>
</div>
</body>
</html>
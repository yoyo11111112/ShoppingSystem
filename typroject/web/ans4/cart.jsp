<%@ page import="java.util.List" %>
<%@ page import="prj4.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page language="java" import="java.util.*" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>购物车</title>
    <!-- 引入Font Awesome图标 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- 引入Google字体 -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --success-color: #4cc9f0;
            --danger-color: #f72585;
            --warning-color: #f8961e;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --gray-color: #6c757d;
            --border-radius: 8px;
            --box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Roboto', sans-serif;
            line-height: 1.6;
            color: var(--dark-color);
            background-color: #f5f7fa;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
        }

        h1 {
            color: var(--primary-color);
            text-align: center;
            margin-bottom: 30px;
            font-weight: 700;
            font-size: 2.2rem;
        }

        /* 搜索和添加商品区域 */
        .action-section {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 30px;
            padding: 20px;
            background-color: var(--light-color);
            border-radius: var(--border-radius);
        }

        .search-form, .add-form {
            flex: 1;
            min-width: 300px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: var(--dark-color);
        }

        input[type="text"],
        input[type="number"],
        input[type="file"] {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ced4da;
            border-radius: var(--border-radius);
            font-size: 1rem;
            transition: var(--transition);
        }

        input[type="text"]:focus,
        input[type="number"]:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.25);
        }

        /* 按钮样式 */
        .btn {
            display: inline-block;
            padding: 10px 20px;
            border: none;
            border-radius: var(--border-radius);
            font-size: 1rem;
            font-weight: 500;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
        }

        .btn-secondary {
            background-color: var(--gray-color);
            color: white;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
        }

        .btn-success {
            background-color: #28a745;
            color: white;
        }

        .btn-success:hover {
            background-color: #218838;
        }

        .btn-danger {
            background-color: var(--danger-color);
            color: white;
        }

        .btn-danger:hover {
            background-color: #e11d74;
        }

        .btn-info {
            background-color: var(--success-color);
            color: white;
        }

        .btn-info:hover {
            background-color: #3aa8d1;
        }

        .btn-sm {
            padding: 5px 10px;
            font-size: 0.875rem;
        }

        /* 消息提示 */
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: var(--border-radius);
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .search-result {
            font-weight: bold;
            margin: 15px 0;
            color: var(--primary-color);
            font-size: 1.1rem;
        }

        /* 表格样式 */
        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: var(--box-shadow);
            overflow: hidden;
            border-radius: var(--border-radius);
        }

        .cart-table th {
            background-color: var(--primary-color);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 500;
        }

        .cart-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #e9ecef;
            vertical-align: middle;
        }

        .cart-table tr:last-child td {
            border-bottom: none;
        }

        .cart-table tr:hover {
            background-color: rgba(67, 97, 238, 0.05);
        }

        /* 商品图片 */
        .product-image {
            max-width: 80px;
            max-height: 80px;
            object-fit: contain;
            border-radius: 4px;
            border: 1px solid #e9ecef;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        .no-image {
            width: 80px;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
            border-radius: 4px;
            color: var(--gray-color);
            font-size: 0.875rem;
        }

        /* 编辑行样式 */
        .editable-row {
            background-color: #f8f9fa !important;
        }

        .edit-input {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 1rem;
        }

        .edit-input:focus {
            border-color: var(--primary-color);
            outline: none;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        /* 空购物车提示 */
        .empty-cart {
            text-align: center;
            padding: 40px;
            color: var(--gray-color);
        }

        .empty-cart i {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #adb5bd;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .cart-table {
                display: block;
                overflow-x: auto;
            }

            .action-section {
                flex-direction: column;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                margin-bottom: 5px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1><i class="fas fa-shopping-cart"></i> 我的购物车</h1>

    <!-- 搜索和添加商品区域 -->
    <div class="action-section">
        <!-- 搜索功能 -->
        <div class="search-form">
            <form action="${pageContext.request.contextPath}/CartServlet" method="get">
                <div class="form-group">
                    <label for="keyword"><i class="fas fa-search"></i> 搜索商品</label>
                    <div style="display: flex; gap: 10px;">
                        <input type="text" id="keyword" name="keyword" placeholder="输入商品名称..." class="form-control">
                        <button type="submit" class="btn btn-primary">搜索</button>
                    </div>
                </div>
            </form>
            <a href="${pageContext.request.contextPath}/CartServlet?submit=null" class="btn btn-secondary">显示所有商品</a>
        </div>

        <!-- 添加商品表单 -->
        <div class="add-form">
            <form action="${pageContext.request.contextPath}/CartCreateServlet" enctype="multipart/form-data" method="post" onsubmit="return check()">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label for="name"><i class="fas fa-tag"></i> 商品名称</label>
                    <input type="text" name="name" id="name" required>
                </div>
                <div class="form-group">
                    <label for="price"><i class="fas fa-dollar-sign"></i> 价格</label>
                    <input type="number" name="price" id="price" step="0.01" required>
                </div>
                <div class="form-group">
                    <label for="quantity"><i class="fas fa-cubes"></i> 数量</label>
                    <input type="number" name="quantity" id="quantity" value="1" min="1" required>
                </div>
                <div class="form-group">
                    <label for="image"><i class="fas fa-image"></i> 商品图片</label>
                    <input type="file" name="image" id="image" accept="image/*">
                </div>
                <button type="submit" class="btn btn-primary"><i class="fas fa-plus"></i> 添加商品</button>
            </form>
        </div>
    </div>

    <!-- 显示操作结果 -->
    <c:if test="${not empty message}">
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> ${message}
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle"></i> ${error}
        </div>
    </c:if>
    <c:if test="${not empty searchKeyword}">
        <div class="search-result">
            <i class="fas fa-search"></i> 搜索结果: "${searchKeyword}"
        </div>
    </c:if>

    <!-- 显示购物车 -->
    <table class="cart-table">
        <thead>
        <tr>
            <th>ID</th>
            <th>商品名称</th>
            <th>图片</th>
            <th>单价</th>
            <th>数量</th>
            <th>总价</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<CartItem> cartItem = (List<CartItem>) request.getAttribute("cartItem");
            if (cartItem != null && !cartItem.isEmpty()) {
                for (CartItem item : cartItem) {
        %>
        <!-- 显示行 -->
        <tr id="displayRow_<%= item.getId() %>">
            <td><%= item.getId() %></td>
            <td><%= item.getName() %></td>
            <td>
                <% if (item.getImagePath() != null && !item.getImagePath().isEmpty()) { %>
                <img src="${pageContext.request.contextPath}/<%= item.getImagePath() %>"
                     class="product-image" alt="<%= item.getName() %>">
                <% } else { %>
                <div class="no-image">无图片</div>
                <% } %>
            </td>
            <td>¥<%= String.format("%.2f", item.getPrice()) %></td>
            <td><%= item.getQuantity() %></td>
            <td>¥<%= String.format("%.2f", item.getTotalPrice()) %></td>
            <td>
                <div class="action-buttons">
                    <button type="button" onclick="editItem('<%= item.getId() %>')" class="btn btn-info btn-sm">
                        <i class="fas fa-edit"></i> 编辑
                    </button>
                    <button type="button" onclick="confirmDelete('<%= item.getId() %>')" class="btn btn-danger btn-sm">
                        <i class="fas fa-trash-alt"></i> 删除
                    </button>
                </div>
            </td>
        </tr>

        <!-- 图片上传行（默认隐藏） -->
        <tr id="uploadRow_<%= item.getId() %>" style="display:none;" class="editable-row">
            <td colspan="7">
                <form action="${pageContext.request.contextPath}/CartUpdateServlet" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="<%= item.getId() %>">
                    <input type="hidden" name="name" value="<%= item.getName() %>">
                    <input type="hidden" name="price" value="<%= item.getPrice() %>">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() %>">
                    <input type="hidden" name="oldImagePath" value="<%= item.getImagePath() != null ? item.getImagePath() : "" %>">

                    <div style="display: flex; align-items: center; gap: 15px;">
                        <div id="imagePreview_<%= item.getId() %>" style="display: inline-block; margin: 5px;">
                            <% if (item.getImagePath() != null && !item.getImagePath().isEmpty()) { %>
                            <img src="${pageContext.request.contextPath}/<%= item.getImagePath() %>"
                                 style="max-width: 80px; max-height: 80px;">
                            <% } %>
                        </div>
                        <input type="file" name="image" accept="image/*" style="flex: 1;">
                        <button type="submit" class="btn btn-success btn-sm">
                            <i class="fas fa-check"></i> 确认
                        </button>
                        <button type="button" onclick="hideImageUploadForm('<%= item.getId() %>')" class="btn btn-danger btn-sm">
                            <i class="fas fa-times"></i> 取消
                        </button>
                    </div>
                </form>
            </td>
        </tr>

        <!-- 编辑行（默认隐藏） -->
        <tr id="editRow_<%= item.getId() %>" style="display:none;" class="editable-row">
            <td><%= item.getId() %></td>
            <td>
                <input type="text" name="name" value="<%= item.getName() %>" class="edit-input" required>
            </td>
            <td>
                <% if (item.getImagePath() != null && !item.getImagePath().isEmpty()) { %>
                <img src="${pageContext.request.contextPath}/<%= item.getImagePath() %>"
                     class="product-image" alt="<%= item.getName() %>">
                <% } else { %>
                <div class="no-image">无图片</div>
                <% } %>
                <input type="file" name="image" accept="image/*" style="margin-top: 5px;">
                <input type="hidden" name="oldImagePath" value="<%= item.getImagePath() != null ? item.getImagePath() : "" %>">
            </td>
            <td>
                <input type="number" name="price" value="<%= item.getPrice() %>" step="0.01" class="edit-input" required>
            </td>
            <td>
                <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" class="edit-input" required>
            </td>
            <td>¥<%= String.format("%.2f", item.getTotalPrice()) %></td>
            <td>
                <form action="${pageContext.request.contextPath}/CartUpdateServlet" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="<%= item.getId() %>">
                    <div class="action-buttons">
                        <button type="submit" class="btn btn-success btn-sm">
                            <i class="fas fa-check"></i> 保存
                        </button>
                        <button type="button" onclick="cancelEdit('<%= item.getId() %>')" class="btn btn-danger btn-sm">
                            <i class="fas fa-times"></i> 取消
                        </button>
                    </div>
                </form>
            </td>
        </tr>
        <% }
        } else { %>
        <tr>
            <td colspan="7" class="empty-cart">
                <i class="fas fa-shopping-cart"></i>
                <h3>您的购物车是空的</h3>
                <p>快去添加一些商品吧！</p>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>

<script>
    // 表单验证函数
    function check() {
        var name = document.forms[1].elements['name'].value;
        var price = document.forms[1].elements['price'].value;

        if (name.trim() === "") {
            alert("商品名称不能为空");
            return false;
        }

        if (price.trim() === "" || isNaN(price)) {
            alert("请输入有效的价格");
            return false;
        }

        return true;
    }

    // 确认删除
    function confirmDelete(id) {
        if (confirm("确定要删除该商品吗？")) {
            window.location.href = "${pageContext.request.contextPath}/CartdeleteServlet?id=" + id;
        }
    }

    // 进入编辑状态
    function editItem(itemId) {
        // 隐藏所有编辑行
        hideAllEditForms();

        // 显示当前行的编辑表单
        var editRow = document.getElementById('editRow_' + itemId);
        var displayRow = document.getElementById('displayRow_' + itemId);

        if (editRow && displayRow) {
            displayRow.style.display = 'none';
            editRow.style.display = 'table-row';
        }
    }

    // 隐藏所有编辑表单
    function hideAllEditForms() {
        var editRows = document.querySelectorAll('[id^="editRow_"]');
        var displayRows = document.querySelectorAll('[id^="displayRow_"]');

        editRows.forEach(function(row) {
            row.style.display = 'none';
        });

        displayRows.forEach(function(row) {
            row.style.display = 'table-row';
        });
    }

    // 取消编辑并重置表单
    function cancelEdit(itemId) {
        var editRow = document.getElementById('editRow_' + itemId);
        var displayRow = document.getElementById('displayRow_' + itemId);

        if (editRow && displayRow) {
            // 重置表单数据
            var editForm = editRow.querySelector('form');
            var nameInput = editForm.querySelector('input[name="name"]');
            var priceInput = editForm.querySelector('input[name="price"]');
            var quantityInput = editForm.querySelector('input[name="quantity"]');

            // 从显示行获取原始数据
            var displayName = displayRow.querySelector('td:nth-child(2)').textContent;
            var displayPrice = displayRow.querySelector('td:nth-child(4)').textContent.replace('¥', '');
            var displayQuantity = displayRow.querySelector('td:nth-child(5)').textContent;

            // 重置输入框
            nameInput.value = displayName;
            priceInput.value = displayPrice;
            quantityInput.value = displayQuantity;

            // 隐藏编辑行，显示显示行
            editRow.style.display = 'none';
            displayRow.style.display = 'table-row';
        }
    }

    // 隐藏图片上传表单
    function hideImageUploadForm(itemId) {
        var uploadRow = document.getElementById('uploadRow_' + itemId);
        if (uploadRow) {
            uploadRow.style.display = 'none';
        }
        document.getElementById('imagePreview_' + itemId).innerHTML = '';
    }
</script>
</body>
</html>
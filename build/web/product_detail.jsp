<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Product" %>
<%
    Product product = (Product) request.getAttribute("product");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi Tiết Sản Phẩm</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: "Segoe UI", sans-serif;
        }

        body {
            display: flex;
            flex-direction: column;
            background: url('media/anh1.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .navbar {
            background-color: rgba(0, 0, 0, 0.8);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            color: white;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        .container {
            max-width: 1000px;
            margin: 50px auto;
            display: flex;
            gap: 40px;
            padding: 30px;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .product-image {
            flex: 1;
        }

        .product-image img {
            max-width: 100%;
            border-radius: 12px;
        }

        .product-info {
            flex: 2;
        }

        .product-info h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 10px;
        }

        .product-info .price {
            font-size: 22px;
            color: #e74c3c;
            margin-bottom: 20px;
        }

        .product-info p {
            font-size: 16px;
            color: #555;
            margin-bottom: 15px;
        }

        label {
            font-weight: 500;
            display: block;
            margin-bottom: 6px;
        }

        input[type="number"],
        select {
            width: 100px;
            padding: 8px;
            font-size: 15px;
            margin-bottom: 20px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        button {
            padding: 12px 20px;
            background-color: #00b894;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #d63031;
        }

        footer {
            background-color: rgba(0,0,0,0.8);
            backdrop-filter: blur(5px);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 14px;
        }

        footer a {
            color: #00cec9;
            text-decoration: none;
            margin-left: 5px;
        }

        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="main-wrapper">
        <div class="navbar">
            <h1 style="color: #00ffcc;">🛍 Shop Quần Áo Nam</h1>
            <a href="user.jsp">🏠 Trang chủ</a>
        </div>

        <div class="container">
            <div class="product-image">
                <img src="<%= request.getContextPath() + "/" + product.getHinhanh() %>" alt="Sản phẩm">
            </div>

            <div class="product-info">
                <h2><%= product.getProductName() %></h2>
                <p class="price"><%= product.getGia() %> VNĐ</p>

                <form method="post" action="AddToCartServlet">
                    <input type="hidden" name="productID" value="<%= product.getProductID() %>">
                    <input type="hidden" name="productName" value="<%= product.getProductName() %>">
                    <input type="hidden" name="price" value="<%= product.getGia() %>">

                    <label for="size">Size:</label>
                    <select name="size" required>
                        <option value="S">S</option>
                        <option value="M">M</option>
                        <option value="L">L</option>
                        <option value="XL">XL</option>
                    </select>

                    <label for="quantity">Số lượng:</label>
                    <input type="number" name="quantity" min="1" value="1" required>

                    <input type="hidden" name="sltrongkho" value="<%= product.getSltrongkho() %>">
                    <button type="submit">🛒 Thêm vào giỏ hàng</button>
                </form>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 Shop Quần Áo Nam. All rights reserved.</p>
        <p>📍 218 Lĩnh Nam, Hoàng Mai, Hà Nội | ☎ 0987 123 456</p>
        <p>
            ✉ <a href="mailto:shopquannaonam@gmail.com">Email</a> |
            🌐 <a href="https://facebook.com/tuyens.hoangs.33" target="_blank">Facebook</a>
        </p>
    </footer>
</body>
</html>
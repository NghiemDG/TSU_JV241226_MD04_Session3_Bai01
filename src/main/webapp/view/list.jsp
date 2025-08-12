<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 8/8/2025
  Time: 12:49 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách dự án</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .add-btn {
            background-color: #28a745;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            margin-bottom: 20px;
            display: inline-block;
            text-decoration: none;
        }

        .add-btn:hover {
            background-color: #218838;
        }

        .title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
        }

        .project-table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .project-table th {
            background-color: #4285f4;
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: bold;
            font-size: 14px;
        }

        .project-table td {
            padding: 15px 12px;
            border-bottom: 1px solid #e9ecef;
            vertical-align: middle;
        }

        .project-table tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .project-table tr:hover {
            background-color: #e3f2fd;
        }

        .project-image {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .edit-btn {
            background-color: #28a745;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            font-size: 12px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .edit-btn:hover {
            background-color: #218838;
        }

        .delete-btn {
            background-color: #dc3545;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            font-size: 12px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .delete-btn:hover {
            background-color: #c82333;
        }

        .id-col {
            text-align: center;
            font-weight: bold;
            width: 60px;
        }

        .name-col {
            width: 200px;
        }

        .desc-col {
            width: 250px;
        }

        .image-col {
            width: 120px;
            text-align: center;
        }

        .action-col {
            width: 150px;
        }

        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }

            .project-table {
                font-size: 12px;
            }

            .project-table th,
            .project-table td {
                padding: 8px 6px;
            }

            .project-image {
                width: 50px;
                height: 40px;
            }

            .action-buttons {
                flex-direction: column;
                gap: 4px;
            }

            .edit-btn,
            .delete-btn {
                font-size: 10px;
                padding: 4px 8px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <a href="#" class="add-btn">Thêm mới dự án</a>
    <h1 class="title">Danh sách dự án</h1>
    <table class="project-table">
        <thead>
        <tr>
            <th class="id-col">ID</th>
            <th class="name-col">Name</th>
            <th class="desc-col">Descriptions</th>
            <th class="image-col">Image</th>
            <th class="action-col">Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${projects}" var="pro" varStatus="varStt">
            <tr>
                <td class="id-col">${varStt.index +1}</td>
                <td>${pro.name}</td>
                <td>${pro.description}</td>
                <td class="image-col">
                    <img src="${pro.image}"
                         alt="${pro.name}" class="project-image">
                </td>
                <td>
                    <div class="action-buttons">
                        <a href="#" class="edit-btn">Chỉnh sửa</a>
                        <a href="#" class="delete-btn">Xóa</a>
                    </div>
                </td>
            </tr>
        </c:forEach>

        </tbody>
    </table>
</div>
</body>
</html>
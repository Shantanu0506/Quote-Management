<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Quotes</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #dfe9f3, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .container {
            margin-top: 50px;
        }

        table {
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }

        .btn-edit {
            background-color: #ffc107;
            color: white;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
        }

        .btn-add {
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>All Motivational Quotes</h1>

    <table class="table table-bordered table-hover table-striped">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Author</th>
                <th>Content</th>
                <th>Category</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="q" items="${quote}">
                <tr>
                    <td>${q.id}</td>
                    <td>${q.author}</td>
                    <td>${q.content}</td>
                    <td>${q.category}</td>
                    <td>
                        <a href="/editQuote/${q.id}" class="btn btn-sm btn-edit">Edit</a>
                        <a href="/deleteQuote/${q.id}" class="btn btn-sm btn-delete" onclick="return confirm('Are you sure you want to delete this quote?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <div class="text-center btn-add">
        <a href="/home" class="btn btn-success">➕ Add New Quote</a>
    </div>
</div>

</body>
</html>

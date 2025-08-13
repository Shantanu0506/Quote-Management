<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Quote</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #f6f9fc, #ddeffd);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .container {
            margin-top: 60px;
            background-color: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
            max-width: 600px;
        }

        h1 {
            text-align: center;
            color: #333;
        }

        label {
            font-weight: 500;
        }

        .btn-update {
            background-color: #007bff;
            color: white;
        }

        .btn-back {
            margin-left: 10px;
        }
    </style>
</head>
<body>

    <div class="container">
        <h1>Edit Quote</h1>
        <hr>

        <form action="/updateQuote" method="post">
            <input type="hidden" name="id" value="${quote.id}" />

            <div class="mb-3">
                <label>Author:</label>
                <input type="text" class="form-control" name="author" value="${quote.author}" required>
            </div>

            <div class="mb-3">
                <label>Quote Content:</label>
                <textarea class="form-control" name="content" rows="4" required>${quote.content}</textarea>
            </div>

            <div class="mb-3">
                <label>Category:</label>
                <input type="text" class="form-control" name="category" value="${quote.category}" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-update">✏️ Update Quote</button>
                <a href="/viewQuote" class="btn btn-secondary btn-back">↩️ Back</a>
            </div>
        </form>
    </div>

</body>
</html>

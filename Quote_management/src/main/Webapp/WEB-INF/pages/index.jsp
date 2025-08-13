<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Quotes</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background: linear-gradient(to right, #fceabb, #f8b500);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .container {
        margin-top: 80px;
        background-color: white;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0px 0px 15px rgba(0,0,0,0.2);
        max-width: 600px;
    }

    h1, h2 {
        text-align: center;
        color: #333;
    }

    label {
        font-weight: bold;
    }

    button a {
        color: white;
        text-decoration: none;
    }

    .btn-custom {
        background-color: #28a745;
        border: none;
    }

    .btn-custom:hover {
        background-color: #218838;
    }
</style>
</head>
<body>

    <div class="container">
        <h2>Welcome to Quote Management System</h2>
        <h1>Motivational Quotes</h1>
        <hr>

        <form action="/saveQuote" method="post">
            <div class="mb-3">
                <label>Author:</label>
                <input type="text" class="form-control" name="author" required>
            </div>

            <div class="mb-3">
                <label>Quote Content:</label>
                <textarea class="form-control" name="content" rows="4" required></textarea>
            </div>

            <div class="mb-3">
                <label>Category:</label>
                <input type="text" class="form-control" name="category" required>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-custom text-white">💾 Save Quote</button>
                <a href="/viewQuote" class="btn btn-primary ms-3">📖 View All Quotes</a>
            </div>
        </form>
    </div>

</body>
</html>

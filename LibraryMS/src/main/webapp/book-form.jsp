<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Details - Library MS</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-bg: #0f172a;
            --card-bg: #1e293b;
            --accent-color: #38bdf8;
            --text-main: #f8fafc;
            --text-dim: #94a3b8;
            --hover-bg: #334155;
            --glass: rgba(255, 255, 255, 0.05);
            --danger: #ef4444;
            --success: #22c55e;
            --warning: #f59e0b;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-bg);
            color: var(--text-main);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 2rem;
        }

        .container {
            width: 100%;
            max-width: 500px;
            background: var(--glass);
            backdrop-filter: blur(10px);
            padding: 2.5rem;
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            font-size: 1.75rem;
            font-weight: 600;
            margin: 0 0 1.5rem 0;
            text-align: center;
            background: linear-gradient(to right, #38bdf8, #818cf8);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .form-group {
            margin-bottom: 1.25rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--text-dim);
            font-size: 0.85rem;
            font-weight: 600;
        }

        .form-group input {
            width: 100%;
            padding: 0.75rem 1rem;
            background: rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: var(--text-main);
            font-family: inherit;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--accent-color);
            background: rgba(0, 0, 0, 0.3);
            box-shadow: 0 0 0 4px rgba(56, 189, 248, 0.1);
        }

        .btn-submit {
            width: 100%;
            padding: 0.75rem;
            background: var(--accent-color);
            color: var(--primary-bg);
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            filter: brightness(1.1);
            box-shadow: 0 10px 15px -3px rgba(56, 189, 248, 0.3);
        }

        .cancel-link {
            display: block;
            text-align: center;
            margin-top: 1.25rem;
            color: var(--text-dim);
            text-decoration: none;
            font-size: 0.9rem;
            transition: color 0.2s;
        }

        .cancel-link:hover {
            color: var(--danger);
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>
            <c:if test="${book != null}">Edit Book</c:if>
            <c:if test="${book == null}">New Book</c:if>
        </h2>
        
        <form action="books?action=<c:out value="${book != null ? 'update' : 'insert'}" />" method="post">
            <c:if test="${book != null}">
                <input type="hidden" name="id" value="<c:out value='${book.id}' />" />
            </c:if>

            <div class="form-group">
                <label>Book Title</label>
                <input type="text" name="title" value="<c:out value='${book.title}' />" required />
            </div>
            
            <div class="form-group">
                <label>Author</label>
                <input type="text" name="author" value="<c:out value='${book.author}' />" required />
            </div>

            <div class="form-group">
                <label>ISBN Identifier</label>
                <input type="text" name="isbn" value="<c:out value='${book.isbn}' />" required />
            </div>

            <div class="form-group">
                <label>Genre/Category</label>
                <input type="text" name="category" value="<c:out value='${book.category}' />" required />
            </div>

            <div class="form-group">
                <label>Total Quantity</label>
                <input type="number" name="quantity" value="<c:out value='${book.quantity}' />" required min="1" />
            </div>

            <button type="submit" class="btn-submit">
                <c:out value="${book != null ? 'Update Record' : 'Add to Collection'}" />
            </button>
        </form>
        <a href="books" class="cancel-link">Discard Changes</a>
    </div>
</body>
</html>


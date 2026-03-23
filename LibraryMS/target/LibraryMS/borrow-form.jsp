<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issue Book</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f7f6; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 400px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group select, .form-group input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn { width: 100%; padding: 10px; background-color: #2ecc71; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 1em; }
        .btn:hover { background-color: #27ae60; }
        .cancel-link { display: block; text-align: center; margin-top: 15px; color: #e74c3c; text-decoration: none; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Issue Book</h2>
        <form action="borrows?action=issue" method="post">
            <div class="form-group">
                <label>Select Book</label>
                <select name="bookId" required>
                    <c:forEach var="book" items="${books}">
                        <c:if test="${book.available > 0}">
                            <option value="${book.id}">${book.title} (Available: ${book.available})</option>
                        </c:if>
                    </c:forEach>
                </select>
            </div>
            
            <div class="form-group">
                <label>Select Member</label>
                <select name="memberId" required>
                    <c:forEach var="member" items="${members}">
                        <option value="${member.id}">${member.name} (${member.email})</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Due Date</label>
                <input type="date" name="dueDate" required />
            </div>

            <button type="submit" class="btn">Issue Book</button>
        </form>
        <a href="borrows" class="cancel-link">Cancel</a>
    </div>
</body>
</html>

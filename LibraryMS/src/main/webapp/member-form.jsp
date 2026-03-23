<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Form</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f7f6; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 400px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn { width: 100%; padding: 10px; background-color: #2ecc71; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 1em; }
        .btn:hover { background-color: #27ae60; }
        .cancel-link { display: block; text-align: center; margin-top: 15px; color: #e74c3c; text-decoration: none; }
    </style>
</head>
<body>
    <div class="card">
        <h2>
            <c:if test="${member != null}">Edit Member</c:if>
            <c:if test="${member == null}">New Member Registration</c:if>
        </h2>
        
        <c:if test="${member != null}">
            <form action="members?action=update" method="post">
                <input type="hidden" name="id" value="<c:out value='${member.id}' />" />
        </c:if>
        <c:if test="${member == null}">
            <form action="members?action=insert" method="post">
        </c:if>

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="<c:out value='${member.name}' />" required="required" />
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" value="<c:out value='${member.email}' />" required="required" />
            </div>
            <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" value="<c:out value='${member.phone}' />" />
            </div>
            <div class="form-group">
                <label>Address</label>
                <textarea name="address" rows="3"><c:out value='${member.address}' /></textarea>
            </div>

            <button type="submit" class="btn">Save</button>
        </form>
        <a href="members" class="cancel-link">Cancel</a>
    </div>
</body>
</html>

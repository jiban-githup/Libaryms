<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Borrow Records - Library MS</title>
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
            padding: 2rem;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            background: var(--glass);
            backdrop-filter: blur(10px);
            padding: 2rem;
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        h2 {
            font-size: 2rem;
            font-weight: 600;
            margin: 0;
            background: linear-gradient(to right, #38bdf8, #818cf8);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            gap: 0.5rem;
            font-size: 0.9rem;
        }

        .btn-back {
            background: var(--hover-bg);
            color: var(--text-main);
        }

        .btn-add {
            background: var(--accent-color);
            color: var(--primary-bg);
        }

        .btn:hover {
            transform: translateY(-2px);
            filter: brightness(1.1);
        }

        .table-container {
            overflow-x: auto;
            border-radius: 16px;
            background: rgba(0, 0, 0, 0.2);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background: rgba(255, 255, 255, 0.03);
            padding: 1rem;
            color: var(--text-dim);
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.05em;
        }

        td {
            padding: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        tr:hover {
            background: rgba(255, 255, 255, 0.02);
        }

        .badge {
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .status-issued { background: rgba(245, 158, 11, 0.1); color: var(--warning); }
        .status-returned { background: rgba(34, 197, 94, 0.1); color: var(--success); }
        
        .actions {
            display: flex;
            gap: 0.75rem;
        }

        .btn-return {
            background: var(--warning);
            color: var(--primary-bg);
            padding: 0.4rem 0.8rem;
            font-size: 0.75rem;
        }

    </style>
</head>
<body>
    <div class="container">
        <div class="header-actions">
            <div>
                <h2>Borrowing Records</h2>
                <p style="color: var(--text-dim); margin-top: 0.5rem;">Circulation tracking system</p>
            </div>
            <div style="display: flex; gap: 1rem;">
                <a href="index.jsp" class="btn btn-back">← Dashboard</a>
                <a href="borrows?action=new" class="btn btn-add">+ Issue Book</a>
            </div>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Book Title</th>
                        <th>Member Name</th>
                        <th>Issue Date</th>
                        <th>Due Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="record" items="${listRecords}">
                        <tr>
                            <td><span style="color: var(--text-dim);">#<c:out value="${record.id}" /></span></td>
                            <td style="font-weight: 600;"><c:out value="${record.book.title}" /></td>
                            <td><c:out value="${record.member.name}" /></td>
                            <td><c:out value="${record.issueDate}" /></td>
                            <td><c:out value="${record.dueDate}" /></td>
                            <td>
                                <span class="badge status-${record.status.toLowerCase()}">
                                    <c:out value="${record.status}" />
                                </span>
                            </td>
                            <td>
                                <div class="actions">
                                    <c:if test="${record.status == 'ISSUED'}">
                                        <a href="borrows?action=return&id=<c:out value='${record.id}' />" 
                                           class="btn btn-return" onclick="return confirm('Confirm book return?')">Return</a>
                                    </c:if>
                                    <c:if test="${record.status == 'RETURNED'}">
                                        <span style="color: var(--text-dim); font-size: 0.75rem;">
                                            Ret: <c:out value="${record.returnDate}" />
                                        </span>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>


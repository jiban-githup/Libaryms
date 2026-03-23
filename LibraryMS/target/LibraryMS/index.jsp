<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management System - Dashboard</title>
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
            overflow: hidden;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            padding: 2rem;
            background: var(--glass);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        header {
            text-align: center;
            margin-bottom: 3rem;
        }

        header h1 {
            font-size: 2.5rem;
            font-weight: 600;
            margin: 0;
            background: linear-gradient(to right, #38bdf8, #818cf8);
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        header p {
            color: var(--text-dim);
            margin-top: 0.5rem;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
        }

        .card {
            background-color: var(--card-bg);
            padding: 2rem;
            border-radius: 20px;
            text-decoration: none;
            color: inherit;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid transparent;
            display: flex;
            flex-direction: column;
            gap: 1rem;
            position: relative;
            overflow: hidden;
        }

        .card:hover {
            transform: translateY(-5px);
            background-color: var(--hover-bg);
            border-color: var(--accent-color);
            box-shadow: 0 10px 20px -5px rgba(56, 189, 248, 0.2);
        }

        .card h2 {
            margin: 0;
            font-size: 1.5rem;
            color: var(--accent-color);
        }

        .card p {
            margin: 0;
            color: var(--text-dim);
            font-size: 0.95rem;
            line-height: 1.5;
        }

        .card-footer {
            margin-top: auto;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            font-weight: 600;
            font-size: 0.85rem;
            color: var(--accent-color);
            opacity: 0;
            transform: translateX(-10px);
            transition: all 0.3s ease;
        }

        .card:hover .card-footer {
            opacity: 1;
            transform: translateX(0);
        }

        .card-footer span {
            margin-right: 5px;
        }

        .icon-bg {
            position: absolute;
            top: -10px;
            right: -10px;
            font-size: 4rem;
            opacity: 0.03;
            pointer-events: none;
            transition: opacity 0.3s ease;
        }

        .card:hover .icon-bg {
            opacity: 0.08;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Library Management</h1>
            <p>Admin Control Dashboard</p>
        </header>

        <div class="dashboard-grid">
            <!-- Books Management -->
            <a href="books.jsp" class="card">
                <div class="icon-bg">📚</div>
                <h2>Manage Books</h2>
                <p>View, add, edit and maintain the library's collection of books.</p>
                <div class="card-footer">
                    <span>EXPLORE</span> →
                </div>
            </a>

            <!-- Members Management -->
            <a href="members.jsp" class="card">
                <div class="icon-bg">👥</div>
                <h2>Manage Members</h2>
                <p>Register new members and manage existing patron records.</p>
                <div class="card-footer">
                    <span>VIEW ALL</span> →
                </div>
            </a>

            <!-- Borrows Management -->
            <a href="borrows.jsp" class="card">
                <div class="icon-bg">🔄</div>
                <h2>Borrowing Activity</h2>
                <p>Track book loans, returns, and manage member transactions.</p>
                <div class="card-footer">
                    <span>TRACK</span> →
                </div>
            </a>
        </div>
    </div>
</body>
</html>
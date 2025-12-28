<%@page import="java.util.List"%>
<%@page import="com.EventAggregator.model.EventManagerModel"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String statusFilter = request.getParameter("statusFilter");
    if (statusFilter == null || statusFilter.isEmpty()) {
        statusFilter = "ALL";
    }
    List<EventManagerModel> allManagers = (List<EventManagerModel>) request.getAttribute("allManagers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Event Managers</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        /* --- BASE & THEME VARIABLES --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        :root {
            --background: #0c0c0c;
            --card-bg: rgba(20, 20, 20, 0.75);
            --border-color: rgba(255, 255, 255, 0.1);
            --text-primary: #ffffff;
            --text-secondary: rgba(255, 255, 255, 0.7);
            --primary-color: #4a4af0;
            --primary-color-hover: #6a6aff;
            --card-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            /* Status Colors */
            --status-approved-bg: rgba(0, 210, 106, 0.15);
            --status-approved-text: #00d26a;
            --status-pending-bg: rgba(255, 170, 0, 0.15);
            --status-pending-text: #ffaa00;
            --status-rejected-bg: rgba(255, 71, 87, 0.15);
            --status-rejected-text: #ff4757;
            --status-blocked-bg: rgba(131, 149, 167, 0.15);
            --status-blocked-text: #8395a7;
        }

        .light-theme {
            --background: #f0f2f5;
            --card-bg: rgba(255, 255, 255, 0.9);
            --border-color: rgba(0, 0, 0, 0.1);
            --text-primary: #1c1e21;
            --text-secondary: #555;
            --primary-color: #3b3bff;
            --primary-color-hover: #5c5cff;
            --card-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
             /* Status Colors Light */
            --status-approved-bg: rgba(0, 210, 106, 0.2);
            --status-pending-bg: rgba(255, 170, 0, 0.2);
            --status-rejected-bg: rgba(255, 71, 87, 0.2);
            --status-blocked-bg: rgba(131, 149, 167, 0.2);
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--background);
            color: var(--text-primary);
            min-height: 100vh;
            transition: background-color 0.5s ease;
        }

        /* --- ANIMATED BACKGROUND --- */
        .gradient-background { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 1; overflow: hidden; }
        .gradient-sphere { position: absolute; border-radius: 50%; filter: blur(120px); opacity: 0.6; }
        .sphere-1 { width: 40vw; height: 40vw; background: linear-gradient(40deg, rgba(74, 74, 240, 0.6), rgba(98, 216, 249, 0.4)); top: -10%; left: -10%; animation: float-1 15s ease-in-out infinite alternate; }
        .sphere-2 { width: 45vw; height: 45vw; background: linear-gradient(240deg, rgba(176, 72, 255, 0.6), rgba(0, 183, 255, 0.4)); bottom: -20%; right: -10%; animation: float-2 18s ease-in-out infinite alternate; }
        @keyframes float-1 { 100% { transform: translate(10%, 10%) scale(1.1); } }
        @keyframes float-2 { 100% { transform: translate(-10%, -5%) scale(1.15); } }
        .light-theme .gradient-background { display: none; }

        /* --- PAGE LAYOUT & HEADER --- */
        .page-container { position: relative; z-index: 10; width: 100%; max-width: 1400px; margin: 0 auto; padding: 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; padding: 20px 0; margin-bottom: 30px; border-bottom: 1px solid var(--border-color); }
        .page-title { font-size: 2.2rem; font-weight: 700; color: var(--text-primary); display: flex; align-items: center; gap: 15px; }
        .back-btn { padding: 12px 24px; background: transparent; color: var(--text-primary); border: 1px solid var(--border-color); border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; display: flex; align-items: center; gap: 8px; text-decoration: none; }
        .back-btn:hover { background: var(--primary-color); border-color: var(--primary-color); color: white; transform: translateY(-2px); }

        /* --- FILTER BAR --- */
        .filter-bar { display: flex; justify-content: center; gap: 10px; margin-bottom: 30px; flex-wrap: wrap; }
        .filter-bar button { padding: 10px 20px; border: 1px solid var(--border-color); border-radius: 8px; background: rgba(255,255,255,0.05); color: var(--text-secondary); font-size: 14px; cursor: pointer; transition: all 0.3s ease; }
        .filter-bar button.active { background: var(--primary-color); color: white; font-weight: bold; border-color: var(--primary-color); }
        .filter-bar button:hover:not(.active) { background: rgba(255,255,255,0.1); border-color: var(--primary-color); color: var(--text-primary); }
        
        /* --- MANAGER LIST (TABLE REPLACEMENT) --- */
        .manager-list { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); box-shadow: var(--card-shadow); overflow: hidden; }
        .list-header, .manager-row { display: grid; grid-template-columns: 2fr 3fr 1fr 2fr 1fr; align-items: center; padding: 15px 25px; gap: 15px; }
        .list-header { background: rgba(255,255,255,0.05); color: var(--text-secondary); font-weight: 600; border-bottom: 1px solid var(--border-color); }
        .manager-row:not(:last-child) { border-bottom: 1px solid var(--border-color); }
        .manager-row:hover { background: rgba(255,255,255,0.03); }
        .cell-label { display: none; }

        /* --- STATUS BADGES --- */
        .status-badge { padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: bold; text-align: center; }
        .status-PENDING { background: var(--status-pending-bg); color: var(--status-pending-text); }
        .status-APPROVED { background: var(--status-approved-bg); color: var(--status-approved-text); }
        .status-REJECTED { background: var(--status-rejected-bg); color: var(--status-rejected-text); }
        .status-BLOCKED { background: var(--status-blocked-bg); color: var(--status-blocked-text); }
        
        /* --- FORM ELEMENTS IN LIST --- */
        .status-form { display: flex; gap: 10px; align-items: center; }
        .status-form select { width: 100%; padding: 8px; background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 6px; color: var(--text-primary); -webkit-appearance: none; appearance: none; }
        .action-btn { padding: 8px 16px; border-radius: 6px; border: none; font-weight: 600; cursor: pointer; transition: all 0.3s ease; }
        .update-btn { background: var(--primary-color); color: white; }
        .update-btn:hover { background: var(--primary-color-hover); }
        .block-btn { background: var(--status-rejected-text); color: white; }
        .unblock-btn { background: var(--status-approved-text); color: white; }
        
        /* --- DARK MODE TOGGLE --- */
        .darkmode { position: fixed; bottom: 1.5rem; left: 1.5rem; font-size: 1.5rem; width: 50px; height: 50px; border-radius: 50%; border: 1px solid var(--primary-color); box-shadow: 0 0 1rem -0.25rem var(--primary-color); color: var(--primary-color); background: var(--card-bg); cursor: pointer; transition: all 0.25s; z-index: 100; display: flex; align-items: center; justify-content: center; }
        .darkmode:hover { box-shadow: 0 0 1rem -0.25rem var(--primary-color), inset 0 0 1rem -0.25rem var(--primary-color); }

        /* --- RESPONSIVE DESIGN --- */
        @media (max-width: 992px) {
            .list-header { display: none; }
            .manager-row { grid-template-columns: 1fr 1fr; border: 1px solid var(--border-color); border-radius: 12px; margin-bottom: 15px; padding: 20px; }
            .manager-row > div { grid-column: span 1; }
            .manager-row .cell-email { grid-column: span 2; }
            .manager-row .cell-status-update { grid-column: span 2; }
            .manager-row .cell-block-toggle { grid-column: span 2; }
            .cell-label { display: block; font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 5px; }
        }
        @media (max-width: 576px) {
            .manager-row { grid-template-columns: 1fr; }
            .manager-row > div { grid-column: span 1; }
            .manager-row .cell-email { grid-column: span 1; }
            .manager-row .cell-status-update { grid-column: span 1; }
            .manager-row .cell-block-toggle { grid-column: span 1; }
        }

    </style>
</head>
<body>
    <div class="gradient-background">
        <div class="gradient-sphere sphere-1"></div>
        <div class="gradient-sphere sphere-2"></div>
    </div>

    <div class="page-container">
        <header class="page-header">
            <h1 class="page-title">
                <i class="fas fa-users-cog"></i>Manage Event Managers
            </h1>
            <a href="dashboard" class="back-btn">
                <i class="fas fa-arrow-left"></i>Back to Dashboard
            </a>
        </header>

        <form method="GET" action="manageEventManagers" class="filter-bar">
            <button name="statusFilter" value="ALL" class="<%= statusFilter.equals("ALL") ? "active" : "" %>">All Managers</button>
            <button name="statusFilter" value="PENDING" class="<%= statusFilter.equals("PENDING") ? "active" : "" %>">Pending</button>
            <button name="statusFilter" value="APPROVED" class="<%= statusFilter.equals("APPROVED") ? "active" : "" %>">Approved</button>
            <button name="statusFilter" value="REJECTED" class="<%= statusFilter.equals("REJECTED") ? "active" : "" %>">Rejected</button>
            <button name="statusFilter" value="BLOCKED" class="<%= statusFilter.equals("BLOCKED") ? "active" : "" %>">Blocked</button>
        </form>

        <div class="manager-list">
            <div class="list-header">
                <div>Name</div>
                <div>Email</div>
                <div>Status</div>
                <div>Change Status</div>
                <div>Action</div>
            </div>

            <%
                for (EventManagerModel manager : allManagers) {
                    if (statusFilter.equals("ALL") || manager.getManager_status().equalsIgnoreCase(statusFilter)) {
            %>
                <div class="manager-row">
                    <div>
                        <span class="cell-label">Name</span>
                        <%= manager.getManager_name() %>
                    </div>
                    <div class="cell-email">
                        <span class="cell-label">Email</span>
                        <%= manager.getManager_email() %>
                    </div>
                    <div>
                        <span class="cell-label">Status</span>
                        <span class="status-badge status-<%= manager.getManager_status() %>">
                            <%= manager.getManager_status() %>
                        </span>
                    </div>
                    <div class="cell-status-update">
                        <span class="cell-label">Change Status</span>
                        <form action="changeStatus" method="POST" class="status-form">
                            <input type="hidden" name="manager_email" value="<%= manager.getManager_email() %>" />
                            <select name="newStatus">
                                <option value="PENDING" <%= "PENDING".equals(manager.getManager_status()) ? "selected" : "" %>>Pending</option>
                                <option value="APPROVED" <%= "APPROVED".equals(manager.getManager_status()) ? "selected" : "" %>>Approve</option>
                                <option value="REJECTED" <%= "REJECTED".equals(manager.getManager_status()) ? "selected" : "" %>>Reject</option>
                            </select>
                            <button type="submit" class="action-btn update-btn">Update</button>
                        </form>
                    </div>
                    <div class="cell-block-toggle">
                        <span class="cell-label">Action</span>
                        <form action="toggleBlock" method="POST">
                            <input type="hidden" name="manager_email" value="<%= manager.getManager_email() %>" />
                            <input type="hidden" name="current_status" value="<%= manager.getManager_status() %>" />
                            <% if ("BLOCKED".equals(manager.getManager_status())) { %>
                                <button type="submit" class="action-btn unblock-btn" name="action" value="unblock">Unblock</button>
                            <% } else { %>
                                <button type="submit" class="action-btn block-btn" name="action" value="block">Block</button>
                            <% } %>
                        </form>
                    </div>
                </div>
            <%
                    }
                }
            %>
        </div>
    </div>

    <button class="darkmode fas fa-moon"></button>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const darkModeToggle = document.querySelector(".darkmode");
            if(darkModeToggle) {
                darkModeToggle.addEventListener("click", function () {
                    document.body.classList.toggle("light-theme");
                    this.classList.toggle("fa-moon");
                    this.classList.toggle("fa-sun");
                });
            }
        });
    </script>
</body>
</html>
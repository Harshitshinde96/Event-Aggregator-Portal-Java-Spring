<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Event Aggregator - Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <style>
        /* --- BASE & THEME VARIABLES --- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --background: #0c0c0c;
            --card-bg: rgba(20, 20, 20, 0.75);
            --border-color: rgba(255, 255, 255, 0.1);
            --text-primary: #ffffff;
            --text-secondary: rgba(255, 255, 255, 0.7);
            --primary-color: #4a4af0;
            --primary-color-hover: #6a6aff;
            --role-btn-bg: rgba(255, 255, 255, 0.05);
            --card-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            --success-color: #00d26a;
            --warning-color: #ffaa00;
        }

        .light-theme {
            --background: #f0f2f5;
            --card-bg: rgba(255, 255, 255, 0.9);
            --border-color: rgba(0, 0, 0, 0.1);
            --text-primary: #1c1e21;
            --text-secondary: #555;
            --primary-color: #3b3bff;
            --primary-color-hover: #5c5cff;
            --role-btn-bg: rgba(0, 0, 0, 0.05);
            --card-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--background);
            color: var(--text-primary);
            min-height: 100vh;
            transition: background-color 0.5s ease;
            overflow-x: hidden;
        }

        /* --- ANIMATED BACKGROUND --- */
        .gradient-background {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
            overflow: hidden;
        }

        .gradient-sphere {
            position: absolute;
            border-radius: 50%;
            filter: blur(120px);
            opacity: 0.6;
        }

        .sphere-1 {
            width: 40vw;
            height: 40vw;
            background: linear-gradient(40deg, rgba(74, 74, 240, 0.6), rgba(98, 216, 249, 0.4));
            top: -10%;
            left: -10%;
            animation: float-1 15s ease-in-out infinite alternate;
        }

        .sphere-2 {
            width: 45vw;
            height: 45vw;
            background: linear-gradient(240deg, rgba(176, 72, 255, 0.6), rgba(0, 183, 255, 0.4));
            bottom: -20%;
            right: -10%;
            animation: float-2 18s ease-in-out infinite alternate;
        }

        @keyframes float-1 {
            100% { transform: translate(10%, 10%) scale(1.1); }
        }
        @keyframes float-2 {
            100% { transform: translate(-10%, -5%) scale(1.15); }
        }

        .light-theme .gradient-background {
            display: none;
        }

        /* --- ADMIN DASHBOARD LAYOUT --- */
        .admin-container {
            position: relative;
            z-index: 10;
            min-height: 100vh;
            padding: 20px;
        }

        /* Header */
        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            margin-bottom: 30px;
            border-bottom: 1px solid var(--border-color);
        }

        .admin-logo {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .logo-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            box-shadow: 0 4px 15px rgba(74, 74, 240, 0.3);
        }

        .admin-title {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-primary);
        }

        .admin-subtitle {
            font-size: 1rem;
            color: var(--text-secondary);
            margin-left: 10px;
        }

        /* Logout Button */
        .logout-btn {
            padding: 12px 24px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover));
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(74, 74, 240, 0.3);
            text-decoration: none;
        }

        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(74, 74, 240, 0.4);
        }

        /* Dashboard Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        /* Feature Cards */
        .feature-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 30px;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            box-shadow: var(--card-shadow);
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
            text-decoration: none;
            display: block;
            color: inherit;
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--primary-color-hover));
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
            text-decoration: none;
            color: inherit;
        }

        .feature-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(74, 74, 240, 0.3);
        }

        .feature-title {
            font-size: 1.4rem;
            font-weight: 600;
            margin-bottom: 10px;
            color: var(--text-primary);
        }

        .feature-description {
            color: var(--text-secondary);
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .feature-stats {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .stat-label {
            color: var(--text-secondary);
            font-size: 0.9rem;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 30px;
        }

        .action-btn {
            padding: 15px 20px;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 12px;
            color: var(--text-primary);
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            backdrop-filter: blur(10px);
            text-decoration: none;
            justify-content: center;
        }

        .action-btn:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            text-decoration: none;
        }

        /* DARK MODE TOGGLE */
        .darkmode {
            position: fixed;
            bottom: 1.5rem;
            left: 1.5rem;
            font-size: 1.5rem;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            border: 1px solid var(--primary-color);
            box-shadow: 0 0 1rem -0.25rem var(--primary-color);
            color: var(--primary-color);
            background: var(--card-bg);
            cursor: pointer;
            transition: all 0.25s;
            z-index: 100;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .darkmode:hover {
            box-shadow: 0 0 1rem -0.25rem var(--primary-color),
                        inset 0 0 1rem -0.25rem var(--primary-color);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .admin-header {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }

            .dashboard-grid {
                grid-template-columns: 1fr;
            }

            .admin-title {
                font-size: 1.5rem;
            }
        }

        /* Animation */
        @keyframes slideInFromTop {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .feature-card {
            animation: slideInFromTop 0.6s ease-out;
        }

        .feature-card:nth-child(1) { animation-delay: 0.1s; }
        .feature-card:nth-child(2) { animation-delay: 0.2s; }
        .feature-card:nth-child(3) { animation-delay: 0.3s; }
    </style>
</head>
<body>
    <div class="gradient-background">
        <div class="gradient-sphere sphere-1"></div>
        <div class="gradient-sphere sphere-2"></div>
    </div>

    <div class="admin-container">
        <!-- Header -->
        <div class="admin-header">
            <div class="admin-logo">
                <div class="logo-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div>
                    <h1 class="admin-title">Event Aggregator</h1>
                    <span class="admin-subtitle">Admin Panel</span>
                </div>
            </div>
            <a class="logout-btn" href="logout">
                <i class="fas fa-sign-out-alt"></i>
                Logout
            </a>
        </div>

        <!-- Dashboard Features -->
        <div class="dashboard-grid">
            <!-- View All Events Card -->
            <a class="feature-card" href="viewAllEvents">
                <div class="feature-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <h3 class="feature-title">View All Events</h3>
                <p class="feature-description">
                    Manage and monitor all campus events. View event details, dates, locations, and attendance statistics.
                </p>
                <div class="feature-stats">
                    <div>
                        <div class="stat-number">24</div>
                        <div class="stat-label">Active Events</div>
                    </div>
                    <i class="fas fa-arrow-right" style="color: var(--primary-color);"></i>
                </div>
            </a>

            <!-- Event Managers Card -->
            <a class="feature-card" href="manageEventManagers">
                <div class="feature-icon">
                    <i class="fas fa-users-cog"></i>
                </div>
                <h3 class="feature-title">Event Managers</h3>
                <p class="feature-description">
                    Manage registered event managers. Approve new registrations and monitor manager activities.
                </p>
                <div class="feature-stats">
                    <div>
                        <div class="stat-number">15</div>
                        <div class="stat-label">Registered</div>
                    </div>
                    <i class="fas fa-arrow-right" style="color: var(--primary-color);"></i>
                </div>
            </a>

            <!-- Students Card -->
            <a class="feature-card" href="registeredStudents">
                <div class="feature-icon">
                    <i class="fas fa-user-graduate"></i>
                </div>
                <h3 class="feature-title">Registered Students</h3>
                <p class="feature-description">
                    View all student accounts, their event participation, and manage student registrations.
                </p>
                <div class="feature-stats">
                    <div>
                        <div class="stat-number">342</div>
                        <div class="stat-label">Students</div>
                    </div>
                    <i class="fas fa-arrow-right" style="color: var(--primary-color);"></i>
                </div>
            </a>
        </div>

        <!-- Quick Actions -->
        <div class="quick-actions">
            <a class="action-btn" href="admin/events">
                <i class="fas fa-calendar-week"></i>
                Manage Events
            </a>
            <a class="action-btn" href="admin/managers">
                <i class="fas fa-user-tie"></i>
                Manage Event Managers
            </a>
            <a class="action-btn" href="admin/students">
                <i class="fas fa-users"></i>
                Manage Students
            </a>
            <a class="action-btn" href="admin/reports">
                <i class="fas fa-chart-bar"></i>
                Generate Reports
            </a>
        </div>

        <!-- Dark Mode Toggle -->
        <button class="darkmode fas fa-moon"></button>
    </div>

    <script>
        // Dark Mode Toggle
        document.addEventListener("DOMContentLoaded", function () {
            const darkModeToggle = document.querySelector(".darkmode");
            
            darkModeToggle.addEventListener("click", function () {
                document.body.classList.toggle("light-theme");
                this.classList.toggle("fa-moon");
                this.classList.toggle("fa-sun");
            });
        });
    </script>
</body>
</html>
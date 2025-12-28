<%@page import="com.EventAggregator.model.EventsModel"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
    EventsModel event = (EventsModel) request.getAttribute("event");
    if (event == null) {
        // Redirect if no event data is found
        response.sendRedirect(request.getContextPath() + "/manager/viewEvents");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Event Details - <%= event.getTitle() %></title>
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
            --danger-color: #ff4757;
            --danger-color-hover: #ff6b81;
            --card-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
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
        }

        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--background);
            color: var(--text-primary);
            min-height: 100vh;
            transition: background-color 0.5s ease;
            padding: 20px;
        }

        /* --- ANIMATED BACKGROUND --- */
        .gradient-background { position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 1; overflow: hidden; }
        .gradient-sphere { position: absolute; border-radius: 50%; filter: blur(120px); opacity: 0.6; }
        .sphere-1 { width: 40vw; height: 40vw; background: linear-gradient(40deg, rgba(74, 74, 240, 0.6), rgba(98, 216, 249, 0.4)); top: -10%; left: -10%; animation: float-1 15s ease-in-out infinite alternate; }
        .sphere-2 { width: 45vw; height: 45vw; background: linear-gradient(240deg, rgba(176, 72, 255, 0.6), rgba(0, 183, 255, 0.4)); bottom: -20%; right: -10%; animation: float-2 18s ease-in-out infinite alternate; }
        @keyframes float-1 { 100% { transform: translate(10%, 10%) scale(1.1); } }
        @keyframes float-2 { 100% { transform: translate(-10%, -5%) scale(1.15); } }
        .light-theme .gradient-background { display: none; }

        /* --- PAGE LAYOUT & MAIN CARD --- */
        .page-container { position: relative; z-index: 10; width: 100%; max-width: 900px; margin: 20px auto; }
        .event-details-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            box-shadow: var(--card-shadow);
            overflow: hidden;
        }

        /* --- CARD HEADER --- */
        .card-header { padding: 30px; border-bottom: 1px solid var(--border-color); }
        .back-btn { display: inline-flex; align-items: center; gap: 8px; padding: 8px 16px; background: rgba(255,255,255,0.05); color: var(--text-secondary); border: 1px solid var(--border-color); border-radius: 8px; font-size: 14px; text-decoration: none; transition: all 0.3s ease; margin-bottom: 20px; }
        .back-btn:hover { background: var(--primary-color); color: white; border-color: var(--primary-color); }
        .event-title { font-size: 2.5rem; font-weight: 700; color: var(--text-primary); margin-bottom: 10px; }
        .event-type-badge { display: inline-block; background: var(--primary-color); color: white; padding: 5px 15px; border-radius: 20px; font-size: 0.9rem; font-weight: 500; }

        /* --- INFO SECTIONS --- */
        .info-section { padding: 30px; }
        .info-section:not(:last-child) { border-bottom: 1px solid var(--border-color); }
        .section-title { font-size: 1rem; font-weight: 600; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 1px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }
        .info-value { font-size: 1.1rem; line-height: 1.7; color: var(--text-primary); }
        .details-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 25px; }
        .info-label { font-weight: 600; color: var(--text-secondary); margin-bottom: 8px; }

        /* --- ACTION BUTTONS --- */
        .action-btn { display: inline-flex; align-items: center; gap: 8px; padding: 12px 24px; border-radius: 8px; border: none; font-weight: 600; cursor: pointer; text-decoration: none; transition: all 0.3s ease; }
        .btn-primary { background: var(--primary-color); color: white; }
        .btn-primary:hover { background: var(--primary-color-hover); }
        .btn-danger { background: var(--danger-color); color: white; }
        .btn-danger:hover { background: var(--danger-color-hover); }

        /* --- DARK MODE TOGGLE --- */
        .darkmode { position: fixed; bottom: 1.5rem; left: 1.5rem; font-size: 1.5rem; width: 50px; height: 50px; border-radius: 50%; border: 1px solid var(--primary-color); box-shadow: 0 0 1rem -0.25rem var(--primary-color); color: var(--primary-color); background: var(--card-bg); cursor: pointer; transition: all 0.25s; z-index: 100; display: flex; align-items: center; justify-content: center; }
        .darkmode:hover { box-shadow: 0 0 1rem -0.25rem var(--primary-color), inset 0 0 1rem -0.25rem var(--primary-color); }

    </style>
</head>
<body>
    <div class="gradient-background">
        <div class="gradient-sphere sphere-1"></div>
        <div class="gradient-sphere sphere-2"></div>
    </div>

    <div class="page-container">
        <div class="event-details-card">
            <header class="card-header">
                <a href="<%= request.getContextPath() %>/manager/viewEvents" class="back-btn">
                    <i class="fas fa-arrow-left"></i>Back to Events
                </a>
                <h1 class="event-title"><%= event.getTitle() %></h1>
                <span class="event-type-badge"><%= event.getType() %></span>
            </header>

            <section class="info-section">
                <h2 class="section-title"><i class="fas fa-align-left"></i>Description</h2>
                <p class="info-value"><%= event.getDescription() %></p>
            </section>

            <section class="info-section">
                <h2 class="section-title"><i class="fas fa-calendar-alt"></i>Event Timeline</h2>
                <div class="details-grid">
                    <div>
                        <div class="info-label">Start Date</div>
                        <div class="info-value"><%= event.getStartDate() %></div>
                    </div>
                    <div>
                        <div class="info-label">End Date</div>
                        <div class="info-value"><%= event.getEndDate() %></div>
                    </div>
                    <div>
                        <div class="info-label">Registration Deadline</div>
                        <div class="info-value"><%= event.getRegDeadline() %></div>
                    </div>
                </div>
            </section>

            <section class="info-section">
                <h2 class="section-title"><i class="fas fa-info-circle"></i>Further Details</h2>
                <div class="details-grid">
                    <div>
                        <div class="info-label">Organizer</div>
                        <div class="info-value"><%= event.getSource() %></div>
                    </div>
                    <div>
                        <div class="info-label">Location</div>
                        <div class="info-value"><%= event.getLocation() %></div>
                    </div>
                    <div>
                        <div class="info-label">Domain</div>
                        <div class="info-value"><%= event.getDomanin() %></div>
                    </div>
                     <div>
                        <div class="info-label">Event ID</div>
                        <div class="info-value">#<%= event.getEvent_id() %></div>
                    </div>
                </div>
            </section>

            <section class="info-section">
                <h2 class="section-title"><i class="fas fa-cogs"></i>Actions</h2>
                <div style="display: flex; gap: 15px; flex-wrap: wrap;">
                    <a href="<%= request.getContextPath() %>/manager/updateEventPage?eventId=<%= event.getEvent_id() %>" class="action-btn btn-primary">
                        <i class="fas fa-edit"></i>Update Info
                    </a>
                    <form action="<%= request.getContextPath() %>/manager/deleteEvent" method="post" onsubmit="return confirm('Are you sure you want to delete this event? This action cannot be undone.');">
                        <input type="hidden" name="eventId" value="<%= event.getEvent_id() %>">
                        <button type="submit" class="action-btn btn-danger">
                            <i class="fas fa-trash"></i>Delete Event
                        </button>
                    </form>
                </div>
            </section>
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
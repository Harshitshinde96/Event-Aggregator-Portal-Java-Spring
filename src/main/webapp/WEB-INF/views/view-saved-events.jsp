<%@page import="java.util.List"%>
<%@page import="com.EventAggregator.model.SavedEventsModel"%>
<%@page import="com.EventAggregator.model.EventsModel"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Saved Events</title>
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
            --success-color: #00d26a;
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
            overflow-x: hidden;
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
        .page-header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; padding: 20px 0; margin-bottom: 30px; border-bottom: 1px solid var(--border-color); gap: 15px;}
        .page-title { font-size: 2.2rem; font-weight: 700; color: var(--text-primary); display: flex; align-items: center; gap: 15px; }
        .back-btn { padding: 12px 24px; background: transparent; color: var(--text-primary); border: 1px solid var(--border-color); border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; display: flex; align-items: center; gap: 8px; text-decoration: none; }
        .back-btn:hover { background: var(--primary-color); border-color: var(--primary-color); color: white; transform: translateY(-2px); }

        /* --- EVENT GRID & CARDS --- */
        .event-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 25px; }
        .event-card { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; padding: 25px; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); box-shadow: var(--card-shadow); transition: all 0.3s ease; display: flex; flex-direction: column; height: 100%; }
        .event-card:hover { transform: translateY(-5px); box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4); }
        .card-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 15px; gap: 10px; }
        .event-title { font-size: 1.4rem; font-weight: 600; color: var(--text-primary); }
        .badge-group { display: flex; flex-direction: column; align-items: flex-end; gap: 8px; flex-shrink: 0; }
        .event-type-badge, .saved-badge { padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 500; }
        .event-type-badge { background: var(--primary-color); color: white; }
        .saved-badge { background: var(--success-color); color: white; }
        .event-description { color: var(--text-secondary); line-height: 1.6; margin-bottom: auto; padding-bottom: 20px; }
        .event-info { color: var(--text-secondary); font-size: 0.9rem; display: flex; align-items: center; gap: 8px; }
        .event-footer { border-top: 1px solid var(--border-color); padding-top: 15px; margin-top: 15px; }
        .action-buttons { display: flex; gap: 10px; justify-content: space-between; }
        .details-btn, .remove-btn { padding: 10px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; justify-content: center; flex-grow: 1; }
        .details-btn { background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover)); color: white; border: none; }
        .details-btn:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(74, 74, 240, 0.4); }
        .remove-btn { background: transparent; color: var(--danger-color); border: 1px solid var(--danger-color); }
        .remove-btn:hover { background: var(--danger-color); color: white; }

        /* --- EMPTY STATE MESSAGE --- */
        .empty-state-container { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; padding: 50px; text-align: center; backdrop-filter: blur(10px); }
        .empty-state-container i.main-icon { font-size: 3rem; color: var(--text-secondary); margin-bottom: 20px; }
        .empty-state-container .details-btn { max-width: 250px; }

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
        <header class="page-header">
            <h1 class="page-title"><i class="fas fa-bookmark"></i>My Saved Events</h1>
            <a href="<%= request.getContextPath() %>/student/dashboard" class="back-btn"><i class="fas fa-arrow-left"></i>Back to Dashboard</a>
        </header>

        <%
            List<SavedEventsModel> studentEvents = (List<SavedEventsModel>) request.getAttribute("studentEvents");
            if (studentEvents == null || studentEvents.isEmpty()) {
        %>
            <div class="empty-state-container">
                <i class="fas fa-bookmark main-icon"></i>
                <h3 style="color: var(--text-primary);">No Saved Events Yet</h3>
                <p style="color: var(--text-secondary); margin: 15px 0 25px;">Start exploring events to save them for later!</p>
                <a href="<%= request.getContextPath() %>/student/viewAllEvents" class="details-btn">
                    <i class="fas fa-calendar-alt"></i> Browse Events
                </a>
            </div>
        <%
            } else {
        %>
            <main class="event-grid">
                <%
                for (SavedEventsModel savedEvent : studentEvents) {
                    EventsModel event = savedEvent.getEvent();
                    if (event != null) {
                        String description = event.getDescription() != null ? event.getDescription() : "No description provided.";
                        String shortDescription = description.length() > 120 ? description.substring(0, 120) + "..." : description;
                %>
                        <div class="event-card">
                            <div class="card-header">
                                <h5 class="event-title"><%= event.getTitle() != null ? event.getTitle() : "Untitled Event" %></h5>
                                <div class="badge-group">
                                    <span class="saved-badge"><i class="fas fa-bookmark"></i></span>
                                    <span class="event-type-badge"><%= event.getType() != null ? event.getType() : "N/A" %></span>
                                </div>
                            </div>
                            <p class="event-description"><%= shortDescription %></p>
                            <div class="event-footer">
                                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                                    <div class="event-info"><i class="fas fa-map-marker-alt"></i><span><%= event.getLocation() != null ? event.getLocation() : "N/A" %></span></div>
                                    <div class="event-info"><i class="fas fa-tag"></i><span><%= event.getDomanin() != null ? event.getDomanin() : "N/A" %></span></div>
                                </div>
                                <div class="event-info" style="justify-content: center; margin-bottom: 20px; background: rgba(0,0,0,0.2); padding: 8px; border-radius: 8px;">
                                    <i class="fas fa-calendar-check"></i><span><%= event.getStartDate() != null ? event.getStartDate() : "N/A" %> to <%= event.getEndDate() != null ? event.getEndDate() : "N/A" %></span>
                                </div>
                                <div class="action-buttons">
                                    <a href="<%= request.getContextPath() %>/student/viewEvent/<%= event.getEvent_id() %>" class="details-btn"><i class="fas fa-eye"></i> View Details</a>
                                    <form action="<%= request.getContextPath() %>/student/removeSavedEvent" method="post" class="d-inline" style="flex-grow: 1;">
                                        <input type="hidden" name="eventId" value="<%= event.getEvent_id() %>">
                                        <button type="submit" class="remove-btn" style="width: 100%;"><i class="fas fa-trash-alt"></i> Remove</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                <%
                    }
                }
                %>
            </main>
        <%
            }
        %>
    </div>

    <button class="darkmode fas fa-moon"></button>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Dark Mode Toggle
            const darkModeToggle = document.querySelector(".darkmode");
            if (darkModeToggle) {
                darkModeToggle.addEventListener("click", function () {
                    document.body.classList.toggle("light-theme");
                    this.classList.toggle("fa-moon");
                    this.classList.toggle("fa-sun");
                });
            }

            // Add confirmation for remove actions
            const removeForms = document.querySelectorAll('form[action*="removeSavedEvent"]');
            removeForms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    if (!confirm('Are you sure you want to remove this event from your saved list?')) {
                        e.preventDefault();
                    }
                });
            });
        });
    </script>
</body>
</html>
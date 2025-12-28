<%@page import="com.EventAggregator.model.EventsModel"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%
    EventsModel event = (EventsModel) request.getAttribute("event");
    if (event == null) {
        response.sendRedirect(request.getContextPath() + "/manager/viewEvents");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Event - <%= event.getTitle() %></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <style>
        /* Keep the exact same CSS from your Add Event page */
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
        }
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--background);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex; justify-content: center; align-items: center;
            padding: 20px;
        }
        .gradient-background {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            z-index: 1; overflow: hidden;
        }
        .gradient-sphere {
            position: absolute; border-radius: 50%; filter: blur(120px); opacity: 0.6;
        }
        .sphere-1 {
            width: 40vw; height: 40vw;
            background: linear-gradient(40deg, rgba(74, 74, 240, 0.6), rgba(98, 216, 249, 0.4));
            top: -10%; left: -10%;
            animation: float-1 15s ease-in-out infinite alternate;
        }
        .sphere-2 {
            width: 45vw; height: 45vw;
            background: linear-gradient(240deg, rgba(176, 72, 255, 0.6), rgba(0, 183, 255, 0.4));
            bottom: -20%; right: -10%;
            animation: float-2 18s ease-in-out infinite alternate;
        }
        @keyframes float-1 { 100% { transform: translate(10%, 10%) scale(1.1); } }
        @keyframes float-2 { 100% { transform: translate(-10%, -5%) scale(1.15); } }

        .container {
            position: relative; z-index: 10; width: 100%; max-width: 700px;
            background: var(--card-bg); padding: 40px; border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-color);
            backdrop-filter: blur(10px);
        }
        h1 { text-align: center; margin-bottom: 30px; color: var(--text-primary); }

        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 500; }
        input, textarea, select {
            width: 100%; padding: 12px 15px;
            background: var(--card-bg); border: 1px solid var(--border-color);
            border-radius: 8px; color: var(--text-primary);
        }

        .date-group { display: flex; gap: 15px; }
        .date-group .form-group { flex: 1; }

        .btn-submit {
            width: 100%; padding: 14px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover));
            color: white; border: none; border-radius: 8px;
            font-size: 16px; font-weight: 600; cursor: pointer;
        }

        .btn-cancel {
            width: 100%; padding: 14px; border-radius: 8px;
            background: rgba(255, 255, 255, 0.1); color: white; border: none;
            cursor: pointer; transition: all 0.3s ease;
        }
        .btn-cancel:hover { background: rgba(255,255,255,0.2); }

        .back-link { text-align: center; margin-top: 20px; }
        .back-link a { color: var(--primary-color); text-decoration: none; font-weight: 500; }

    </style>
</head>
<body>
    <div class="gradient-background">
        <div class="gradient-sphere sphere-1"></div>
        <div class="gradient-sphere sphere-2"></div>
    </div>

    <div class="container">
        <h1>Update Event</h1>
        <form action="<%= request.getContextPath() %>/manager/updateEvent" method="post">
            <input type="hidden" name="eventId" value="<%= event.getEvent_id() %>">

            <div class="form-group">
                <label for="eventType">Event Type</label>
                <div class="select-wrapper">
                    <select id="eventType" name="eventType" required>
                        <option value="Hackathon" <%= "Hackathon".equals(event.getType()) ? "selected" : "" %>>Hackathon</option>
                        <option value="Internship" <%= "Internship".equals(event.getType()) ? "selected" : "" %>>Internship</option>
                        <option value="Techfest" <%= "Techfest".equals(event.getType()) ? "selected" : "" %>>Techfest</option>
                        <option value="Coding Contests" <%= "Coding Contests".equals(event.getType()) ? "selected" : "" %>>Coding Contests</option>
                        <option value="Workshops" <%= "Workshops".equals(event.getType()) ? "selected" : "" %>>Workshops</option>
                        <option value="Other" <%= "Other".equals(event.getType()) ? "selected" : "" %>>Other</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Event Title</label>
                <input type="text" name="eventTitle" value="<%= event.getTitle() %>" required>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="eventDescription" rows="4" required><%= event.getDescription() %></textarea>
            </div>

            <div class="form-group">
                <label>Source/Organizer</label>
                <input type="text" name="organizer" value="<%= event.getSource() %>" required>
            </div>

            <div class="form-group">
                <label>Location</label>
                <select name="locationType" required>
                    <option value="Remote" <%= "Remote".equals(event.getLocation()) ? "selected" : "" %>>Remote</option>
                    <option value="On-site" <%= "On-site".equals(event.getLocation()) ? "selected" : "" %>>On-site</option>
                    <option value="Hybrid" <%= "Hybrid".equals(event.getLocation()) ? "selected" : "" %>>Hybrid</option>
                </select>
            </div>

            <div class="date-group">
                <div class="form-group">
                    <label>Start Date</label>
                    <input type="date" name="startDate" value="<%= event.getStartDate() %>" required>
                </div>
                <div class="form-group">
                    <label>End Date</label>
                    <input type="date" name="endDate" value="<%= event.getEndDate() %>" required>
                </div>
            </div>

            <div class="form-group">
                <label>Registration Deadline</label>
                <input type="date" name="registrationDeadline" value="<%= event.getRegDeadline() %>" required>
            </div>

            <div class="form-group">
                <label>Domain</label>
                <select name="domain" required>
                    <option value="Web Development" <%= "Web Development".equals(event.getDomanin()) ? "selected" : "" %>>Web Development</option>
                    <option value="Machine Learning" <%= "Machine Learning".equals(event.getDomanin()) ? "selected" : "" %>>Machine Learning</option>
                    <option value="Data Science" <%= "Data Science".equals(event.getDomanin()) ? "selected" : "" %>>Data Science</option>
                    <option value="Mobile Development" <%= "Mobile Development".equals(event.getDomanin()) ? "selected" : "" %>>Mobile Development</option>
                    <option value="Cybersecurity" <%= "Cybersecurity".equals(event.getDomanin()) ? "selected" : "" %>>Cybersecurity</option>
                    <option value="Cloud Computing" <%= "Cloud Computing".equals(event.getDomanin()) ? "selected" : "" %>>Cloud Computing</option>
                    <option value="Blockchain" <%= "Blockchain".equals(event.getDomanin()) ? "selected" : "" %>>Blockchain</option>
                    <option value="IoT" <%= "IoT".equals(event.getDomanin()) ? "selected" : "" %>>IoT</option>
                    <option value="Other" <%= "Other".equals(event.getDomanin()) ? "selected" : "" %>>Other</option>
                </select>
            </div>

            <button type="submit" class="btn-submit"><i class="fas fa-save"></i> Update Event</button>

            <div class="back-link">
                <a href="<%= request.getContextPath() %>/manager/eventDetails/<%= event.getEvent_id() %>">
                    <i class="fas fa-arrow-left"></i> Cancel & Back
                </a>
            </div>
        </form>
    </div>
</body>
</html>

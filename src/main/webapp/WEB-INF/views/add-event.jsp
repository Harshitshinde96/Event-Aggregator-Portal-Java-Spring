<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Event</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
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

        /* --- FORM CONTAINER --- */
        .container {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 700px;
            background: var(--card-bg);
            padding: 40px;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-color);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
        }

        .container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--primary-color-hover));
            border-radius: 16px 16px 0 0;
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: var(--text-primary);
            font-weight: 700;
            font-size: 2rem;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-primary);
            font-weight: 500;
        }

        input[type="text"],
        input[type="email"],
        input[type="date"],
        textarea,
        select {
            width: 100%;
            padding: 12px 15px;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 8px;
            color: var(--text-primary);
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus,
        textarea:focus,
        select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 2px rgba(74, 74, 240, 0.2);
        }

        textarea {
            min-height: 100px;
            resize: vertical;
        }
        
        /* --- CUSTOM FORM ELEMENTS --- */
        .select-wrapper {
            position: relative;
        }

        .select-wrapper::after {
            content: '\f078'; /* Font Awesome chevron-down icon */
            font-family: "Font Awesome 6 Free";
            font-weight: 900;
            font-size: 0.9rem;
            color: var(--text-secondary);
            position: absolute;
            top: 50%;
            right: 15px;
            transform: translateY(-50%);
            pointer-events: none; /* Allows clicks to pass through to the select */
            transition: color 0.3s ease;
        }

        select {
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
            padding-right: 40px !important; /* Make room for the custom arrow */
        }

        input[type="date"] {
            color-scheme: dark; /* Hints to the browser to use a dark calendar popup */
        }

        .light-theme input[type="date"] {
            color-scheme: light; /* Use a light calendar in light mode */
        }

        input[type="date"]::-webkit-calendar-picker-indicator {
            cursor: pointer;
            opacity: 0.6;
            filter: invert(1); /* Makes the default black icon white/light */
            transition: opacity 0.3s ease;
        }

        input[type="date"]::-webkit-calendar-picker-indicator:hover {
            opacity: 0.9;
        }

        .light-theme input[type="date"]::-webkit-calendar-picker-indicator {
            filter: none;
        }

        .date-group {
            display: flex;
            gap: 15px;
        }

        .date-group .form-group {
            flex: 1;
        }

        .btn-submit {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover));
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px rgba(74, 74, 240, 0.3);
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(74, 74, 240, 0.4);
        }

        .btn-submit i {
            margin-right: 8px;
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
        }

        .back-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            transition: all 0.3s ease;
        }

        .back-link a:hover {
            color: var(--primary-color-hover);
        }

        .back-link a i {
            margin-right: 8px;
        }

        /* Dark Mode Toggle */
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

        /* Responsive */
        @media (max-width: 576px) {
            .container {
                padding: 30px 20px;
            }
            
            h1 {
                font-size: 1.5rem;
            }
            
            .date-group {
                flex-direction: column;
                gap: 0;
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

        .container {
            animation: slideInFromTop 0.6s ease-out;
        }
    </style>
</head>
<body>
    <div class="gradient-background">
        <div class="gradient-sphere sphere-1"></div>
        <div class="gradient-sphere sphere-2"></div>
    </div>

    <button class="darkmode fas fa-moon"></button>

    <div class="container">
        <h1>Add New Event</h1>
        <form action="submitAddEvent" method="post" id="eventForm">
            <div class="form-group">
                <label for="eventType">Event Type</label>
                <div class="select-wrapper">
                    <select id="eventType" name="eventType" required>
                        <option value="">Select Event Type</option>
                        <option value="Hackathon">Hackathon</option>
                        <option value="Internship">Internship</option>
                        <option value="Techfest">Techfest</option>
                        <option value="Coding Contests">Coding Contests</option>
                        <option value="Workshops">Workshops</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="eventTitle">Event Title</label>
                <input type="text" id="eventTitle" name="eventTitle" required>
            </div>

            <div class="form-group">
                <label for="eventDescription">Description</label>
                <textarea id="eventDescription" name="eventDescription" rows="4" required></textarea>
            </div>

            <div class="form-group">
                <label for="organizer">Source/Organizer</label>
                <input type="text" id="organizer" name="organizer" required>
            </div>

            <div class="form-group">
                <label for="locationType">Location</label>
                <div class="select-wrapper">
                    <select id="locationType" name="locationType" required>
                        <option value="">Select Location Type</option>
                        <option value="Remote">Remote</option>
                        <option value="On-site">On-site</option>
                        <option value="Hybrid">Hybrid</option>
                    </select>
                </div>
            </div>

            <div class="date-group">
                <div class="form-group">
                    <label for="startDate">Start Date</label>
                    <input type="date" id="startDate" name="startDate" required>
                </div>

                <div class="form-group">
                    <label for="endDate">End Date</label>
                    <input type="date" id="endDate" name="endDate" required>
                </div>
            </div>

            <div class="form-group">
                <label for="registrationDeadline">Registration Deadline</label>
                <input type="date" id="registrationDeadline" name="registrationDeadline" required>
            </div>

            <div class="form-group">
                <label for="domain">Domain</label>
                <div class="select-wrapper">
                    <select id="domain" name="domain" required>
                        <option value="">Select Domain</option>
                        <option value="Web Development">Web Development</option>
                        <option value="Machine Learning">Machine Learning</option>
                        <option value="Data Science">Data Science</option>
                        <option value="Mobile Development">Mobile Development</option>
                        <option value="Cybersecurity">Cybersecurity</option>
                        <option value="Cloud Computing">Cloud Computing</option>
                        <option value="Blockchain">Blockchain</option>
                        <option value="IoT">IoT</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
            </div>

            <button type="submit" class="btn-submit" id="submitBtn">
                <i class="fas fa-calendar-plus"></i> Add Event
            </button>
        </form>

        <div class="back-link">
            <a href="dashboard"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script>
        $(document).ready(function () {
            // Dark mode toggle
            $('.darkmode').click(function () {
                $('body').toggleClass('light-theme');
                $(this).toggleClass('fa-moon fa-sun');
            });
            
            // Date validation - ensure end date is after start date
            $('#startDate, #endDate').change(function() {
                const startDate = new Date($('#startDate').val());
                const endDate = new Date($('#endDate').val());
                
                if (endDate < startDate) {
                    alert('End date cannot be before start date!');
                    $('#endDate').val('');
                }
            });
        });
    </script>
</body>
</html>
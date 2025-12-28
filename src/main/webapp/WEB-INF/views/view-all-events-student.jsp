<%@page import="java.util.List"%>
<%@page import="com.EventAggregator.model.EventsModel"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>All Events</title>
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
            --danger-color: #ff4757;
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
        .page-header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; padding: 20px 0; margin-bottom: 30px; border-bottom: 1px solid var(--border-color); gap: 15px; }
        .page-title { font-size: 2.2rem; font-weight: 700; color: var(--text-primary); display: flex; align-items: center; gap: 15px; }
        .back-btn { padding: 12px 24px; background: transparent; color: var(--text-primary); border: 1px solid var(--border-color); border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; display: flex; align-items: center; gap: 8px; text-decoration: none; }
        .back-btn:hover { background: var(--primary-color); border-color: var(--primary-color); color: white; transform: translateY(-2px); }

        /* --- FILTER SECTION --- */
        .filter-section { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; padding: 25px; backdrop-filter: blur(10px); margin-bottom: 30px; }
        .filter-title { font-size: 1.2rem; font-weight: 600; color: var(--text-primary); margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }
        .filter-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; }
        .filter-group label { font-size: 0.9rem; font-weight: 500; color: var(--text-secondary); margin-bottom: 10px; display: block; }
        .filter-options { display: flex; flex-wrap: wrap; gap: 8px; }
        .filter-btn { padding: 6px 16px; border: 1px solid var(--border-color); border-radius: 20px; background: rgba(255,255,255,0.05); color: var(--text-secondary); font-size: 0.85rem; cursor: pointer; transition: all 0.2s ease; }
        .filter-btn:hover { border-color: var(--primary-color); color: var(--text-primary); }
        .filter-btn.active { background: var(--primary-color); color: white; border-color: var(--primary-color); font-weight: 500; }
        .filter-actions { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid var(--border-color); margin-top: 20px; padding-top: 20px; }
        #activeFiltersCount { background: var(--primary-color); color: white; padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 500; }
        .action-btn { padding: 10px 20px; border-radius: 8px; border: none; font-weight: 600; cursor: pointer; transition: all 0.3s ease; display: inline-flex; align-items: center; gap: 8px; }
        .btn-apply { background: var(--primary-color); color: white; }
        .btn-apply:hover { background: var(--primary-color-hover); }
        .btn-reset { background: var(--danger-color); color: white; }
        .btn-reset:hover { background: #ff6b81; }
        
        /* --- EVENT GRID & CARDS --- */
        .event-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 25px; }
        .event-card { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; padding: 25px; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); box-shadow: var(--card-shadow); transition: all 0.3s ease; display: flex; flex-direction: column; height: 100%; }
        .event-card:hover { transform: translateY(-5px); box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4); }
        .card-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 15px; }
        .event-title { font-size: 1.4rem; font-weight: 600; color: var(--text-primary); margin-right: 10px; }
        .event-type-badge { background: var(--primary-color); color: white; padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: 500; flex-shrink: 0; }
        .event-description { color: var(--text-secondary); line-height: 1.6; margin-bottom: auto; padding-bottom: 20px; }
        .event-info { color: var(--text-secondary); font-size: 0.9rem; display: flex; align-items: center; gap: 8px; }
        .event-footer { border-top: 1px solid var(--border-color); padding-top: 15px; margin-top: 15px; }
        .details-btn { width: 100%; padding: 10px; background: linear-gradient(135deg, var(--primary-color), var(--primary-color-hover)); color: white; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-block; text-align: center; }
        .details-btn:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(74, 74, 240, 0.4); }

        /* --- NO RESULTS MESSAGE --- */
        .no-results-container { display: none; background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 16px; padding: 50px; text-align: center; backdrop-filter: blur(10px); }
        .no-results-container i { font-size: 3rem; color: var(--text-secondary); margin-bottom: 20px; }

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
            <h1 class="page-title"><i class="fas fa-calendar-alt"></i>All Events</h1>
            <a href="dashboard" class="back-btn"><i class="fas fa-arrow-left"></i>Back to Dashboard</a>
        </header>

        <div class="filter-section">
            <h2 class="filter-title"><i class="fas fa-filter"></i>Filter Events</h2>
            <div class="filter-grid">
                <div class="filter-group">
                    <label>By Type</label>
                    <div class="filter-options">
                        <button class="filter-btn" data-filter="type" data-value="Hackathon">Hackathon</button>
                        <button class="filter-btn" data-filter="type" data-value="Internship">Internship</button>
                        <button class="filter-btn" data-filter="type" data-value="Techfest">Techfest</button>
                        <button class="filter-btn" data-filter="type" data-value="Coding Contests">Coding Contests</button>
                        <button class="filter-btn" data-filter="type" data-value="Workshops">Workshops</button>
                        <button class="filter-btn" data-filter="type" data-value="Other">Other</button>
                    </div>
                </div>
                <div class="filter-group">
                    <label>By Mode</label>
                    <div class="filter-options">
                        <button class="filter-btn" data-filter="mode" data-value="Remote">Remote</button>
                        <button class="filter-btn" data-filter="mode" data-value="On-site">On-site</button>
                        <button class="filter-btn" data-filter="mode" data-value="Hybrid">Hybrid</button>
                    </div>
                </div>
                <div class="filter-group">
                    <label>By Deadline</label>
                    <div class="filter-options">
                        <button class="filter-btn" data-filter="deadline" data-value="week">This Week</button>
                        <button class="filter-btn" data-filter="deadline" data-value="month">This Month</button>
                        <button class="filter-btn" data-filter="deadline" data-value="future">Upcoming</button>
                        <button class="filter-btn" data-filter="deadline" data-value="past">Past</button>
                    </div>
                </div>
                <div class="filter-group">
                    <label>By Domain</label>
                    <div class="filter-options">
                        <button class="filter-btn" data-filter="domain" data-value="Web Development">Web Development</button>
                        <button class="filter-btn" data-filter="domain" data-value="Machine Learning">Machine Learning</button>
                        <button class="filter-btn" data-filter="domain" data-value="Data Science">Data Science</button>
                        <button class="filter-btn" data-filter="domain" data-value="Mobile Development">Mobile Development</button>
                        <button class="filter-btn" data-filter="domain" data-value="Cybersecurity">Cybersecurity</button>
                        <button class="filter-btn" data-filter="domain" data-value="Other">Other</button>
                    </div>
                </div>
            </div>
            <div class="filter-actions">
                <span id="activeFiltersCount">0 filters active</span>
                <div>
                    <button class="action-btn btn-reset" id="resetFilters"><i class="fas fa-times"></i>Reset</button>
                    <button class="action-btn btn-apply" id="applyFilters" style="display: none;"><i class="fas fa-check"></i>Apply</button>
                </div>
            </div>
        </div>

        <main class="event-grid">
            <%
                List<EventsModel> allEvents = (List<EventsModel>) request.getAttribute("allEvents");
                if (allEvents == null || allEvents.isEmpty()) {
            %>
                <div class="no-results-container" style="display: block; grid-column: 1 / -1;">
                    <i class="fas fa-calendar-times"></i>
                    <h3 style="color: var(--text-primary);">No Events Available</h3>
                    <p style="color: var(--text-secondary);">Please check back later for new events.</p>
                </div>
            <%
                } else {
                    for (EventsModel event : allEvents) {
                        String type = event.getType() != null ? event.getType().toLowerCase().replace(" ", "-") : "";
                        String mode = event.getLocation() != null ? event.getLocation().toLowerCase() : "";
                        String domain = event.getDomanin() != null ? event.getDomanin().toLowerCase().replace(" ", "-") : "";
                        String deadline = event.getRegDeadline() != null ? event.getRegDeadline() : "";
                        String description = event.getDescription() != null ? event.getDescription() : "No description provided.";
                        String shortDescription = description.length() > 120 ? description.substring(0, 120) + "..." : description;
            %>
                        <div class="event-item" 
                             data-type="<%= type %>"
                             data-mode="<%= mode %>"
                             data-domain="<%= domain %>"
                             data-deadline="<%= deadline %>">
                            <div class="event-card">
                                <div class="card-header">
                                    <h5 class="event-title"><%= (event.getTitle() != null ? event.getTitle() : "Untitled Event") %></h5>
                                    <span class="event-type-badge"><%= (event.getType() != null ? event.getType() : "N/A") %></span>
                                </div>
                                <p class="event-description"><%= shortDescription %></p>
                                <div class="event-footer">
                                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                                        <div class="event-info"><i class="fas fa-map-marker-alt"></i><span><%= (event.getLocation() != null ? event.getLocation() : "N/A") %></span></div>
                                        <div class="event-info"><i class="fas fa-tag"></i><span><%= (event.getDomanin() != null ? event.getDomanin() : "N/A") %></span></div>
                                    </div>
                                    <div class="event-info" style="justify-content: center; margin-bottom: 15px; background: rgba(0,0,0,0.2); padding: 8px; border-radius: 8px;">
                                        <i class="fas fa-calendar-check"></i><span><%= (event.getStartDate() != null ? event.getStartDate() : "N/A") %> to <%= (event.getEndDate() != null ? event.getEndDate() : "N/A") %></span>
                                    </div>
                                    <a href="<%= request.getContextPath() %>/student/viewEvent/<%= event.getEvent_id() %>" class="details-btn"><i class="fas fa-eye"></i> View Details</a>
                                </div>
                            </div>
                        </div>
            <%
                    }
                }
            %>
        </main>
        
        <div id="noResultsMessage" class="no-results-container" style="grid-column: 1 / -1;">
             <i class="fas fa-search"></i>
             <h3 style="color: var(--text-primary);">No Events Found</h3>
             <p style="color: var(--text-secondary); margin: 15px 0 25px;">No events match your current filter selection.</p>
             <button id="resetFiltersFromMessage" class="action-btn btn-reset"><i class="fas fa-times"></i>Reset Filters</button>
        </div>
    </div>

    <button class="darkmode fas fa-moon"></button>

    <script>
        // Modernized EventFilter Class
        class EventFilter {
            constructor() {
                this.activeFilters = { type: [], mode: [], deadline: [], domain: [] };
                this.init();
            }

            init() {
                this.setupFilterButtons();
                this.setupResetButtons();
                this.updateFilterCount();
            }

            setupFilterButtons() {
                document.querySelectorAll('.filter-btn').forEach(btn => {
                    btn.addEventListener('click', () => {
                        btn.classList.toggle('active');
                        this.updateActiveFilters();
                        this.applyFilters(); // Auto-apply on change
                    });
                });
            }

            setupResetButtons() {
                const resetBtns = [document.getElementById('resetFilters'), document.getElementById('resetFiltersFromMessage')];
                resetBtns.forEach(btn => {
                    if (btn) {
                        btn.addEventListener('click', () => this.resetFilters());
                    }
                });
            }

            updateActiveFilters() {
                this.activeFilters = { type: [], mode: [], deadline: [], domain: [] };
                document.querySelectorAll('.filter-btn.active').forEach(btn => {
                    const filterType = btn.dataset.filter;
                    const filterValue = btn.dataset.value;
                    if (this.activeFilters[filterType]) {
                        this.activeFilters[filterType].push(filterValue);
                    }
                });
                this.updateFilterCount();
            }

            updateFilterCount() {
                const totalFilters = Object.values(this.activeFilters).reduce((sum, arr) => sum + arr.length, 0);
                document.getElementById('activeFiltersCount').textContent = `${totalFilters} filter${totalFilters !== 1 ? 's' : ''} active`;
            }

            applyFilters() {
                const eventItems = document.querySelectorAll('.event-item');
                let visibleCount = 0;

                eventItems.forEach(item => {
                    const showType = this.activeFilters.type.length === 0 || this.activeFilters.type.includes(item.dataset.type.replace(/-/g, ' '));
                    const showMode = this.activeFilters.mode.length === 0 || this.activeFilters.mode.includes(item.dataset.mode);
                    const showDomain = this.activeFilters.domain.length === 0 || this.activeFilters.domain.includes(item.dataset.domain.replace(/-/g, ' '));
                    
                    let showDeadline = true;
                    if (this.activeFilters.deadline.length > 0) {
                        const deadlineStr = item.dataset.deadline;
                        if (deadlineStr) {
                            const deadline = new Date(deadlineStr);
                            const today = new Date();
                            today.setHours(0, 0, 0, 0);
                            const oneWeekFromNow = new Date(today.getTime() + 7 * 24 * 60 * 60 * 1000);
                            const oneMonthFromNow = new Date(today.getFullYear(), today.getMonth() + 1, today.getDate());

                            showDeadline = this.activeFilters.deadline.some(filter => {
                                switch (filter) {
                                    case 'week': return deadline <= oneWeekFromNow && deadline >= today;
                                    case 'month': return deadline <= oneMonthFromNow && deadline >= today;
                                    case 'future': return deadline >= today;
                                    case 'past': return deadline < today;
                                    default: return true;
                                }
                            });
                        } else {
                            showDeadline = false;
                        }
                    }

                    if (showType && showMode && showDomain && showDeadline) {
                        item.style.display = 'block';
                        visibleCount++;
                    } else {
                        item.style.display = 'none';
                    }
                });
                this.showNoResultsMessage(visibleCount);
            }

            showNoResultsMessage(visibleCount) {
                const noResultsMsg = document.getElementById('noResultsMessage');
                if (noResultsMsg) {
                    noResultsMsg.style.display = visibleCount === 0 ? 'block' : 'none';
                }
            }

            resetFilters() {
                document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
                this.updateActiveFilters();
                document.querySelectorAll('.event-item').forEach(item => item.style.display = 'block');
                this.showNoResultsMessage(1); // Pass non-zero to hide message
            }
        }
        
        // Dark Mode & Filter Initialization
        document.addEventListener("DOMContentLoaded", function () {
            // Initialize Filter
            new EventFilter();
            
            // Dark Mode Toggle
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
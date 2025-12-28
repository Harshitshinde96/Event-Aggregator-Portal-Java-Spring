<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Event Aggregator - Login & Register</title>
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"
    />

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
      }

      .light-theme {
        --background: #f0f2f5;
        --card-bg: rgba(255, 255, 255, 0.8);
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
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        padding: 20px;
        transition: background-color 0.5s ease;
        overflow: hidden;
      }

      /* --- ANIMATED BACKGROUND --- */
      .gradient-background {
        position: absolute;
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
        background: linear-gradient(
          40deg,
          rgba(74, 74, 240, 0.6),
          rgba(98, 216, 249, 0.4)
        );
        top: -10%;
        left: -10%;
        animation: float-1 15s ease-in-out infinite alternate;
      }

      .sphere-2 {
        width: 45vw;
        height: 45vw;
        background: linear-gradient(
          240deg,
          rgba(176, 72, 255, 0.6),
          rgba(0, 183, 255, 0.4)
        );
        bottom: -20%;
        right: -10%;
        animation: float-2 18s ease-in-out infinite alternate;
      }

      @keyframes float-1 {
        100% {
          transform: translate(10%, 10%) scale(1.1);
        }
      }
      @keyframes float-2 {
        100% {
          transform: translate(-10%, -5%) scale(1.15);
        }
      }

      .light-theme .gradient-background {
        display: none;
      }

      /* --- MAIN CONTAINER & HEADER --- */
      .container {
        position: relative;
        z-index: 10;
        display: flex;
        flex-direction: column;
        align-items: center;
      }

      .app-header {
        text-align: center;
        margin-bottom: 2rem;
        animation: slideInFromTop 1s ease-out;
      }

      .app-logo {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.75rem;
        margin-bottom: 0.5rem;
      }

      .logo-icon {
        width: 45px;
        height: 45px;
        background: linear-gradient(
          135deg,
          var(--primary-color),
          var(--primary-color-hover)
        );
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        color: white;
        box-shadow: 0 4px 15px rgba(74, 74, 240, 0.3);
      }

      .app-title {
        font-size: 2.2rem;
        font-weight: 700;
        color: var(--text-primary);
      }

      .app-subtitle {
        font-size: 0.95rem;
        color: var(--text-secondary);
      }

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

      /* --- DARK MODE TOGGLE --- */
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
      }

      .darkmode:hover {
        box-shadow: 0 0 1rem -0.25rem var(--primary-color),
          inset 0 0 1rem -0.25rem var(--primary-color);
      }

      /* --- FLIP CARD --- */
      .flip-card {
        width: 100%;
        max-width: 460px; /* Increased width */
        min-height: 500px; /* Adjusted min height */
        position: relative;
        perspective: 1000px;
        transform-style: preserve-3d;
        transition: transform 0.8s cubic-bezier(0.4, 0.2, 0.2, 1);
      }

      .flip-card.flipped {
        transform: rotateY(180deg);
      }

      .flip-card-front,
      .flip-card-back {
        position: absolute;
        width: 100%;
        height: 95%;
        padding: 30px 40px;
        backface-visibility: hidden;
        background-color: var(--card-bg);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        box-shadow: var(--card-shadow);
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        display: flex;
        flex-direction: column;
        text-align: center;
      }

      .flip-card-back {
        transform: rotateY(180deg);
        height: 110%;
      }

      h2 {
        font-size: 2rem;
        margin-bottom: 25px;
        font-weight: 600;
        color: var(--text-primary);
      }
      
      /* --- FIX FOR BROWSER AUTOFILL STYLES --- */
      input:-webkit-autofill,
      input:-webkit-autofill:hover,
      input:-webkit-autofill:focus,
      input:-webkit-autofill:active {
          /* Use a large inset box-shadow to override the background color */
          box-shadow: 0 0 0 1000px var(--card-bg) inset !important;
          -webkit-box-shadow: 0 0 0 1000px var(--card-bg) inset !important;
      
          /* Override the text color */
          -webkit-text-fill-color: var(--text-primary) !important;
      
          /* A long transition helps prevent the browser's default color flash */
          transition: background-color 5000s ease-in-out 0s;
      }

      /* --- FORM ELEMENTS --- */
      .user-box {
        position: relative;
        margin-bottom: 30px;
        text-align: left;
      }

      .user-box input {
        width: 100%;
        padding: 10px 0;
        font-size: 16px;
        color: var(--text-primary);
        border: none;
        border-bottom: 1px solid var(--text-secondary);
        outline: none;
        background: transparent;
      }

      .user-box label {
        position: absolute;
        top: 0;
        left: 0;
        padding: 10px 0;
        font-size: 16px;
        color: var(--text-secondary);
        pointer-events: none;
        transition: 0.5s;
      }

      .user-box input:focus ~ label,
      .user-box input:valid ~ label {
        top: -20px;
        left: 0;
        color: var(--primary-color);
        font-size: 12px;
      }

      /* --- ROLE SELECTION --- */
      .role-selection {
        display: flex;
        gap: 10px;
        margin: 20px 0;
      }
      .role-label {
        font-size: 0.9rem;
        color: var(--text-secondary);
        text-align: left;
        margin-top: 20px;
        margin-bottom: -10px;
      }
      .role-button,
      .register-role-button {
        flex: 1;
        padding: 10px;
        border: 1px solid var(--border-color);
        border-radius: 6px;
        background: var(--role-btn-bg);
        color: var(--text-secondary);
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s ease;
      }
      .role-button:hover,
      .register-role-button:hover {
        background: var(--primary-color);
        color: #fff;
      }
      .role-button.active,
      .register-role-button.active {
        background: var(--primary-color);
        color: white;
        font-weight: bold;
        box-shadow: 0 0 10px rgba(74, 74, 240, 0.5);
      }

      /* --- SUBMIT BUTTON --- */
      .submit-btn {
        position: relative;
        display: inline-block;
        padding: 12px 20px;
        color: var(--primary-color);
        font-size: 16px;
        text-decoration: none;
        text-transform: uppercase;
        overflow: hidden;
        transition: 0.5s;
        margin: 20px auto 10px;
        letter-spacing: 4px;
        background: transparent;
        border: none;
        cursor: pointer;
        width: 100%;
        border-radius: 6px;
      }

      .submit-btn:hover {
        background: var(--primary-color);
        color: #fff;
        box-shadow: 0 0 5px var(--primary-color), 0 0 25px var(--primary-color),
          0 0 50px var(--primary-color), 0 0 100px var(--primary-color);
      }

      .submit-btn span {
        position: absolute;
        display: block;
      }
      .submit-btn span:nth-child(1) {
        top: 0;
        left: -100%;
        width: 100%;
        height: 2px;
        background: linear-gradient(90deg, transparent, var(--primary-color));
        animation: btn-anim1 1.5s linear infinite;
      }
      .submit-btn span:nth-child(2) {
        top: -100%;
        right: 0;
        width: 2px;
        height: 100%;
        background: linear-gradient(180deg, transparent, var(--primary-color));
        animation: btn-anim2 1.5s linear infinite;
        animation-delay: 0.375s;
      }
      .submit-btn span:nth-child(3) {
        bottom: 0;
        right: -100%;
        width: 100%;
        height: 2px;
        background: linear-gradient(270deg, transparent, var(--primary-color));
        animation: btn-anim3 1.5s linear infinite;
        animation-delay: 0.75s;
      }
      .submit-btn span:nth-child(4) {
        bottom: -100%;
        left: 0;
        width: 2px;
        height: 100%;
        background: linear-gradient(360deg, transparent, var(--primary-color));
        animation: btn-anim4 1.5s linear infinite;
        animation-delay: 1.125s;
      }

      @keyframes btn-anim1 {
        0% {
          left: -100%;
        }
        50%,
        100% {
          left: 100%;
        }
      }
      @keyframes btn-anim2 {
        0% {
          top: -100%;
        }
        50%,
        100% {
          top: 100%;
        }
      }
      @keyframes btn-anim3 {
        0% {
          right: -100%;
        }
        50%,
        100% {
          right: 100%;
        }
      }
      @keyframes btn-anim4 {
        0% {
          bottom: -100%;
        }
        50%,
        100% {
          bottom: 100%;
        }
      }

      /* --- LINKS --- */
      .forgot-password {
        font-size: 0.8rem;
        text-align: right;
        margin-top: -15px;
      }
      .forgot-password a {
        text-decoration: none;
        color: var(--text-secondary);
      }
      .forgot-password a:hover {
        color: var(--text-primary);
        text-decoration: underline;
      }

      .toggle-form {
        display: block;
        margin-top: 15px;
        color: var(--text-secondary);
        cursor: pointer;
        transition: color 0.3s;
        font-size: 14px;
        /* MODIFIED: Added text-align to center the link text */
        text-align: center;
      }

      .toggle-form:hover {
        color: var(--primary-color);
        text-decoration: underline;
      }
    </style>
  </head>
  <body>
    <div class="gradient-background">
      <div class="gradient-sphere sphere-1"></div>
      <div class="gradient-sphere sphere-2"></div>
    </div>

    <div class="container">
      <div class="app-header">
        <div class="app-logo">
          <div class="logo-icon">
            <i class="fas fa-calendar-check"></i>
          </div>
          <h1 class="app-title">Event Aggregator</h1>
        </div>
        <p class="app-subtitle">Your Gateway to Campus Events</p>
      </div>

      <button class="darkmode fas fa-moon"></button>

      <div class="flip-card" id="flipCard">
        <div class="flip-card-front">
          <h2>Login</h2>
          <form action="loginUser" method="POST">
            <div class="user-box">
              <input type="email" name="email" required />
              <label>Email</label>
            </div>
            <div class="user-box">
              <input type="password" name="password" required />
              <label>Password</label>
            </div>

            <div class="role-selection">
              <button
                type="button"
                class="role-button active"
                data-role="student"
              >
                Student/User
              </button>
              <button
                type="button"
                class="role-button"
                data-role="eventManager"
              >
                Event Manager
              </button>
              <button type="button" class="role-button" data-role="admin">
                Admin
              </button>
            </div>
            <input
              type="hidden"
              name="role"
              id="loginRoleInput"
              value="student"
            />

            <div class="forgot-password">
              <a href="#">Forgot Password?</a>
            </div>

            <button type="submit" class="submit-btn">
              <span></span><span></span><span></span><span></span>
              Login
            </button>

            <a class="toggle-form" id="showRegister"
              >Don't have an account? Sign up</a
            >
          </form>
        </div>

        <div class="flip-card-back">
          <h2>Register</h2>
          <form action="registerUser" method="POST">
            <div class="user-box">
              <input type="text" name="fullname" required />
              <label>Full Name</label>
            </div>
            <div class="user-box">
              <input type="email" name="email" required />
              <label>Email</label>
            </div>
            <div class="user-box">
              <input type="password" name="password" required />
              <label>Password</label>
            </div>

            <p class="role-label">Register as:</p>
            <div class="role-selection">
              <button
                type="button"
                class="register-role-button active"
                data-role="student"
              >
                Student/User
              </button>
              <button
                type="button"
                class="register-role-button"
                data-role="eventManager"
              >
                Event Manager
              </button>
            </div>
            <input
              type="hidden"
              name="role"
              id="registerRoleInput"
              value="student"
            />

            <button type="submit" class="submit-btn">
              <span></span><span></span><span></span><span></span>
              Register
            </button>

            <a class="toggle-form" id="showLogin"
              >Already have an account? Sign in</a
            >
          </form>
        </div>
      </div>
    </div>

    <script>
    document.addEventListener("DOMContentLoaded", function () {
        const flipCard = document.getElementById("flipCard");
        const showRegisterBtn = document.getElementById("showRegister");
        const showLoginBtn = document.getElementById("showLogin");
        const darkModeToggle = document.querySelector(".darkmode");

        // Card flip logic
        showRegisterBtn.addEventListener("click", function (e) {
          e.preventDefault();
          flipCard.classList.add("flipped");
        });

        showLoginBtn.addEventListener("click", function (e) {
          e.preventDefault();
          flipCard.classList.remove("flipped");
        });

        // Dark mode toggle logic
        darkModeToggle.addEventListener("click", function () {
          document.body.classList.toggle("light-theme");
          this.classList.toggle("fa-moon");
          this.classList.toggle("fa-sun");
        });

        // Login role selection logic
        const loginRoleButtons = document.querySelectorAll(".role-button");
        const loginRoleInput = document.getElementById("loginRoleInput");

        loginRoleButtons.forEach(function (button) {
          button.addEventListener("click", function () {
            loginRoleButtons.forEach(function (btn) {
              btn.classList.remove("active");
            });
            this.classList.add("active");
            loginRoleInput.value = this.dataset.role;
          });
        });

        // Register role selection logic
        const registerRoleButtons = document.querySelectorAll(
          ".register-role-button"
        );
        const registerRoleInput = document.getElementById("registerRoleInput");

        registerRoleButtons.forEach(function (button) {
          button.addEventListener("click", function () {
            registerRoleButtons.forEach(function (btn) {
              btn.classList.remove("active");
            });
            this.classList.add("active");
            registerRoleInput.value = this.dataset.role;
          });
        });
      });
    </script>
  </body>
</html>
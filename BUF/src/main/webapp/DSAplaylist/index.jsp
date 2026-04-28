<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="mypackage.DB" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/Authentication/index.html");
        return;
    }
%>


<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>boostUforward-A2Z Sheet</title>
    <link rel="icon" type="image/x-icon" href="/BUF/bLogo.png">
    <link rel="stylesheet" href="style.css">
    <script>
        const savedTheme = localStorage.getItem('theme') || 'light';
        document.documentElement.setAttribute('data-theme', savedTheme);
    </script>
</head>

<body>


    <div class="nav">
        <a href="/BUF/"><img src="/BUF/bLogo.png" alt="img not found"
                style="width: 40px; height: 40px; border-radius: 100%; margin-top: 9px;">
        </a>

        <hr style="width: 60px; position: relative; top:10px; ">

        <a href="/BUF/Home/index.jsp" >
            <div class="home">
                <svg width="20px" height="20px" viewBox="0 0 24 24" fill="none">
                    <path
                        d="M9 21H4C3.44772 21 3 20.5523 3 20V12.4142C3 12.149 3.10536 11.8946 3.29289 11.7071L11.2929 3.70711C11.6834 3.31658 12.3166 3.31658 12.7071 3.70711L20.7071 11.7071C20.8946 11.8946 21 12.149 21 12.4142V20C21 20.5523 20.5523 21 20 21H15M9 21H15M9 21V15C9 14.4477 9.44772 14 10 14H14C14.5523 14 15 14.4477 15 15V21"
                        stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                </svg>
                Home
            </div>
        </a>

        <a href="/BUF/Plus/Home/index.jsp">
            <div class="plus">
                <svg class="dashboard" viewBox="-2.4 -2.4 28.80 28.80" fill="rgb(234, 118, 63)"
                    xmlns="http://www.w3.org/2000/svg" stroke="#bc2424">
                    <g id="SVGRepo_bgCarrier" stroke-width="0"></g>
                    <g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g>
                    <g id="SVGRepo_iconCarrier">
                        <path
                            d="M13 12C13 11.4477 13.4477 11 14 11H19C19.5523 11 20 11.4477 20 12V19C20 19.5523 19.5523 20 19 20H14C13.4477 20 13 19.5523 13 19V12Z"
                            stroke="rgb(106, 59, 37)" stroke-width="2" stroke-linecap="round" fill="rgb(106, 59, 37)">
                        </path>
                        <path
                            d="M4 5C4 4.44772 4.44772 4 5 4H9C9.55228 4 10 4.44772 10 5V12C10 12.5523 9.55228 13 9 13H5C4.44772 13 4 12.5523 4 12V5Z"
                            stroke="rgb(106, 59, 37)" stroke-width="2" stroke-linecap="round" fill="rgb(106, 59, 37)">
                        </path>
                        <path
                            d="M4 17C4 16.4477 4.44772 16 5 16H9C9.55228 16 10 16.4477 10 17V19C10 19.5523 9.55228 20 9 20H5C4.44772 20 4 19.5523 4 19V17Z"
                            stroke="rgb(234, 118, 63)" stroke-width="2" stroke-linecap="round"></path>
                        <path
                            d="M13 5C13 4.44772 13.4477 4 14 4H19C19.5523 4 20 4.44772 20 5V7C20 7.55228 19.5523 8 19 8H14C13.4477 8 13 7.55228 13 7V5Z"
                            stroke="rgb(234, 118, 63)" stroke-width="2" stroke-linecap="round"></path>
                    </g>
                </svg>
                Plus
            </div>
        </a>


       <div class="account" onclick="toggleProfileMenu(event)">

            <div class="avatar">
                <img src="/BUF/avatar.jpg" alt="Not Found">
            </div>

            <div class="profile-menu" id="profileMenu">

                <div class="menu-header">
                    <img src="/BUF/avatar.jpg" alt="Profile">
                    <div class="user-details">
                        <h4 id="username">ANISH PANDA</h4>
                        <p id="useremail">anishpanda2006@gmail.com</p>
                    </div>
                </div>

                <ul class="menu-list">
                    <li><a href="/BUF/UserProfile/index.jsp"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
                                <circle cx="12" cy="7" r="4" />
                            </svg> My Profile</a></li>

                    <li class="disabled"><a href="#"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2">
                                <path d="M12 2v20M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6" />
                            </svg> Buganizer <span class="icon-right">🔒</span></a></li>
                    <li class="disabled"><a href="#"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2">
                                <line x1="8" y1="6" x2="21" y2="6" />
                                <line x1="8" y1="12" x2="21" y2="12" />
                                <line x1="8" y1="18" x2="21" y2="18" />
                                <line x1="3" y1="6" x2="3.01" y2="6" />
                                <line x1="3" y1="12" x2="3.01" y2="12" />
                                <line x1="3" y1="18" x2="3.01" y2="18" />
                            </svg> Sessions <span class="icon-right">🔒</span></a></li>
                    <li><a href="#"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z" />
                                <polyline points="14 2 14 8 20 8" />
                                <line x1="12" y1="18" x2="12" y2="12" />
                                <line x1="9" y1="15" x2="15" y2="15" />
                            </svg> New Features <span class="badge-new">New</span></a></li>
                    <li><a href="#" onclick="toggleTheme()"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2">
                                <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z" />
                            </svg> <span class="themeSwitch">Dark Mode</span> </a></li>
                    <li><a href="#"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9" />
                                <path d="M13.73 21a2 2 0 0 1-3.46 0" />
                            </svg> Notification <span class="icon-right">›</span></a></li>
                </ul>

                <div class="menu-divider"></div>

                <a href="/BUF/logout.jsp" class="logout-link">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4" />
                        <polyline points="16 17 21 12 16 7" />
                        <line x1="21" y1="12" x2="9" y2="12" />
                    </svg>
                    Logout
                </a>
            </div>


        </div>
    </div>






    <div class="main">
    
		<%
		    Connection con = DB.getConnection();
		    
		    Statement topicStmt = con.createStatement();
		    ResultSet topics = topicStmt.executeQuery("SELECT * FROM dsatopics ORDER BY id");
		%>
		
		<div class="accordion">
		
		    <%
		    while(topics.next()) {
		        int topicId = topics.getInt("id");
		        String topicName = topics.getString("topicname");
		    
		        PreparedStatement qStmt = con.prepareStatement(
		            "SELECT * FROM dsaquestions WHERE id = ?"
		        );
		        qStmt.setInt(1, topicId);
		        ResultSet questions = qStmt.executeQuery();
		    %>
		
		    <div class="accordion-item">
		        <div class="accordion-header" style="display: flex; justify-content: space-between; align-items: center; cursor: pointer;">
		            <div class="accordion-title">
		                <span><%= topicName %></span>
		            </div>
		            <div class="accordion-caret">
		                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
		                    <polyline points="6 9 12 15 18 9"></polyline>
		                </svg>
		            </div>
		        </div>
		    
		        <div class="accordion-content">
		            <div class="table-container">
		                <table class="problem-table">
		                    <thead>
		                        <tr>
		                            <th>Status</th>
		                            <th>Problem</th>
		                            <th>Resource</th>
		                            <th>Difficulty</th>
		                        </tr>
		                    </thead>
		                    <tbody>
		
		    <%
		        while(questions.next()) {
		            String problem = questions.getString("problem");
		            String yt = questions.getString("ytlink");
		            String diff = questions.getString("difficulty");
		    %>
		    
		    <tr>
		        <td><input type="checkbox"></td>
		    
		        <td class="problem-name"><%= problem %></td>
		    
		        <td>
		            <a href="<%= yt %>" target="_blank" title="Watch on YouTube" style="display: inline-flex; align-items: center; justify-content: center;">
		                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="#ff0000">
		                    <path d="M19.615 3.184c-3.604-.246-11.631-.245-15.23 0-3.897.266-4.356 2.62-4.385 8.816.029 6.185.484 8.549 4.385 8.816 3.6.245 11.626.246 15.23 0 3.897-.266 4.356-2.62 4.385-8.816-.029-6.185-.484-8.549-4.385-8.816zm-10.615 12.816v-8l8 3.993-8 4.007z"/>
		                </svg>
		            </a>
		            <a href="https://leetcode.com/problems/search-in-rotated-sorted-array/description/" target="_blank" title="Go To Leetcode" style="display: inline-flex; align-items: center; justify-content: center;">
		                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24" fill="#FFA116">
						    <path d="M13.483 0a1.374 1.374 0 0 0-.961.438L7.116 6.226l-3.854 4.126a5.266 5.266 0 0 0-1.209 2.104 5.35 5.35 0 0 0-.125.513 5.527 5.527 0 0 0 .062 2.362 5.83 5.83 0 0 0 .349 1.017 5.938 5.938 0 0 0 1.271 1.543l5.997 5.608a3.802 3.802 0 0 0 2.714 1.071c.101 0 .205-.005.31-.015a3.818 3.818 0 0 0 2.443-1.077l4.64-4.328a.762.762 0 0 0 .023-1.053l-.002-.003a.759.759 0 0 0-1.053-.023l-4.627 4.316a2.286 2.286 0 0 1-1.474.646 2.302 2.302 0 0 1-1.636-.644l-5.977-5.59a4.42 4.42 0 0 1-1.377-2.731 4.398 4.398 0 0 1 .553-2.618 4.39 4.39 0 0 1 .902-1.082l3.785-4.053 5.309-5.688a.862.862 0 0 1 1.248-.052l.004.004a.864.864 0 0 1 .041 1.222l-1.492 1.6-1.503 1.611c-.053.056-.109.109-.166.159l-6.071 5.306a.755.755 0 0 0 .494 1.309h9.117a.752.752 0 0 0 .752-.752c0-.414-.338-.752-.752-.752H10.198l5.247-4.587 1.54-1.65.17-.181.824-.882a2.378 2.378 0 0 0 .543-1.034 2.39 2.39 0 0 0-.083-1.42 2.38 2.38 0 0 0-1.127-1.282 2.368 2.368 0 0 0-1.544-.222 2.373 2.373 0 0 0-1.103.585L13.626 2.5a.757.757 0 0 1-1.07-.013.755.755 0 0 1 .013-1.07l.862-.835A1.365 1.365 0 0 0 13.483 0z"/>
						</svg>
		            </a>
		        </td>
		    
		        <td>
		            <span class="diff-badge <%= diff.toLowerCase() %>">
		                <%= diff %>
		            </span>
		        </td>
		    </tr>
		    
		    <%
		        } // questions loop
		    %>
		    
		                    </tbody>
		                </table>
		            </div>
		        </div>
		    </div>
		    
		    <%
		    } // topics loop
		    con.close();
		    %>
		</div>
</div>







    <div class="progress">
        <div class="dsaProgress">
            <div class="cell">DSA Progress</div>
            <div class="progress-circle" style="--progress: 35;">
            <div class="circle-inner">
                <span class="solved-count">35</span>
                <span class="total-count">/ 100</span>
            </div>
        </div>
        </div>
        <div class="calander">
            <div class="cell">Calendar + Roadmap</div>
            <img class="lock" src="/BUF/lock.png" alt="">
        </div>
        <div class="banner">
            <img src="/BUF/banner.jpeg" alt="">
        </div>
        <div class="session">
            <div class="cell">Sessions</div>
            <img class="lock" src="/BUF/lock.png" alt="">
        </div>
        <div class="dailyPlanner">
            <div class="cell">Daily Planner</div>
            <img class="lock" src="/BUF/lock.png" alt="">
        </div>
    </div>




    <script src="/BUF/script.js"></script>
    <script>
		document.addEventListener("DOMContentLoaded", function() {
		    // Select all accordion headers
		    const headers = document.querySelectorAll('.accordion-header');
		
		    headers.forEach(header => {
		        header.addEventListener('click', function() {
		            // Find the parent item
		            const item = this.parentElement;
		            
		            // Toggle the active class on this specific item
		            item.classList.toggle('active');
		            
		            // Optional: If you want only one open at a time in the same level, 
		            // you can uncomment the code below:
		            
		            /* const siblings = item.parentElement.children;
		            for(let sibling of siblings) {
		                if(sibling !== item && sibling.classList.contains('accordion-item')) {
		                    sibling.classList.remove('active');
		                }
		            }
		            */
		            
		        });
		    });
		});
		
		
		
		document.addEventListener('DOMContentLoaded', () => {
		    // 1. Target the checkboxes and the progress circle elements
		    const problemCheckboxes = document.querySelectorAll('.problem-table input[type="checkbox"]');
		    const progressCircle = document.querySelector('.progress-circle');
		    const solvedText = document.querySelector('.solved-count');
		    const totalText = document.querySelector('.total-count');

		    // 2. Dynamically get the total number of questions on the page
		    const totalQuestions = problemCheckboxes.length;
		    
		    // Set the total text on the dashboard (e.g., "/ 150")
		    if (totalText) {
		        totalText.textContent = '/ ' + totalQuestions;
		    }

		    // 3. The function that calculates and updates the circle
		    function updateProgress() {
		        // Count how many checkboxes are currently checked
		        const solvedCount = document.querySelectorAll('.problem-table input[type="checkbox"]:checked').length;
		        
		        // Calculate the percentage
		        let percentage = 0;
		        if (totalQuestions > 0) {
		            percentage = (solvedCount / totalQuestions) * 100;
		        }

		        // Update the number inside the circle
		        if (solvedText) {
		            solvedText.textContent = solvedCount;
		        }

		        // Update the CSS variable to fill the circle visually
		        if (progressCircle) {
		            progressCircle.style.setProperty('--progress', percentage);
		        }
		    }

		    // 4. Attach an event listener to every checkbox
		    problemCheckboxes.forEach(checkbox => {
		        checkbox.addEventListener('change', updateProgress);
		    });

		    // 5. Run it once when the page loads to set the initial state (0%)
		    updateProgress();
		});
</script>


</body>
</html>
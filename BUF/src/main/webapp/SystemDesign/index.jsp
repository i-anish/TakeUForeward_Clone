<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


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
    <title>boostUforward-System Design</title>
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
    
    <div class="accordion-item">
        <div class="accordion-header">
            <div class="accordion-title">
                <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                <span>Greedy Algorithms [Easy, Medium/Hard]</span>
            </div>
            <div class="accordion-progress">
                <div class="progress-bar"><div class="progress-fill" style="width: 0%;"></div></div>
                <span class="progress-text">0 / 15</span>
            </div>
        </div>
        <div class="accordion-content">
            <div class="content-padding">Content for Greedy Algorithms goes here...</div>
        </div>
    </div>

    <div class="accordion-item">
        <div class="accordion-header">
            <div class="accordion-title">
                <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                <span>Binary Trees [Traversals, Medium and Hard Problems]</span>
            </div>
            <div class="accordion-progress">
                <div class="progress-bar"><div class="progress-fill" style="width: 0%;"></div></div>
                <span class="progress-text">0 / 38</span>
            </div>
        </div>
        <div class="accordion-content">
            <div class="content-padding">Content for Binary Trees goes here...</div>
        </div>
    </div>

    <div class="accordion-item">
        <div class="accordion-header">
            <div class="accordion-title">
                <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                <span>Graphs [Concepts & Problems]</span>
            </div>
            <div class="accordion-progress">
                <div class="progress-bar"><div class="progress-fill" style="width: 2%;"></div></div>
                <span class="progress-text">1 / 53</span>
            </div>
        </div>
        <div class="accordion-content">
            <div class="content-padding">Content for Graphs goes here...</div>
        </div>
    </div>

    <div class="accordion-item active">
        <div class="accordion-header">
            <div class="accordion-title">
                <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                <span>Tries</span>
            </div>
            <div class="accordion-progress">
                <div class="progress-bar"><div class="progress-fill" style="width: 14%;"></div></div>
                <span class="progress-text">1 / 7</span>
            </div>
        </div>
        <div class="accordion-content nested-content">
            
            <div class="accordion-item nested-item active">
                <div class="accordion-header">
                    <div class="accordion-title">
                        <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                        <span>Theory</span>
                    </div>
                    <div class="accordion-progress">
                        <div class="progress-bar"><div class="progress-fill" style="width: 0%;"></div></div>
                        <span class="progress-text">0 / 1</span>
                    </div>
                </div>
                <div class="accordion-content nested-content">
                    
                    <div class="table-container">
                        <table class="problem-table">
                            <thead>
                                <tr>
                                    <th>Status</th>
                                    <th>Problem</th>
                                    <th><span class="badge-plus-header">Plus</span></th>
                                    <th>Resource <span class="badge-plus-header small">Plus</span></th>
                                    <th>Resource</th>
                                    <th>Practice</th>
                                    <th>Note</th>
                                    <th>Revision</th>
                                    <th>Difficulty</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><input type="checkbox" class="status-checkbox"></td>
                                    <td class="problem-name">Trie Implementation and Operations</td>
                                    <td><span class="solve-text">Solve</span></td>
                                    <td>
                                        <svg class="table-icon orange-icon" viewBox="0 0 24 24" fill="currentColor"><path d="M4 4h16v16H4z"></path></svg>
                                    </td>
                                    <td>
                                        <svg class="table-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                                        <svg class="table-icon red-icon" viewBox="0 0 24 24" fill="currentColor"><path d="M19.615 3.184c-3.604-.246-11.631-.245-15.23 0-3.897.266-4.356 2.62-4.385 8.816.029 6.185.484 8.549 4.385 8.816 3.6.245 11.626.246 15.23 0 3.897-.266 4.356-2.62 4.385-8.816-.029-6.185-.484-8.549-4.385-8.816zm-10.615 12.816v-8l8 3.993-8 4.007z"></path></svg>
                                    </td>
                                    <td><svg class="table-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg></td>
                                    <td><svg class="table-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="16"></line><line x1="8" y1="12" x2="16" y2="12"></line></svg></td>
                                    <td><svg class="table-icon star-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg></td>
                                    <td><span class="diff-badge hard">Hard</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="accordion-item nested-item">
                <div class="accordion-header">
                    <div class="accordion-title">
                        <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                        <span>Problems</span>
                    </div>
                    <div class="accordion-progress">
                        <div class="progress-bar"><div class="progress-fill" style="width: 0%;"></div></div>
                        <span class="progress-text">0 / 6</span>
                    </div>
                </div>
                <div class="accordion-content nested-content">
                    <div class="content-padding">Problems list goes here...</div>
                </div>
            </div>

        </div>
    </div>

    <div class="accordion-item">
        <div class="accordion-header">
            <div class="accordion-title">
                <svg class="caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"></path></svg>
                <span>Strings</span>
            </div>
            <div class="accordion-progress">
                <div class="progress-bar"><div class="progress-fill" style="width: 0%;"></div></div>
                <span class="progress-text">0 / 9</span>
            </div>
        </div>
        <div class="accordion-content">
            <div class="content-padding">Content for Strings goes here...</div>
        </div>
    </div>

</div>







    <div class="progress">
        <div class="dsaProgress">
            <div class="cell">DSA Progress</div>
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
            /*
            const siblings = item.parentElement.children;
            for(let sibling of siblings) {
                if(sibling !== item && sibling.classList.contains('accordion-item')) {
                    sibling.classList.remove('active');
                }
            }
            */
        });
    });
});
</script>


</body>
</html>
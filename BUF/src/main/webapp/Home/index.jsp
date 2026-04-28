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
    <title>Home-boostUforward</title>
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


        <div class="categories">
            <div class="heading">Categories</div>
            <div class="templates">
                <a href="#dsa sheet">
                    <div class="t">
                        <div class="logo" style="background-color: rgb(223, 164, 141);"><svg width="58" height="58"
                                viewBox="0 0 54 50" fill="none" xmlns="http://www.w3.org/2000/svg"
                                class="home-category-card-icon">
                                <path
                                    d="M14.219 20.245C14.3665 21.6587 15.2703 22.832 16.5596 23.4253C19.2385 24.6566 23.9425 26.625 26.625 26.625C29.3075 26.625 34.0115 24.6554 36.6904 23.4253C37.9797 22.8332 38.8835 21.6575 39.031 20.245C39.1747 18.859 39.3125 16.7868 39.3125 13.9375C39.3125 11.0883 39.1747 9.01596 39.031 7.63C38.8835 6.21625 37.9797 5.04296 36.6892 4.44967C34.0115 3.21837 29.3087 1.25 26.625 1.25C23.9425 1.25 19.2385 3.21958 16.5596 4.44967C15.2703 5.04175 14.3665 6.21746 14.219 7.63C14.0752 9.01596 13.9375 11.0883 13.9375 13.9375C13.9375 16.7868 14.0752 18.859 14.219 20.245Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path
                                    d="M13.9375 6.3252C13.9375 6.3252 24.0633 11.4002 26.625 11.4002C29.1867 11.4002 39.3125 6.3252 39.3125 6.3252"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path d="M26.625 11.3999V26.6249" stroke="currentColor" stroke-width="2.5"
                                    stroke-linecap="round" stroke-linejoin="round"></path>
                                <path
                                    d="M1.53154 42.2972C1.67896 43.711 2.58279 44.8843 3.87329 45.4776C6.55096 46.7089 11.255 48.6772 13.9375 48.6772C16.62 48.6772 21.324 46.7077 24.0029 45.4776C25.2922 44.8855 26.196 43.7098 26.3435 42.2972C26.4873 40.9113 26.625 38.839 26.625 35.9897C26.625 33.1405 26.4873 31.0682 26.3435 29.6822C26.196 28.2685 25.2922 27.0952 24.0029 26.5019C21.324 25.2706 16.62 23.3022 13.9375 23.3022C11.255 23.3022 6.55096 25.2718 3.87208 26.5019C2.58279 27.094 1.67896 28.2697 1.53154 29.6822C1.38775 31.0682 1.25 33.1405 1.25 35.9897C1.25 38.839 1.38775 40.9113 1.53154 42.2972Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path
                                    d="M1.25 28.377C1.25 28.377 11.3758 33.452 13.9375 33.452C16.4992 33.452 26.625 28.377 26.625 28.377"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path d="M13.9375 33.4521V48.6771" stroke="currentColor" stroke-width="2.5"
                                    stroke-linecap="round" stroke-linejoin="round"></path>
                                <path
                                    d="M26.9065 42.2972C27.054 43.711 27.9578 44.8843 29.2471 45.4776C31.9272 46.7089 36.63 48.6772 39.3125 48.6772C41.995 48.6772 46.699 46.7077 49.3779 45.4776C50.6672 44.8855 51.571 43.7098 51.7185 42.2972C51.8622 40.9113 52 38.839 52 35.9897C52 33.1405 51.8622 31.0682 51.7185 29.6822C51.571 28.2685 50.6672 27.0952 49.3767 26.5019C46.699 25.2706 41.9974 23.3022 39.3125 23.3022C36.63 23.3022 31.926 25.2718 29.2471 26.5019C27.9578 27.094 27.054 28.2697 26.9065 29.6822C26.7627 31.0682 26.625 33.1405 26.625 35.9897C26.625 38.839 26.7627 40.9113 26.9065 42.2972Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path
                                    d="M26.625 28.377C26.625 28.377 36.7508 33.452 39.3125 33.452C41.8742 33.452 52 28.377 52 28.377"
                                    stroke="currentColor" stroke-width="2.5" stroke-linejoin="round"></path>
                                <path d="M39.3125 33.4521V48.6771" stroke="currentColor" stroke-width="2.5"
                                    stroke-linecap="round" stroke-linejoin="round"></path>
                            </svg></div>
                        DSA Sheet
                    </div>
                </a>
                <a href="/BUF/InterviewContent/">
                    <div class="t">
                        <div class="logo" style="background-color: rgb(143, 202, 175);"><svg width="58" height="58"
                                viewBox="0 0 57 57" fill="none" xmlns="http://www.w3.org/2000/svg"
                                class="home-category-card-icon">
                                <path
                                    d="M3.96924 42.0313C3.96924 43.7137 4.6376 45.3273 5.82728 46.517C7.01696 47.7066 8.63052 48.375 10.313 48.375C11.9955 48.375 13.609 47.7066 14.7987 46.517C15.9884 45.3273 16.6567 43.7137 16.6567 42.0313C16.6567 40.3488 15.9884 38.7352 14.7987 37.5455C13.609 36.3559 11.9955 35.6875 10.313 35.6875C8.63052 35.6875 7.01696 36.3559 5.82728 37.5455C4.6376 38.7352 3.96924 40.3488 3.96924 42.0313Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                    stroke-linejoin="round"></path>
                                <path
                                    d="M19.3755 55.625C18.4995 53.9825 17.1935 52.6089 15.5973 51.6512C14.001 50.6934 12.1745 50.1875 10.313 50.1875C8.45146 50.1875 6.62493 50.6934 5.02869 51.6512C3.43244 52.6089 2.1265 53.9825 1.25049 55.625M40.2192 42.0313C40.2192 42.8643 40.3833 43.6892 40.7021 44.4589C41.0209 45.2286 41.4882 45.9279 42.0773 46.517C42.6664 47.106 43.3657 47.5733 44.1353 47.8921C44.905 48.2109 45.7299 48.375 46.563 48.375C47.3961 48.375 48.221 48.2109 48.9906 47.8921C49.7603 47.5733 50.4596 47.106 51.0487 46.517C51.6378 45.9279 52.105 45.2286 52.4238 44.4589C52.7427 43.6892 52.9067 42.8643 52.9067 42.0313C52.9067 40.3488 52.2384 38.7352 51.0487 37.5455C49.859 36.3559 48.2455 35.6875 46.563 35.6875C44.8805 35.6875 43.267 36.3559 42.0773 37.5455C40.8876 38.7352 40.2192 40.3488 40.2192 42.0313Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                    stroke-linejoin="round"></path>
                                <path
                                    d="M55.6255 55.625C54.7495 53.9825 53.4435 52.6089 51.8473 51.6512C50.251 50.6934 48.4245 50.1875 46.563 50.1875C44.7014 50.1875 42.8749 50.6934 41.2787 51.6512C39.6824 52.6089 38.3765 53.9825 37.5005 55.625M36.2897 19.375C35.321 18.2382 34.117 17.3252 32.7609 16.6992C31.4049 16.0731 29.9291 15.7489 28.4355 15.7489C26.942 15.7489 25.4662 16.0731 24.1101 16.6992C22.7541 17.3252 21.5501 18.2382 20.5814 19.375M21.3112 47.0628C25.9398 48.8267 31.0581 48.8112 35.6759 47.0192M14.7814 13.9375C12.7977 15.7959 11.2166 18.0417 10.1358 20.5358C9.05502 23.0299 8.49761 25.7193 8.49805 28.4375C8.49805 29.0489 8.5343 29.6458 8.58988 30.25M48.2836 30.25C48.3368 29.6507 48.3755 29.0417 48.3755 28.4375C48.3759 25.7193 47.8185 23.0299 46.7377 20.5358C45.6569 18.0417 44.0758 15.7959 42.0921 13.9375M22.0942 7.59375C22.0942 8.42682 22.2583 9.25174 22.5771 10.0214C22.8959 10.7911 23.3632 11.4904 23.9523 12.0795C24.5413 12.6685 25.2407 13.1358 26.0103 13.4546C26.78 13.7734 27.6049 13.9375 28.438 13.9375C29.271 13.9375 30.096 13.7734 30.8656 13.4546C31.6353 13.1358 32.3346 12.6685 32.9237 12.0795C33.5127 11.4904 33.98 10.7911 34.2988 10.0214C34.6176 9.25174 34.7817 8.42682 34.7817 7.59375C34.7817 5.91128 34.1134 4.29773 32.9237 3.10804C31.734 1.91836 30.1204 1.25 28.438 1.25C26.7555 1.25 25.1419 1.91836 23.9523 3.10804C22.7626 4.29773 22.0942 5.91128 22.0942 7.59375Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                    stroke-linejoin="round"></path>
                            </svg></div>
                        Interview Experience
                    </div>
                </a>
                <a href="#core cs subjects">
                    <div class="t">
                        <div class="logo" style="background-color: rgb(166, 155, 219);"><svg width="58" height="58"
                                viewBox="0 0 51 51" fill="none" xmlns="http://www.w3.org/2000/svg"
                                class="home-category-card-icon">
                                <path
                                    d="M30.25 1.25H20.5833C12.6567 1.25 8.69575 1.25 5.88758 3.21717C4.84852 3.94475 3.94475 4.84852 3.21717 5.88758C1.25 8.69333 1.25 12.6567 1.25 20.5833C1.25 28.51 1.25 32.4709 3.21717 35.2791C3.94475 36.3182 4.84852 37.2219 5.88758 37.9495C8.69333 39.9167 12.6567 39.9167 20.5833 39.9167H30.25C38.1767 39.9167 42.1376 39.9167 44.9457 37.9495C45.9848 37.2219 46.8886 36.3182 47.6162 35.2791C49.5833 32.4733 49.5833 28.51 49.5833 20.5833C49.5833 12.6567 49.5833 8.69575 47.6162 5.88758C46.8886 4.84852 45.9848 3.94475 44.9457 3.21717C42.14 1.25 38.1767 1.25 30.25 1.25Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"></path>
                                <path
                                    d="M35.0832 15.7502L38.0484 18.3046C39.293 19.38 39.9165 19.9165 39.9165 20.5835C39.9165 21.2505 39.293 21.787 38.0484 22.8624L35.0832 25.4168M15.7498 15.7502L12.7846 18.3046C11.54 19.38 10.9165 19.9165 10.9165 20.5835C10.9165 21.2505 11.54 21.787 12.7846 22.8624L15.7498 25.4168M27.8332 13.3335L22.9998 27.8335"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                    stroke-linejoin="round"></path>
                                <path
                                    d="M31.8355 49.5832L30.8205 48.5706C29.7076 47.4581 28.9732 46.0234 28.7216 44.47C28.47 42.9166 28.714 41.3234 29.4188 39.9165M18.1668 49.5832L19.1818 48.5706C20.2948 47.4581 21.0291 46.0234 21.2807 44.47C21.5323 42.9166 21.2884 41.3234 20.5835 39.9165M13.3335 49.5832H37.5002"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"></path>
                            </svg></div>
                        Core CS Subjects
                    </div>
                </a>
                <a href="#system design">
                    <div class="t">
                        <div class="logo" style="background-color: rgb(142, 177, 228);"><svg width="58" height="58"
                                viewBox="0 0 58 44" fill="none" xmlns="http://www.w3.org/2000/svg"
                                class="home-category-card-icon">
                                <path fill-rule="evenodd" clip-rule="evenodd"
                                    d="M21.75 5.4375C21.75 3.99539 22.3229 2.61234 23.3426 1.59261C24.3623 0.572878 25.7454 0 27.1875 0H30.8125C32.2546 0 33.6377 0.572878 34.6574 1.59261C35.6771 2.61234 36.25 3.99539 36.25 5.4375V9.0625C36.25 10.5046 35.6771 11.8877 34.6574 12.9074C33.6377 13.9271 32.2546 14.5 30.8125 14.5V18.125H50.75C51.2307 18.125 51.6917 18.316 52.0316 18.6559C52.3715 18.9958 52.5625 19.4568 52.5625 19.9375V23.5625C52.5625 24.0432 52.3715 24.5042 52.0316 24.8441C51.6917 25.184 51.2307 25.375 50.75 25.375C50.2693 25.375 49.8083 25.184 49.4684 24.8441C49.1285 24.5042 48.9375 24.0432 48.9375 23.5625V21.75H30.8125V23.5625C30.8125 24.0432 30.6215 24.5042 30.2816 24.8441C29.9417 25.184 29.4807 25.375 29 25.375C28.5193 25.375 28.0583 25.184 27.7184 24.8441C27.3785 24.5042 27.1875 24.0432 27.1875 23.5625V21.75H9.0625V23.5625C9.0625 24.0432 8.87154 24.5042 8.53163 24.8441C8.19172 25.184 7.7307 25.375 7.25 25.375C6.7693 25.375 6.30828 25.184 5.96837 24.8441C5.62846 24.5042 5.4375 24.0432 5.4375 23.5625V19.9375C5.4375 19.4568 5.62846 18.9958 5.96837 18.6559C6.30828 18.316 6.7693 18.125 7.25 18.125H27.1875V14.5C25.7454 14.5 24.3623 13.9271 23.3426 12.9074C22.3229 11.8877 21.75 10.5046 21.75 9.0625V5.4375ZM30.8125 10.875C31.2932 10.875 31.7542 10.684 32.0941 10.3441C32.434 10.0042 32.625 9.54321 32.625 9.0625V5.4375C32.625 4.9568 32.434 4.49578 32.0941 4.15587C31.7542 3.81596 31.2932 3.625 30.8125 3.625H27.1875C26.7068 3.625 26.2458 3.81596 25.9059 4.15587C25.566 4.49578 25.375 4.9568 25.375 5.4375V9.0625C25.375 9.54321 25.566 10.0042 25.9059 10.3441C26.2458 10.684 26.7068 10.875 27.1875 10.875H30.8125ZM0 34.4375C0 32.9954 0.572878 31.6123 1.59261 30.5926C2.61234 29.5729 3.99539 29 5.4375 29H9.0625C10.5046 29 11.8877 29.5729 12.9074 30.5926C13.9271 31.6123 14.5 32.9954 14.5 34.4375V38.0625C14.5 39.5046 13.9271 40.8877 12.9074 41.9074C11.8877 42.9271 10.5046 43.5 9.0625 43.5H5.4375C3.99539 43.5 2.61234 42.9271 1.59261 41.9074C0.572878 40.8877 0 39.5046 0 38.0625L0 34.4375ZM5.4375 32.625C4.9568 32.625 4.49578 32.816 4.15587 33.1559C3.81596 33.4958 3.625 33.9568 3.625 34.4375V38.0625C3.625 38.5432 3.81596 39.0042 4.15587 39.3441C4.49578 39.684 4.9568 39.875 5.4375 39.875H9.0625C9.54321 39.875 10.0042 39.684 10.3441 39.3441C10.684 39.0042 10.875 38.5432 10.875 38.0625V34.4375C10.875 33.9568 10.684 33.4958 10.3441 33.1559C10.0042 32.816 9.54321 32.625 9.0625 32.625H5.4375ZM21.75 34.4375C21.75 32.9954 22.3229 31.6123 23.3426 30.5926C24.3623 29.5729 25.7454 29 27.1875 29H30.8125C32.2546 29 33.6377 29.5729 34.6574 30.5926C35.6771 31.6123 36.25 32.9954 36.25 34.4375V38.0625C36.25 39.5046 35.6771 40.8877 34.6574 41.9074C33.6377 42.9271 32.2546 43.5 30.8125 43.5H27.1875C25.7454 43.5 24.3623 42.9271 23.3426 41.9074C22.3229 40.8877 21.75 39.5046 21.75 38.0625V34.4375ZM27.1875 32.625C26.7068 32.625 26.2458 32.816 25.9059 33.1559C25.566 33.4958 25.375 33.9568 25.375 34.4375V38.0625C25.375 38.5432 25.566 39.0042 25.9059 39.3441C26.2458 39.684 26.7068 39.875 27.1875 39.875H30.8125C31.2932 39.875 31.7542 39.684 32.0941 39.3441C32.434 39.0042 32.625 38.5432 32.625 38.0625V34.4375C32.625 33.9568 32.434 33.4958 32.0941 33.1559C31.7542 32.816 31.2932 32.625 30.8125 32.625H27.1875ZM43.5 34.4375C43.5 32.9954 44.0729 31.6123 45.0926 30.5926C46.1123 29.5729 47.4954 29 48.9375 29H52.5625C54.0046 29 55.3877 29.5729 56.4074 30.5926C57.4271 31.6123 58 32.9954 58 34.4375V38.0625C58 39.5046 57.4271 40.8877 56.4074 41.9074C55.3877 42.9271 54.0046 43.5 52.5625 43.5H48.9375C47.4954 43.5 46.1123 42.9271 45.0926 41.9074C44.0729 40.8877 43.5 39.5046 43.5 38.0625V34.4375ZM48.9375 32.625C48.4568 32.625 47.9958 32.816 47.6559 33.1559C47.316 33.4958 47.125 33.9568 47.125 34.4375V38.0625C47.125 38.5432 47.316 39.0042 47.6559 39.3441C47.9958 39.684 48.4568 39.875 48.9375 39.875H52.5625C53.0432 39.875 53.5042 39.684 53.8441 39.3441C54.184 39.0042 54.375 38.5432 54.375 38.0625V34.4375C54.375 33.9568 54.184 33.4958 53.8441 33.1559C53.5042 32.816 53.0432 32.625 52.5625 32.625H48.9375Z"
                                    fill="currentColor"></path>
                            </svg></div>
                        System Design
                    </div>
                </a>
                <a href="#cp">
                    <div class="t">
                        <div class="logo" style="background-color: rgb(90, 182, 171);"><svg width="58" height="58"
                                viewBox="0 0 51 51" fill="none" xmlns="http://www.w3.org/2000/svg"
                                class="home-category-card-icon">
                                <path
                                    d="M30.25 1.25H20.5833C12.6567 1.25 8.69575 1.25 5.88758 3.21717C4.84852 3.94475 3.94475 4.84852 3.21717 5.88758C1.25 8.69333 1.25 12.6567 1.25 20.5833C1.25 28.51 1.25 32.4709 3.21717 35.2791C3.94475 36.3182 4.84852 37.2219 5.88758 37.9495C8.69333 39.9167 12.6567 39.9167 20.5833 39.9167H30.25C38.1767 39.9167 42.1376 39.9167 44.9457 37.9495C45.9848 37.2219 46.8886 36.3182 47.6162 35.2791C49.5833 32.4733 49.5833 28.51 49.5833 20.5833C49.5833 12.6567 49.5833 8.69575 47.6162 5.88758C46.8886 4.84852 45.9848 3.94475 44.9457 3.21717C42.14 1.25 38.1767 1.25 30.25 1.25Z"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"></path>
                                <path
                                    d="M35.0832 15.7502L38.0484 18.3046C39.293 19.38 39.9165 19.9165 39.9165 20.5835C39.9165 21.2505 39.293 21.787 38.0484 22.8624L35.0832 25.4168M15.7498 15.7502L12.7846 18.3046C11.54 19.38 10.9165 19.9165 10.9165 20.5835C10.9165 21.2505 11.54 21.787 12.7846 22.8624L15.7498 25.4168M27.8332 13.3335L22.9998 27.8335"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"
                                    stroke-linejoin="round"></path>
                                <path
                                    d="M31.8355 49.5832L30.8205 48.5706C29.7076 47.4581 28.9732 46.0234 28.7216 44.47C28.47 42.9166 28.714 41.3234 29.4188 39.9165M18.1668 49.5832L19.1818 48.5706C20.2948 47.4581 21.0291 46.0234 21.2807 44.47C21.5323 42.9166 21.2884 41.3234 20.5835 39.9165M13.3335 49.5832H37.5002"
                                    stroke="currentColor" stroke-width="2.5" stroke-linecap="round"></path>
                            </svg> </div>
                        Competitive Programming
                    </div>
                </a>
            </div>
        </div>

        <div class="sheets" id="dsa sheet">
            <div class="heading">DSA Sheets</div>

            <div class="templates">
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>A2Z Sheet</h3>
                            <p>Master DSA from Basics to Advanced</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/DSAplaylist/index.jsp'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="sheets" id="core cs subjects">
            <div class="heading">Core CS Subjects</div>

            <div class="templates">
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>CN Sheet</h3>
                            <p>Most Asked Computer Networks Interview</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/CN Sheet/index.html'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>DBMS Sheet</h3>
                            <p>Most Asked DBMS Interview</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/DBMSsheet/index.jsp'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>OS Sheet</h3>
                            <p>Most Asked OS Interview</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/OSsheet/index.jsp'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="sheets" id="system design">
            <div class="heading">System Design</div>

            <div class="templates">
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>System Design Sheet</h3>
                            <p>Master LLD from Basics</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/SystemDesign/index.jsp'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <div class="sheets" id="cp">
            <div class="heading">Competitive Programming</div>

            <div class="templates">
                <div class="t">
                    <div class="card-content">
                        <div class="left-bar"></div>

                        <div class="text">
                            <h3>CP Sheet</h3>
                            <p>Level up your CP</p>

                            <div class="btns">
                                <button onclick="window.location.href='/BUF/CP Sheet/index.html'">Sheet</button>
                                <button>Track</button>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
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


</body>
</html>
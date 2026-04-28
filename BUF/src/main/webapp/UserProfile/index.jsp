<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    // 1. Session Check & Cleanup
    String rawEmail = (String) session.getAttribute("user");
    if (rawEmail == null || rawEmail.trim().isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/Authentication/index.html");
        return;
    }
    // Trim to prevent silent SQL mismatch errors
    String sessionEmail = rawEmail.trim(); 

    // Default Values
    String userName = "User";
    String userEducation = "Not specified";
    String userSkills = "";
    int problemSolved = 0;
    
    // Configurable Totals for the Circular Progress Bars
    int totalDSAQuestions = 450; 
    int totalSubjectQuestions = 150;

    // Status message to show on the UI
    String updateStatus = ""; 

    Connection con = null;
    try {
    	 Class.forName("org.postgresql.Driver");
         con = DriverManager.getConnection(
             "jdbc:postgresql://localhost:5432/postgres",
             "postgres",
             "anish@2006"
         );

        // 2. Handle Form Submissions (Updates to Database)
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String action = request.getParameter("formAction"); // Renamed to avoid conflicts
            
            if ("updateProfile".equals(action)) {
                String newName = request.getParameter("editName");
                String newEducation = request.getParameter("editInstitute");
                
                PreparedStatement psUpdate = con.prepareStatement("UPDATE userdata SET name = ?, education = ? WHERE email = ?");
                psUpdate.setString(1, newName);
                psUpdate.setString(2, newEducation);
                psUpdate.setString(3, sessionEmail);
                
                int rows = psUpdate.executeUpdate();
                if (rows > 0) updateStatus = "Profile updated successfully!";
                else updateStatus = "Error: Database update failed. Email not found.";
                
                psUpdate.close();
            } 
            else if ("updateSkills".equals(action)) {
                String newSkills = request.getParameter("editSkills");
                
                PreparedStatement psUpdate = con.prepareStatement("UPDATE userdata SET skills = ? WHERE email = ?");
                psUpdate.setString(1, newSkills);
                psUpdate.setString(2, sessionEmail);
                
                int rows = psUpdate.executeUpdate();
                if (rows > 0) updateStatus = "Skills updated successfully!";
                else updateStatus = "Error: Database update failed. Email not found.";
                
                psUpdate.close();
            }
        }

        // 3. Fetch Latest User Data
        PreparedStatement psFetch = con.prepareStatement("SELECT name, education, skills, problemsolved FROM userdata WHERE email = ?");
        psFetch.setString(1, sessionEmail);
        ResultSet rs = psFetch.executeQuery();
        
        if (rs.next()) {
            String dbName = rs.getString("name");
            if (dbName != null && !dbName.trim().isEmpty()) userName = dbName;
            
            String dbEdu = rs.getString("education");
            if (dbEdu != null && !dbEdu.trim().isEmpty()) userEducation = dbEdu;
            
            String dbSkills = rs.getString("skills");
            if (dbSkills != null) userSkills = dbSkills;
            
            String psStr = rs.getString("problemsolved");
            if (psStr != null && !psStr.trim().isEmpty()) {
                try { problemSolved = Integer.parseInt(psStr.trim()); } 
                catch (NumberFormatException e) { problemSolved = 0; }
            }
        }
        
        rs.close();
        psFetch.close();

    } catch (Exception e) {
        e.printStackTrace();
        updateStatus = "Error: Database connection failed. Check console.";
    } finally {
        if (con != null) {
            try { con.close(); } catch (Exception ignored) {}
        }
    }

    // 4. Calculate Percentages for CSS Circles
    double dsaPercent = totalDSAQuestions > 0 ? ((double) problemSolved / totalDSAQuestions) * 100 : 0;
    double subjPercent = totalSubjectQuestions > 0 ? ((double) problemSolved / totalSubjectQuestions) * 100 : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
    <link rel="stylesheet" href="style.css">
     <link rel="icon" type="image/x-icon" href="/BUF/bLogo.png">
    
    <style>
        /* Modals */
        .modal-overlay { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.6); backdrop-filter: blur(3px); justify-content: center; align-items: center; }
        .modal-content { background-color: #1e1e1e; padding: 25px; border-radius: 8px; width: 350px; border: 1px solid #444; color: #fff; box-shadow: 0 4px 15px rgba(0,0,0,0.5); font-family: sans-serif; }
        .modal-content h3 { margin-top: 0; margin-bottom: 20px; border-bottom: 1px solid #333; padding-bottom: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-size: 14px; color: #ccc; }
        .form-group input { width: 100%; padding: 8px; border-radius: 4px; border: 1px solid #555; background-color: #2a2a2a; color: #fff; box-sizing: border-box; }
        .modal-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 20px; }
        .modal-actions button { padding: 8px 16px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-cancel { background-color: #444; color: #fff; }
        .btn-save-submit { background-color: #007bff; color: #fff; } 
        .btn-save-submit:hover { background-color: #0056b3; }
        .btn-cancel:hover { background-color: #555; }

        /* Circular Progress Bars */
        .progress-container { display: flex; justify-content: center; padding: 15px 0; }
        .progress-circle { width: 120px; height: 120px; border-radius: 50%; display: flex; align-items: center; justify-content: center; }
        .circle-inner { width: 100px; height: 100px; border-radius: 50%; background-color: #1e1e1e; display: flex; flex-direction: column; align-items: center; justify-content: center; }
        .circle-inner .solved-count { font-size: 24px; font-weight: bold; color: #fff; }
        .circle-inner .total-count { font-size: 12px; color: #888; }

        /* Skills specific */
        .skills-wrapper { padding: 15px; }
        .skills-list { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 10px; }
        .skill-badge { background-color: #2a2a2a; border: 1px solid #444; padding: 6px 12px; border-radius: 20px; font-size: 13px; color: #ddd; }
        .edit-icon-btn { background: none; border: none; color: #888; cursor: pointer; float: right; margin-top: -25px; padding: 5px; }
        .edit-icon-btn:hover { color: #fff; }

        /* Status Alert */
        .alert-box { padding: 15px; text-align: center; border-radius: 5px; margin-bottom: 20px; font-weight: bold; }
        .alert-success { background-color: rgba(40, 167, 69, 0.2); color: #28a745; border: 1px solid #28a745; }
        .alert-error { background-color: rgba(220, 53, 69, 0.2); color: #dc3545; border: 1px solid #dc3545; }
    </style>
</head>
<body>

    <div class="dashboard-container">
        
        <aside class="sidebar">
            <div class="menu-header">
                <img src="/BUF/avatar.jpg" alt="Profile">
                <div class="user-details">
                    <h4 id="username"><%= userName %></h4>
                    <p id="useremail"><%= sessionEmail %></p>
                </div>
            </div>

            <div class="profile-actions">
                <button class="action-btn" id="openProfileModalBtn">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                    Edit Profile
                </button>
                <button class="action-btn">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="18" cy="5" r="3"></circle><circle cx="6" cy="12" r="3"></circle><circle cx="18" cy="19" r="3"></circle><line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line><line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line></svg>
                    Share Profile
                </button>
            </div>

            <div class="basic-info">
                <h3>Basic Information</h3>
                <ul>
                    <li>
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 10v6M2 10l10-5 10 5-10 5z"></path><path d="M6 12v5c3 3 9 3 12 0v-5"></path></svg>
                        <span id="userinstitute"><%= userEducation %></span>
                    </li>
                </ul>
            </div>
        </aside>

        <main class="content-area">
            
            <% if (!updateStatus.isEmpty()) { %>
                <div class="alert-box <%= updateStatus.startsWith("Error") ? "alert-error" : "alert-success" %>">
                    <%= updateStatus %>
                </div>
            <% } %>

            <div class="top-cards-row">
                
                <div class="dash-card">
                    <div class="card-header">
                        <h3>DSA Progress</h3>
                        <div class="toggle-switch">
                            <span class="active">TUF</span>
                            <span>LeetCode</span>
                        </div>
                    </div>
                    <div class="progress-container">
                        <div class="progress-circle" style="background: conic-gradient(#007bff <%= dsaPercent %>%, #333 0);">
                            <div class="circle-inner">
                                <span class="solved-count"><%= problemSolved %></span>
                                <span class="total-count">/ <%= totalDSAQuestions %></span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="dash-card">
                    <div class="card-header">
                        <h3>Subject Progress</h3>
                    </div>
                    <div class="progress-container">
                        <div class="progress-circle" style="background: conic-gradient(#28a745 <%= subjPercent %>%, #333 0);">
                            <div class="circle-inner">
                                <span class="solved-count"><%= problemSolved %></span>
                                <span class="total-count">/ <%= totalSubjectQuestions %></span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="dash-card">
                    <div class="card-header">
                        <h3>Skills</h3>
                        <button class="edit-icon-btn" id="openSkillsModalBtn" title="Edit Skills">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                        </button>
                    </div>
                    <div class="skills-wrapper">
                        <% if (userSkills == null || userSkills.trim().isEmpty()) { %>
                            <p style="color:#888; text-align:center; font-size: 14px;">No skills added yet.</p>
                        <% } else { %>
                            <div class="skills-list">
                                <% 
                                   String[] skillsArray = userSkills.split(",");
                                   for(String skill : skillsArray) { 
                                       if(!skill.trim().isEmpty()) {
                                %>
                                    <span class="skill-badge"><%= skill.trim() %></span>
                                <%     } 
                                   } 
                                %>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="bottom-cards-row">
                <div class="dash-card">
                    <div class="card-header">
                        <h3>Coding Profiles</h3>
                    </div>
                    <a href="https://leetcode.com/u/_anishpanda/" class="profile-link">
                        <span class="profile-icon">
                            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M16.102 17.93l-2.697 2.607c-.466.467-1.111.662-1.823.662s-1.357-.195-1.824-.662l-4.332-4.363c-.467-.467-.702-1.15-.702-1.863s.235-1.357.702-1.824l4.319-4.38c.467-.467 1.125-.645 1.837-.645s1.357.195 1.823.662l2.697 2.606c.514.515 1.365.497 1.9-.038.535-.536.553-1.387.039-1.901l-2.609-2.636a4.46 4.46 0 0 0-3.15-1.334c-1.22 0-2.37.49-3.232 1.36l-4.332 4.363a4.58 4.58 0 0 0-1.348 3.164c0 1.22.49 2.37 1.348 3.232l4.332 4.363a4.58 4.58 0 0 0 3.164 1.348c1.22 0 2.37-.49 3.232-1.348l2.697-2.606c.514-.515.496-1.365-.039-1.9-.536-.535-1.386-.553-1.9-.039zM20.811 13.01H10.666c-.702 0-1.27.604-1.27 1.346s.568 1.346 1.27 1.346h10.145c.701 0 1.27-.604 1.27-1.346s-.569-1.346-1.27-1.346z"/></svg>
                        </span>
                        LeetCode/_anishpanda
                    </a>
                </div>

            </div>
        </main>
    </div>
    
    <div id="trueProfileModal" class="modal-overlay">
        <div class="modal-content">
            <h3>Edit Profile Details</h3>
            <form method="POST">
                <input type="hidden" name="formAction" value="updateProfile">
                <div class="form-group">
                    <label for="editName">Full Name</label>
                    <input type="text" id="editName" name="editName" value="<%= userName %>" required>
                </div>
                <div class="form-group">
                    <label for="editEmail">Email Address (Read Only)</label>
                    <input type="email" id="editEmail" value="<%= sessionEmail %>" readonly style="opacity: 0.6; cursor: not-allowed;">
                </div>
                <div class="form-group">
                    <label for="editInstitute">Institute & Location</label>
                    <input type="text" id="editInstitute" name="editInstitute" value="<%= userEducation.replace("<br>", ", ") %>" required>
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn-cancel" onclick="document.getElementById('trueProfileModal').style.display='none'">Cancel</button>
                    <button type="submit" class="btn-save-submit">Save Changes</button>
                </div>
            </form>
        </div>
    </div>

    <div id="trueSkillsModal" class="modal-overlay">
        <div class="modal-content">
            <h3>Edit Skills</h3>
            <form method="POST">
                <input type="hidden" name="formAction" value="updateSkills">
                <div class="form-group">
                    <label for="editSkills">Enter Skills (Comma Separated)</label>
                    <input type="text" id="editSkills" name="editSkills" value="<%= userSkills %>" placeholder="e.g. Java, Python, React">
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn-cancel" onclick="document.getElementById('trueSkillsModal').style.display='none'">Cancel</button>
                    <button type="submit" class="btn-save-submit">Save Skills</button>
                </div>
            </form>
        </div>
    </div>


    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const profileBtn = document.getElementById('openProfileModalBtn');
            const profileModal = document.getElementById('trueProfileModal');
            
            if (profileBtn) {
                profileBtn.addEventListener('click', () => {
                    profileModal.style.display = 'flex';
                });
            }

            const skillsBtn = document.getElementById('openSkillsModalBtn');
            const skillsModal = document.getElementById('trueSkillsModal');
            
            if (skillsBtn) {
                skillsBtn.addEventListener('click', () => {
                    skillsModal.style.display = 'flex';
                });
            }

            window.addEventListener('click', (event) => {
                if (event.target === profileModal) profileModal.style.display = 'none';
                if (event.target === skillsModal) skillsModal.style.display = 'none';
            });
        });
    </script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>

<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if (email != null && password != null) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost/postgres",
                "postgres",
                "anish@2006"
            );
                // Login: check credentials
                String sql = "SELECT * FROM userdata WHERE name=? and email=? AND password=?";
                ps = conn.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                rs = ps.executeQuery();

                if (rs.next()) {
                    session.setAttribute("user", email);
                    session.setAttribute("name", name);
                    response.sendRedirect("/BUF/Home/index.jsp");
                } else {
                    out.println("<p>Invalid login. Try again.</p>");
                }
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    }
%>

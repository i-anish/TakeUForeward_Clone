<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>

<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");

if (name != null && email != null && password != null) {

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("org.postgresql.Driver");

        conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/postgres",
            "postgres",
            "anish@2006"
        );

        // checking if user already exists
        String checkSql = "SELECT * FROM userdata WHERE email=?";
        ps = conn.prepareStatement(checkSql);
        ps.setString(1, email);
        rs = ps.executeQuery();

        if (rs.next()) {
            // user already exists
            out.println("<h3 style='color:red;'>User already exists. Please login.</h3>");
        } else {

            rs.close();
            ps.close();

            // insert new user
            String insertSql = "INSERT INTO userdata(name, email, password) VALUES (?, ?, ?)";
            ps = conn.prepareStatement(insertSql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            int i = ps.executeUpdate();

            if (i > 0) {
                session.setAttribute("user", email);
                session.setAttribute("name", name);

                out.println("<h3 style='color:green;'>Signup successful! Redirecting ....</h3>");

                response.setHeader("Refresh", "3; URL=" + request.getContextPath() + "/index.html");
            } else {
                out.println("<h3 style='color:red;'>Signup failed. Try again.</h3>");
            }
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
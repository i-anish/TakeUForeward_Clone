<%@ page contentType="application/json; charset=UTF-8" %>
<%
response.setContentType("application/json");

String user = (String) session.getAttribute("user");
String name = (String) session.getAttribute("name");

if (user == null) {
    out.print("{\"status\":\"NOT_LOGGED_IN\"}");
} else {
    String safeName = (name != null) ? name : "";

    out.print("{");
    out.print("\"status\":\"LOGGED_IN\",");
    out.print("\"email\":\"" + user + "\",");
    out.print("\"name\":\"" + safeName + "\"");
    out.print("}");
}
%>
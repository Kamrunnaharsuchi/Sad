<%@ page import="java.sql.*" %>

<%
String full_name = request.getParameter("full_name");
String dob = request.getParameter("dob");
String contact_number = request.getParameter("contact_number");
String email = request.getParameter("email");
String address = request.getParameter("address");
String nationality = request.getParameter("nationality");
String position = request.getParameter("position");
String dominant_foot = request.getParameter("dominant_foot");
String experience = request.getParameter("experience");
String previous_club = request.getParameter("previous_club");
String height = request.getParameter("height");
String username = request.getParameter("username");
String password = request.getParameter("password");
String jersey_number = request.getParameter("jersey_number");

Connection con = null;
PreparedStatement ps = null;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:xe",
        "system",
        "yourpassword");

    String sql = "INSERT INTO football_player "
        + "(full_name, dob, contact_number, email, address, nationality, position, dominant_foot, experience, previous_club, height, username, password, jersey_number) "
        + "VALUES (?, TO_DATE(?,'YYYY-MM-DD'), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    ps = con.prepareStatement(sql);

    ps.setString(1, full_name);
    ps.setString(2, dob);
    ps.setString(3, contact_number);
    ps.setString(4, email);
    ps.setString(5, address);
    ps.setString(6, nationality);
    ps.setString(7, position);
    ps.setString(8, dominant_foot);
    ps.setInt(9, Integer.parseInt(experience));
    ps.setString(10, previous_club);
    ps.setInt(11, Integer.parseInt(height));
    ps.setString(12, username);
    ps.setString(13, password);
    ps.setInt(14, Integer.parseInt(jersey_number));

    ps.executeUpdate();
    
    response.sendRedirect("confirmation.jsp");

} catch(Exception e) {
    out.println("Error: " + e);
}
%>
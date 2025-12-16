<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Rooms</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .bg-parallax {
            background-image:
              linear-gradient(to bottom right,
                rgba(2,6,23,0.85),
                rgba(15,23,42,0.85),
                rgba(2,6,23,0.95)
              ),
              url('images/lobby.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
    </style>
</head>

<body class="bg-parallax min-h-screen text-white">

<div class="max-w-7xl mx-auto px-8 py-14">

<%
String filter = request.getParameter("filter");

Connection con = null;
Statement stmt = null, countStmt = null;
ResultSet rs = null, countRs = null;

int totalRooms = 0, availableRooms = 0, bookedRooms = 0;

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@//192.168.0.191:1521/XE",
        "C##HOTEL",
        "hotel123"
    );

    countStmt = con.createStatement();
    countRs = countStmt.executeQuery(
        "SELECT COUNT(*) total, " +
        "SUM(CASE WHEN status='Available' THEN 1 ELSE 0 END) available, " +
        "SUM(CASE WHEN status='Booked' THEN 1 ELSE 0 END) booked FROM rooms"
    );

    if (countRs.next()) {
        totalRooms = countRs.getInt("total");
        availableRooms = countRs.getInt("available");
        bookedRooms = countRs.getInt("booked");
    }

    stmt = con.createStatement();
    if ("available".equalsIgnoreCase(filter)) {
        rs = stmt.executeQuery("SELECT * FROM rooms WHERE status='Available'");
    } else {
        rs = stmt.executeQuery("SELECT * FROM rooms");
    }
%>

<!-- Title -->
<h1 class="text-5xl font-extrabold text-center mb-12 tracking-wide drop-shadow-xl">
    🏨 Luxury Rooms
</h1>

<!-- Summary -->
<div class="grid grid-cols-1 md:grid-cols-3 gap-8 mb-14">

    <div class="bg-white/10 backdrop-blur-2xl border border-white/20 rounded-3xl p-7 text-center shadow-xl">
        <p class="text-slate-300 uppercase tracking-widest text-sm">Total Rooms</p>
        <h2 class="text-4xl font-bold mt-2"><%= totalRooms %></h2>
    </div>

    <div class="bg-emerald-500/10 backdrop-blur-2xl border border-emerald-400/40 rounded-3xl p-7 text-center shadow-xl">
        <p class="text-emerald-300 uppercase tracking-widest text-sm">Available</p>
        <h2 class="text-4xl font-bold text-emerald-200 mt-2"><%= availableRooms %></h2>
    </div>

    <div class="bg-rose-500/10 backdrop-blur-2xl border border-rose-400/40 rounded-3xl p-7 text-center shadow-xl">
        <p class="text-rose-300 uppercase tracking-widest text-sm">Booked</p>
        <h2 class="text-4xl font-bold text-rose-200 mt-2"><%= bookedRooms %></h2>
    </div>

</div>

<!-- Filters -->
<div class="flex justify-center gap-8 mb-16">

    <a href="viewRooms.jsp"
       class="px-8 py-3 rounded-2xl font-semibold tracking-wide transition-all duration-300
       <%= filter == null
            ? "bg-blue-600 shadow-[0_0_40px_rgba(59,130,246,0.6)] scale-105"
            : "bg-white/10 border border-white/30 hover:bg-white/20" %>">
        Show All
    </a>

    <a href="viewRooms.jsp?filter=available"
       class="px-8 py-3 rounded-2xl font-semibold tracking-wide transition-all duration-300
       <%= "available".equalsIgnoreCase(filter)
            ? "bg-emerald-600 shadow-[0_0_40px_rgba(16,185,129,0.6)] scale-105"
            : "bg-white/10 border border-white/30 hover:bg-white/20" %>">
        Available Only
    </a>

</div>

<!-- Cards -->
<div class="grid grid-cols-1 md:grid-cols-3 gap-10">

<%
while (rs.next()) {
    String type = rs.getString("room_type");
    String image = type.toLowerCase() + ".jpg";
    String status = rs.getString("status");
    boolean available = "Available".equalsIgnoreCase(status);
%>

<div class="<%= available
    ? "bg-white/10 border-white/30 hover:scale-[1.04]"
    : "bg-white/5 border-white/10 opacity-60 grayscale" %>
    border backdrop-blur-2xl rounded-3xl overflow-hidden shadow-[0_20px_60px_rgba(0,0,0,0.6)]
    transition-all duration-500">

    <div class="relative overflow-hidden">
        <img src="images/<%= image %>"
             class="w-full h-60 object-cover transition-transform duration-700 hover:scale-110">
        <div class="absolute inset-0 bg-gradient-to-t from-black/70 to-transparent"></div>
    </div>

    <div class="p-7">
        <h2 class="text-2xl font-bold mb-2 tracking-wide"><%= type %> Room</h2>
        <p class="text-slate-300 mb-4 text-lg">₹ <%= rs.getInt("price") %> / night</p>

        <span class="inline-block px-5 py-1.5 rounded-full text-sm font-semibold
            <%= available
                ? "bg-emerald-500/20 text-emerald-300"
                : "bg-rose-500/20 text-rose-300" %>">
            <%= status %>
        </span>
    </div>

</div>

<% } %>
</div>

<%
} catch (Exception e) {
    out.println("DB Error: " + e.getMessage());
} finally {
    try {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (countRs != null) countRs.close();
        if (countStmt != null) countStmt.close();
        if (con != null) con.close();
    } catch (Exception e) {}
}
%>

<div class="mt-20 text-center">
    <a href="dashboard.jsp"
       class="inline-block px-8 py-4 rounded-2xl bg-slate-700 hover:bg-slate-800
       shadow-lg transition font-semibold tracking-wide">
        ⬅ Back to Dashboard
    </a>
</div>

</div>
</body>
</html>

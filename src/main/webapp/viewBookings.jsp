<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Bookings</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        .bg-parallax {
            background-image:
              linear-gradient(to bottom right,
                rgba(2,6,23,0.92),
                rgba(15,23,42,0.92),
                rgba(2,6,23,0.96)
              ),
              url('images/hotel-bg.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
    </style>
</head>

<body class="min-h-screen bg-parallax flex items-center justify-center text-white">

<div class="w-full max-w-6xl px-6 py-16">

    <!-- Glass Container -->
    <div class="bg-white/10 backdrop-blur-2xl
                border border-white/20
                rounded-3xl shadow-[0_30px_80px_rgba(0,0,0,0.65)]
                p-12">

        <!-- Heading -->
        <h1 class="text-4xl md:text-5xl font-extrabold text-center mb-12 tracking-wide drop-shadow-xl">
            📄 Booking Records
        </h1>

        <%
        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;
        boolean hasData = false;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection(
                "jdbc:oracle:thin:@//192.168.0.191:1521/XE",
                "C##HOTEL",
                "hotel123"
            );

            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM bookings");
        %>

        <!-- Table -->
        <div class="overflow-x-auto">
            <table class="w-full border-collapse overflow-hidden rounded-2xl">

                <thead class="bg-black/40 text-slate-300 uppercase text-sm tracking-widest">
                    <tr>
                        <th class="px-8 py-5 text-left">Booking ID</th>
                        <th class="px-8 py-5 text-left">Customer ID</th>
                        <th class="px-8 py-5 text-left">Room ID</th>
                        <th class="px-8 py-5 text-left">Check In</th>
                        <th class="px-8 py-5 text-left">Check Out</th>
                    </tr>
                </thead>

                <tbody>
                <%
                while (rs.next()) {
                    hasData = true;
                %>
                    <tr class="border-b border-white/10
                               hover:bg-white/10 transition-all duration-300">
                        <td class="px-8 py-5 font-semibold text-slate-200">
                            <%= rs.getInt("booking_id") %>
                        </td>
                        <td class="px-8 py-5">
                            <%= rs.getInt("customer_id") %>
                        </td>
                        <td class="px-8 py-5">
                            <%= rs.getInt("room_id") %>
                        </td>
                        <td class="px-8 py-5 text-blue-300">
                            <%= rs.getDate("check_in") %>
                        </td>
                        <td class="px-8 py-5 text-emerald-300">
                            <%= rs.getDate("check_out") %>
                        </td>
                    </tr>
                <%
                }

                if (!hasData) {
                %>
                    <tr>
                        <td colspan="5" class="py-12 text-center text-rose-300 text-lg">
                            No bookings available
                        </td>
                    </tr>
                <%
                }
                %>
                </tbody>
            </table>
        </div>

        <%
        } catch (Exception e) {
        %>
            <div class="text-center text-rose-400 py-10">
                DB Error: <%= e.getMessage() %>
            </div>
        <%
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception e) {}
            try { if (stmt != null) stmt.close(); } catch(Exception e) {}
            try { if (con != null) con.close(); } catch(Exception e) {}
        }
        %>

        <!-- Back Button -->
        <div class="mt-14 text-center">
            <a href="dashboard.jsp"
               class="inline-flex items-center gap-2 px-10 py-4 rounded-2xl
                      bg-gradient-to-r from-cyan-500 to-blue-600
                      hover:scale-105 transition-all duration-300
                      font-semibold shadow-[0_15px_40px_rgba(59,130,246,0.6)]">
                ⬅ Back to Dashboard
            </a>
        </div>

    </div>
</div>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Customers</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        .bg-parallax {
            background-image:
              linear-gradient(to bottom right,
                rgba(2,6,23,0.9),
                rgba(15,23,42,0.9),
                rgba(2,6,23,0.95)
              ),
              url('images/customers.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
    </style>
</head>

<body class="min-h-screen bg-parallax text-white">

<div class="max-w-6xl mx-auto px-6 py-16">

    <!-- Heading -->
    <h1 class="text-5xl font-extrabold text-center mb-14 tracking-wide drop-shadow-xl">
        👤 Registered Customers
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
    rs = stmt.executeQuery("SELECT * FROM customers");
%>

    <!-- Glass Table Card -->
    <div class="bg-white/10 backdrop-blur-2xl rounded-3xl
                border border-white/20 shadow-[0_25px_70px_rgba(0,0,0,0.65)]
                overflow-hidden">

        <table class="w-full text-left">

            <thead class="bg-black/40">
                <tr class="uppercase tracking-widest text-sm text-slate-300">
                    <th class="px-8 py-5">Customer ID</th>
                    <th class="px-8 py-5">Name</th>
                    <th class="px-8 py-5">Email</th>
                    <th class="px-8 py-5">Phone</th>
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
                        <%= rs.getInt("customer_id") %>
                    </td>
                    <td class="px-8 py-5 font-medium text-white">
                        <%= rs.getString("name") %>
                    </td>
                    <td class="px-8 py-5 text-blue-300">
                        <%= rs.getString("email") %>
                    </td>
                    <td class="px-8 py-5 text-slate-200">
                        <%= rs.getString("phone") %>
                    </td>
                </tr>
<%
    }

    if (!hasData) {
%>
                <tr>
                    <td colspan="4" class="text-center py-12 text-rose-300 text-lg">
                        No customers found
                    </td>
                </tr>
<%
    }

} catch (Exception e) {
%>
                <tr>
                    <td colspan="4" class="text-center py-12 text-rose-400">
                        DB Error: <%= e.getMessage() %>
                    </td>
                </tr>
<%
} finally {
    try { if (rs != null) rs.close(); } catch(Exception e) {}
    try { if (stmt != null) stmt.close(); } catch(Exception e) {}
    try { if (con != null) con.close(); } catch(Exception e) {}
}
%>
            </tbody>
        </table>
    </div>

    <!-- Back Button -->
    <div class="text-center mt-16">
        <a href="dashboard.jsp"
           class="inline-flex items-center gap-2 px-10 py-4 rounded-2xl
                  bg-gradient-to-r from-cyan-500 to-blue-600
                  hover:scale-105 transition-all duration-300
                  font-semibold shadow-[0_15px_40px_rgba(59,130,246,0.6)]">
            ⬅ Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>

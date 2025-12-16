<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        .parallax {
            background-image: url('images/hotel-bg.jpg');
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
        }

        .text-shadow {
            text-shadow: 0 8px 25px rgba(0,0,0,0.8);
        }

        .card-glow {
            box-shadow:
              0 0 0 1px rgba(255,255,255,0.25),
              0 30px 60px rgba(0,0,0,0.6);
        }

        .card-glow:hover {
            box-shadow:
              0 0 0 1px rgba(255,255,255,0.5),
              0 40px 80px rgba(0,0,0,0.8);
        }
    </style>
</head>

<body class="min-h-screen text-white">

<div class="parallax min-h-screen">

    <!-- Overlay -->
    <div class="min-h-screen bg-gradient-to-b from-black/70 via-slate-900/70 to-black/80">

        <!-- Logout button -->
        <div class="absolute top-6 right-8 z-50">
            <a href="logout.jsp"
               class="px-6 py-3 rounded-full font-semibold
                      bg-red-500/80 backdrop-blur-md
                      hover:bg-red-600 transition
                      shadow-lg shadow-red-500/40">
                🔓 Logout
            </a>
        </div>

        <div class="max-w-7xl mx-auto px-10 py-20">

            <!-- Hero -->
            <div class="text-center mb-24">
                <h1 class="text-6xl font-extrabold tracking-widest mb-6 text-shadow">
                    Welcome, Admin
                </h1>
                <p class="text-xl text-slate-200 max-w-3xl mx-auto">
                    Manage rooms, customers, and bookings with a luxury hotel
                    management dashboard
                </p>
            </div>

            <!-- Cards -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-12">

                <!-- Rooms -->
                <a href="viewRooms.jsp"
                   class="card-glow bg-white/15 backdrop-blur-xl border border-white/30
                          rounded-3xl p-10 transition hover:scale-105">
                    <div class="text-5xl mb-6 text-yellow-400">🏨</div>
                    <h2 class="text-3xl font-bold mb-3">Rooms</h2>
                    <p class="text-slate-200">View & manage rooms</p>
                </a>

                <!-- Customers -->
                <a href="viewUsers.jsp"
                   class="card-glow bg-white/15 backdrop-blur-xl border border-white/30
                          rounded-3xl p-10 transition hover:scale-105">
                    <div class="text-5xl mb-6 text-violet-400">👤</div>
                    <h2 class="text-3xl font-bold mb-3">Customers</h2>
                    <p class="text-slate-200">Registered customers</p>
                </a>

                <!-- Bookings -->
                <a href="viewBookings.jsp"
                   class="card-glow bg-white/15 backdrop-blur-xl border border-white/30
                          rounded-3xl p-10 transition hover:scale-105">
                    <div class="text-5xl mb-6 text-teal-300">📅</div>
                    <h2 class="text-3xl font-bold mb-3">Bookings</h2>
                    <p class="text-slate-200">View bookings</p>
                </a>

                <!-- Add Room -->
                <a href="addRoom.jsp"
                   class="card-glow bg-gradient-to-r from-cyan-500 to-blue-600
                          rounded-3xl p-10 transition hover:scale-105">
                    <div class="text-5xl mb-6">➕</div>
                    <h2 class="text-3xl font-bold mb-3">Add Room</h2>
                    <p class="text-white/90">Add new hotel room</p>
                </a>

            </div>

            <!-- Footer -->
            <div class="mt-28 text-center text-slate-300 text-sm">
                © Hotel Management System • Ultra Premium Admin Panel
            </div>

        </div>
    </div>
</div>

</body>
</html>

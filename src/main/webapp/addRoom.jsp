<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Room</title>

    <!-- Tailwind -->
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        .bg-parallax {
            background-image:
              linear-gradient(to bottom right,
                rgba(2,6,23,0.92),
                rgba(15,23,42,0.92),
                rgba(2,6,23,0.96)
              ),
              url('images/addroom.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
    </style>
</head>

<body class="min-h-screen bg-parallax flex items-center justify-center text-white">

<div class="w-full max-w-lg px-6 py-16">

    <!-- Glass Card -->
    <div class="bg-white/10 backdrop-blur-2xl
                border border-white/20
                rounded-3xl
                shadow-[0_30px_80px_rgba(0,0,0,0.65)]
                p-12">

        <!-- Heading -->
        <h1 class="text-4xl font-extrabold text-center mb-10 tracking-wide drop-shadow-xl">
            ➕ Add New Room
        </h1>

        <!-- Form -->
        <form action="AddRoomServlet" method="post" class="space-y-7">

            <!-- Room ID -->
            <div>
                <label class="block mb-2 text-slate-300 tracking-wide">Room ID</label>
                <input type="number" name="room_id" required
                       class="w-full px-5 py-4 rounded-2xl
                              bg-white/10 border border-white/20
                              focus:outline-none focus:ring-2 focus:ring-blue-500
                              transition">
            </div>

            <!-- Room Type -->
            <div>
                <label class="block mb-2 text-slate-300 tracking-wide">Room Type</label>
                <input type="text" name="room_type" required
                       class="w-full px-5 py-4 rounded-2xl
                              bg-white/10 border border-white/20
                              focus:outline-none focus:ring-2 focus:ring-blue-500
                              transition">
            </div>

            <!-- Price -->
            <div>
                <label class="block mb-2 text-slate-300 tracking-wide">Price</label>
                <input type="number" name="price" required
                       class="w-full px-5 py-4 rounded-2xl
                              bg-white/10 border border-white/20
                              focus:outline-none focus:ring-2 focus:ring-blue-500
                              transition">
            </div>

            <!-- Status -->
            <div>
                <label class="block mb-2 text-slate-300 tracking-wide">Status</label>
                <select name="status"
                        class="w-full px-5 py-4 rounded-2xl
                               bg-white/10 border border-white/20
                               focus:outline-none focus:ring-2 focus:ring-blue-500
                               transition">
                    <option class="text-black" value="Available">Available</option>
                    <option class="text-black" value="Booked">Booked</option>
                </select>
            </div>

            <!-- Button -->
            <button type="submit"
                    class="w-full py-4 rounded-2xl text-lg font-semibold
                           bg-gradient-to-r from-blue-500 to-cyan-500
                           hover:scale-105 transition-all duration-300
                           shadow-[0_15px_40px_rgba(59,130,246,0.6)]">
                🚀 Add Room
            </button>
        </form>

        <!-- Back -->
        <div class="mt-10 text-center">
            <a href="dashboard.jsp"
               class="inline-flex items-center gap-2 px-6 py-3 rounded-xl
                      bg-white/10 border border-white/20
                      hover:bg-white/20 transition font-medium">
                ⬅ Back to Dashboard
            </a>
        </div>

    </div>
</div>

</body>
</html>

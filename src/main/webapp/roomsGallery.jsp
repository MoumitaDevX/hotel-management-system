<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Room Gallery</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Animation -->
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    animation: {
                        fade: 'fadeIn 0.7s ease-out',
                    },
                    keyframes: {
                        fadeIn: {
                            '0%': { opacity: 0, transform: 'translateY(10px)' },
                            '100%': { opacity: 1, transform: 'translateY(0)' },
                        }
                    }
                }
            }
        }
    </script>
</head>

<body class="bg-gradient-to-br from-slate-900 via-slate-800 to-slate-900 
             min-h-screen text-white">

<div class="max-w-7xl mx-auto px-8 py-12 animate-fade">

    <h1 class="text-4xl font-extrabold text-center mb-4">
        🏨 Our Rooms
    </h1>
    <p class="text-center text-slate-300 mb-12">
        Explore our premium room categories
    </p>

    <!-- Room Cards -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">

        <!-- Deluxe Room -->
        <div class="backdrop-blur-xl bg-white/10 border border-white/20 
                    rounded-3xl overflow-hidden shadow-2xl hover:scale-[1.03] transition">
            <img src="https://images.unsplash.com/photo-1505691938895-1758d7feb511"
                 class="w-full h-56 object-cover">
            <div class="p-6">
                <h2 class="text-2xl font-bold mb-2">Deluxe Room</h2>
                <p class="text-slate-300 mb-4">
                    Spacious room with modern interiors, ideal for comfort stay.
                </p>
                <p class="font-semibold text-emerald-400">
                    Starting from ₹2000 / night
                </p>
            </div>
        </div>

        <!-- Premium Room -->
        <div class="backdrop-blur-xl bg-white/10 border border-white/20 
                    rounded-3xl overflow-hidden shadow-2xl hover:scale-[1.03] transition">
            <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945"
                 class="w-full h-56 object-cover">
            <div class="p-6">
                <h2 class="text-2xl font-bold mb-2">Premium Room</h2>
                <p class="text-slate-300 mb-4">
                    Luxury room with premium amenities and elegant design.
                </p>
                <p class="font-semibold text-emerald-400">
                    Starting from ₹3500 / night
                </p>
            </div>
        </div>

        <!-- Basic Room -->
        <div class="backdrop-blur-xl bg-white/10 border border-white/20 
                    rounded-3xl overflow-hidden shadow-2xl hover:scale-[1.03] transition">
            <img src="https://images.unsplash.com/photo-1551882547-ff40c63fe5fa"
                 class="w-full h-56 object-cover">
            <div class="p-6">
                <h2 class="text-2xl font-bold mb-2">Basic Room</h2>
                <p class="text-slate-300 mb-4">
                    Affordable and cozy room suitable for short stays.
                </p>
                <p class="font-semibold text-emerald-400">
                    Starting from ₹1200 / night
                </p>
            </div>
        </div>

    </div>

    <!-- Back -->
    <div class="mt-14 text-center">
        <a href="dashboard.jsp"
           class="inline-block px-6 py-3 rounded-xl bg-slate-600 
                  hover:bg-slate-700 transition font-semibold">
            ⬅ Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>

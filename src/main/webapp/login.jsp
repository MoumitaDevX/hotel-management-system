<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Hotel Login</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Tailwind Animation Config -->
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    animation: {
                        fade: 'fadeIn 0.8s ease-out',
                    },
                    keyframes: {
                        fadeIn: {
                            '0%': { opacity: 0, transform: 'translateY(18px)' },
                            '100%': { opacity: 1, transform: 'translateY(0)' },
                        }
                    }
                }
            }
        }
    </script>

    <style>
        .parallax {
            background-image: url('images/hotel-bg.jpg');
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
        }

        .text-shadow {
            text-shadow: 0 10px 30px rgba(0,0,0,0.9);
        }
    </style>
</head>

<body class="min-h-screen text-white">

<div class="parallax min-h-screen flex items-center justify-center">

    <!-- Dark Overlay -->
    <div class="absolute inset-0 bg-gradient-to-b from-black/80 via-slate-900/80 to-black/90"></div>

    <!-- Login Card -->
    <div class="relative w-full max-w-md animate-fade">

        <div class="backdrop-blur-2xl bg-white/15 border border-white/30
                    shadow-[0_40px_80px_rgba(0,0,0,0.8)]
                    rounded-3xl p-12">

            <!-- Title -->
            <div class="text-center mb-10">
                <div class="text-5xl mb-4">🏨</div>
                <h1 class="text-4xl font-extrabold tracking-widest text-shadow">
                    Hotel Login
                </h1>
                <p class="text-slate-300 mt-3">
                    Welcome back, please sign in
                </p>
            </div>

            <!-- Login Form -->
            <form action="LoginServlet" method="post" class="space-y-7">

                <div>
                    <label class="block mb-2 text-slate-200">Username</label>
                    <input type="text" name="username" required
                           class="w-full px-5 py-3 rounded-xl bg-white/10
                                  border border-white/20 text-white
                                  placeholder-slate-400
                                  focus:outline-none focus:ring-2
                                  focus:ring-cyan-500">
                </div>

                <div>
                    <label class="block mb-2 text-slate-200">Password</label>
                    <input type="password" name="password" required
                           class="w-full px-5 py-3 rounded-xl bg-white/10
                                  border border-white/20 text-white
                                  placeholder-slate-400
                                  focus:outline-none focus:ring-2
                                  focus:ring-cyan-500">
                </div>

                <button type="submit"
                        class="w-full py-3 rounded-xl text-lg font-semibold
                               bg-gradient-to-r from-cyan-500 to-blue-600
                               hover:scale-[1.03] transition
                               shadow-lg shadow-cyan-500/30">
                    🔐 Login
                </button>
            </form>

            <!-- Footer -->
            <div class="mt-10 text-center text-slate-300 text-sm">
                © 2025 Hotel Management System
            </div>

        </div>
    </div>
</div>

</body>
</html>

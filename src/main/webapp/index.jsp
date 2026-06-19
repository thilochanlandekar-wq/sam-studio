<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home | Sam Photo Studio</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Poppins:wght@300;400;600&display=swap');
        
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #111; color: #fff; overflow-x: hidden; animation: pageFade 1.5s ease-in-out; }
        
        /* Glassmorphism Navbar with Slide Down Animation */
        nav { position: fixed; top: 0; width: 100%; background: rgba(0, 0, 0, 0.3); backdrop-filter: blur(15px); padding: 20px 50px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3); z-index: 1000; animation: slideDown 1s ease-out; border-bottom: 1px solid rgba(255,255,255,0.1); }
        
        /* Animated Logo */
        nav .logo { font-family: 'Playfair Display', serif; font-size: 2.2rem; color: #fff; font-weight: bold; text-shadow: 2px 2px 4px rgba(0,0,0,0.5); animation: pulseLogo 2s infinite alternate; cursor: pointer; }
        
        /* Stylish Navbar Links Animation with Staggered Fade-In */
        nav ul { list-style: none; display: flex; gap: 40px; }
        nav ul li { opacity: 0; animation: fadeInNav 0.8s ease forwards; }
        nav ul li:nth-child(1) { animation-delay: 0.3s; }
        nav ul li:nth-child(2) { animation-delay: 0.5s; }
        nav ul li:nth-child(3) { animation-delay: 0.7s; }
        nav ul li:nth-child(4) { animation-delay: 0.9s; }
        
        /* Navbar Hover Effect (Bounce & Underline) */
        nav ul li a { text-decoration: none; color: #fff; font-weight: 600; font-size: 1.1rem; position: relative; display: inline-block; padding: 5px 0; transition: all 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55); text-shadow: 1px 1px 3px rgba(0,0,0,0.6); }
        nav ul li a::after { content: ''; position: absolute; width: 0; height: 3px; bottom: 0; left: 50%; transform: translateX(-50%); background: #fff; transition: width 0.4s ease; border-radius: 2px; }
        nav ul li a:hover { color: #fff; transform: translateY(-4px) scale(1.1); text-shadow: 0 0 15px rgba(255,255,255,0.9); }
        nav ul li a:hover::after { width: 100%; box-shadow: 0 0 10px #fff; }

        /* Hero Section with Rainbow Sliding Background */
        .hero { height: 100vh; position: relative; display: flex; justify-content: center; align-items: center; text-align: center; overflow: hidden; }
        
        .hero::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            /* Vibrant Rainbow Gradient */
            background: linear-gradient(45deg, #ff0000, #ff7f00, #ffff00, #00ff00, #0000ff, #4b0082, #9400d3);
            background-size: 400% 400%;
            z-index: -2; 
            animation: rainbowSlide 10s ease infinite;
        }

        /* Dark overlay to make white text readable over bright rainbow */
        .hero::after {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.45); z-index: -1;
        }

        /* 3D Pop-in Animation for Center Content */
        .hero-content { opacity: 0; animation: popInContent 1.5s cubic-bezier(0.175, 0.885, 0.32, 1.275) 0.5s forwards; z-index: 1; }
        .hero h1 { font-family: 'Playfair Display', serif; font-size: 5.5rem; color: #fff; letter-spacing: 3px; text-shadow: 4px 4px 10px rgba(0,0,0,0.6); }
        .hero h1 span { color: #ffd700; font-style: italic; }
        .hero p { font-size: 1.4rem; margin: 20px 0 40px; color: #f0f0f0; text-shadow: 2px 2px 5px rgba(0,0,0,0.6); letter-spacing: 1px; }
        
        /* Floating Button with Expanding Fill Hover */
        .btn { padding: 15px 45px; background: rgba(255,255,255,0.1); color: #fff; text-decoration: none; font-weight: 600; font-size: 1.2rem; border: 2px solid #fff; border-radius: 50px; display: inline-block; position: relative; overflow: hidden; z-index: 1; backdrop-filter: blur(5px); transition: all 0.4s ease; animation: floatBtn 3s ease-in-out infinite; }
        .btn::before { content: ''; position: absolute; top: 50%; left: 50%; width: 300px; height: 300px; background: #fff; border-radius: 50%; transform: translate(-50%, -50%) scale(0); transition: all 0.5s ease; z-index: -1; }
        .btn:hover::before { transform: translate(-50%, -50%) scale(1); }
        .btn:hover { color: #000; box-shadow: 0 10px 25px rgba(255, 255, 255, 0.6); transform: translateY(-5px) scale(1.05); }

        /* --- ALL ANIMATION KEYFRAMES --- */
        
        /* Page Load Fade */
        @keyframes pageFade { 
            from { opacity: 0; filter: blur(10px); } 
            to { opacity: 1; filter: blur(0); } 
        }
        
        /* Rainbow Sliding Effect */
        @keyframes rainbowSlide { 
            0% { background-position: 0% 50%; } 
            50% { background-position: 100% 50%; } 
            100% { background-position: 0% 50%; } 
        }
        
        /* Navbar Slide Down */
        @keyframes slideDown { 
            from { transform: translateY(-100%); opacity: 0; } 
            to { transform: translateY(0); opacity: 1; } 
        }
        
        /* Staggered Navbar Item Fade In */
        @keyframes fadeInNav { 
            from { opacity: 0; transform: translateY(-20px); } 
            to { opacity: 1; transform: translateY(0); } 
        }
        
        /* Logo Glowing Pulse */
        @keyframes pulseLogo { 
            0% { transform: scale(1); text-shadow: 0 0 5px rgba(255,255,255,0.5); } 
            100% { transform: scale(1.05); text-shadow: 0 0 20px rgba(255,215,0,0.8); } 
        }
        
        /* Main Content 3D Pop In */
        @keyframes popInContent { 
            0% { opacity: 0; transform: scale(0.8) translateY(50px); } 
            100% { opacity: 1; transform: scale(1) translateY(0); } 
        }
        
        /* Floating Animation for Button */
        @keyframes floatBtn { 
            0%, 100% { transform: translateY(0); } 
            50% { transform: translateY(-10px); } 
        }
    </style>
</head>
<body>
    <nav>
        <div class="logo">Sam Studio</div>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="packages.jsp">Packages</a></li>
            <li><a href="book.jsp">Book Now</a></li>
        </ul>
    </nav>
    <header class="hero">
        <div class="hero-content">
            <h1>Sam <span>Studio</span></h1>
            <p>Capturing pure emotions in elegant, timeless frames.</p>
            <a href="packages.jsp" class="btn">Explore Packages</a>
        </div>
    </header>
</body>
</html>
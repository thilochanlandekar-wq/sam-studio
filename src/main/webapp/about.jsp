<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About | Sam Photo Studio</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Poppins:wght@300;400;600&display=swap');
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #fafafa; color: #333; animation: pageFade 0.8s ease-in-out; }
        
        nav { position: fixed; top: 0; width: 100%; background: rgba(255, 255, 255, 0.9); backdrop-filter: blur(10px); padding: 20px 50px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); z-index: 1000; }
        nav .logo { font-family: 'Playfair Display', serif; font-size: 2rem; color: #d4af37; font-weight: bold; }
        nav ul { list-style: none; display: flex; gap: 35px; }
        nav ul li a { text-decoration: none; color: #444; font-weight: 600; font-size: 1.05rem; transition: 0.3s; }
        nav ul li a:hover { color: #d4af37; }

        .about-container { display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 120px 10%; gap: 50px; }
        .about-text { flex: 1; animation: slideRight 1s ease-out; }
        .about-text h2 { font-family: 'Playfair Display', serif; font-size: 3.5rem; color: #111; margin-bottom: 20px; position: relative; }
        .about-text h2::after { content: ''; display: block; width: 80px; height: 3px; background: #d4af37; margin-top: 15px; }
        .about-text p { font-size: 1.1rem; color: #666; line-height: 1.8; margin-bottom: 20px; }
        
        .about-image { flex: 1; animation: slideLeft 1s ease-out; }
        .about-image img { width: 100%; border-radius: 20px; box-shadow: 0 20px 40px rgba(0,0,0,0.1); transition: 0.5s; }
        .about-image img:hover { transform: scale(1.03); }

        @keyframes pageFade { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideRight { from { opacity: 0; transform: translateX(-50px); } to { opacity: 1; transform: translateX(0); } }
        @keyframes slideLeft { from { opacity: 0; transform: translateX(50px); } to { opacity: 1; transform: translateX(0); } }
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
    <div class="about-container">
        <div class="about-text">
            <h2>The Art of <br>Memory</h2>
            <p>Welcome to Sam Photo Studio. Humara maqsad sirf photo khichna nahi hai, balki aapki feelings, muskurahat aur special moments ko ek frame me freeze karna hai.</p>
            <p>We specialize in bringing out the most natural, authentic, and cinematic aspects of your life's biggest days.</p>
        </div>
        <div class="about-image">
            <img src="https://images.unsplash.com/photo-1542038784456-1ea8e935640e?q=80&w=1000&auto=format&fit=crop" alt="Photography">
        </div>
    </div>
</body>
</html>
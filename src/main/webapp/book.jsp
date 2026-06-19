<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Now | Sam Photo Studio</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,600&family=Poppins:wght@300;400;600&display=swap');
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background: url('https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=1964') center/cover fixed; color: #333; padding-top: 120px; animation: pageFade 0.8s ease-in; }
        
        /* Blur overlay for background */
        .overlay { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(255, 255, 255, 0.85); backdrop-filter: blur(8px); z-index: -1; }

        nav { position: fixed; top: 0; width: 100%; background: transparent; padding: 20px 50px; display: flex; justify-content: space-between; align-items: center; z-index: 1000; }
        nav .logo { font-family: 'Playfair Display', serif; font-size: 2rem; color: #d4af37; font-weight: bold; text-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        nav ul { list-style: none; display: flex; gap: 35px; }
        nav ul li a { text-decoration: none; color: #333; font-weight: 600; font-size: 1.05rem; transition: 0.3s; }
        nav ul li a:hover { color: #d4af37; }

        .booking-container { max-width: 550px; margin: 0 auto; background: #fff; padding: 50px 40px; border-radius: 20px; box-shadow: 0 20px 50px rgba(0,0,0,0.15); border-top: 5px solid #d4af37; animation: slideUpForm 1s ease-out; }
        
        .booking-container h2 { font-family: 'Playfair Display', serif; font-size: 2.5rem; text-align: center; color: #111; margin-bottom: 30px; }

        .input-group { margin-bottom: 25px; position: relative; }
        .input-group input, .input-group select { width: 100%; padding: 15px 20px; background: #f8f9fa; border: 2px solid transparent; border-radius: 10px; font-size: 1rem; color: #333; transition: all 0.3s ease; }
        
        .input-group input:focus, .input-group select:focus { outline: none; border-color: #d4af37; background: #fff; box-shadow: 0 0 15px rgba(212, 175, 55, 0.2); transform: translateY(-2px); }
        
        .btn-submit { width: 100%; padding: 18px; background: linear-gradient(135deg, #d4af37, #bfa032); color: #fff; border: none; font-size: 1.2rem; font-weight: bold; border-radius: 10px; cursor: pointer; transition: 0.4s; text-transform: uppercase; letter-spacing: 1px; box-shadow: 0 10px 20px rgba(212, 175, 55, 0.3); }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 15px 25px rgba(212, 175, 55, 0.4); }

        @keyframes pageFade { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideUpForm { from { opacity: 0; transform: translateY(50px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>
    <div class="overlay"></div>
    <nav>
        <div class="logo">Sam Studio</div>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="packages.jsp">Packages</a></li>
            <li><a href="book.jsp">Book Now</a></li>
        </ul>
    </nav>
    <div class="booking-container">
        <h2>Reserve Your Date</h2>
        <form action="BookingServlet" method="POST">
            <div class="input-group">
                <input type="text" name="clientName" placeholder="Full Name" required>
            </div>
            <div class="input-group">
                <input type="email" name="clientEmail" placeholder="Email Address" required>
            </div>
            <div class="input-group">
                <input type="number" name="clientBudget" placeholder="Estimated Budget (₹)" required>
            </div>
            <div class="input-group">
                <select name="shootType" required>
                    <option value="" disabled selected>Choose Service Type...</option>
                    <option value="wedding">Wedding Shoot</option>
                    <option value="prewedding">Pre-Wedding</option>
                    <option value="cinematic">Cinematic Video</option>
                    <option value="birthday">Birthday Shoot</option>
                    <option value="album">Premium Album</option>
                </select>
            </div>
            <button type="submit" class="btn-submit">Submit Request</button>
        </form>
    </div>
</body>
</html>
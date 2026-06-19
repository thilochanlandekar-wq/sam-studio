<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Packages | Sam Photo Studio</title>
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@300;400;500;600&display=swap');

        /* General Styling */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #f8f9fa; color: #333; overflow-x: hidden; }

        /* Navbar Styling */
        nav { 
            position: fixed; top: 0; width: 100%; background: #fff; padding: 20px 50px; 
            display: flex; justify-content: space-between; align-items: center; 
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); z-index: 100; 
        }
        nav .logo { font-family: 'Playfair Display', serif; font-size: 2rem; color: #d4af37; font-weight: bold; }
        nav ul { list-style: none; display: flex; gap: 35px; }
        nav ul li a { text-decoration: none; color: #444; font-weight: 600; font-size: 1.05rem; transition: 0.3s; }
        nav ul li a:hover, nav ul li a.active { color: #d4af37; }

        /* Page Content & Table Styling */
        .container { max-width: 1100px; margin: 120px auto 50px auto; padding: 20px; animation: fadeIn 1s ease; }
        .page-title { text-align: center; font-family: 'Playfair Display', serif; font-size: 3rem; color: #222; margin-bottom: 40px; }
        
        .table-wrapper { background: #fff; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); overflow: hidden; }
        table { width: 100%; border-collapse: collapse; text-align: left; }
        
        thead { background: #d4af37; color: #fff; }
        th { padding: 20px; font-weight: 600; letter-spacing: 1px; text-transform: uppercase; font-size: 0.95rem; }
        td { padding: 20px; border-bottom: 1px solid #eee; vertical-align: middle; font-weight: 500; }
        
        tbody tr { transition: background 0.3s ease, transform 0.3s ease; }
        tbody tr:hover { background: #fcfaf5; transform: scale(1.01); box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        
        /* Table Images */
        .demo-img { width: 120px; height: 80px; object-fit: cover; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); transition: 0.3s; }
        .demo-img:hover { transform: scale(1.1); }

        /* Action Buttons */
        .btn-custom { 
            background: transparent; color: #d4af37; border: 2px solid #d4af37; 
            padding: 8px 20px; border-radius: 30px; cursor: pointer; font-weight: 600; 
            transition: all 0.3s ease; font-size: 0.9rem;
        }
        .btn-custom:hover { background: #d4af37; color: #fff; box-shadow: 0 5px 15px rgba(212, 175, 55, 0.4); transform: translateY(-2px); }

        /* --- Customizer Modal (Popup) Styling --- */
        .modal-overlay { 
            position: fixed; top: 0; left: 0; width: 100%; height: 100%; 
            background: rgba(0,0,0,0.5); backdrop-filter: blur(5px);
            display: flex; justify-content: center; align-items: center; 
            z-index: 1000; opacity: 0; visibility: hidden; transition: 0.3s ease; 
        }
        .modal-overlay.active { opacity: 1; visibility: visible; }
        
        .modal-box { 
            background: #fff; padding: 40px; border-radius: 20px; width: 90%; max-width: 500px; 
            box-shadow: 0 20px 50px rgba(0,0,0,0.2); transform: translateY(-50px); transition: 0.4s ease; 
            position: relative;
        }
        .modal-overlay.active .modal-box { transform: translateY(0); }
        
        .close-btn { position: absolute; top: 20px; right: 25px; font-size: 1.5rem; cursor: pointer; color: #888; transition: 0.3s; }
        .close-btn:hover { color: #d9534f; transform: rotate(90deg); }
        
        .modal-title { font-family: 'Playfair Display', serif; color: #d4af37; font-size: 2rem; border-bottom: 2px dashed #eee; padding-bottom: 15px; margin-bottom: 20px; }
        
        .addon-list { display: flex; flex-direction: column; gap: 15px; margin-bottom: 25px; }
        .addon-item { display: flex; justify-content: space-between; align-items: center; background: #f9f9f9; padding: 15px; border-radius: 10px; border: 1px solid #eee; cursor: pointer; transition: 0.3s; }
        .addon-item:hover { border-color: #d4af37; background: #fffbf0; }
        .addon-item label { cursor: pointer; font-weight: 500; display: flex; align-items: center; gap: 10px; width: 100%; }
        .addon-price { color: #2ecc71; font-weight: 600; }
        
        /* Checkbox styling */
        input[type="checkbox"] { width: 18px; height: 18px; accent-color: #d4af37; cursor: pointer; }

        .total-box { background: #111; color: #fff; padding: 20px; border-radius: 10px; text-align: center; margin-bottom: 20px; }
        .total-box h3 { font-size: 1.2rem; font-weight: 400; color: #ccc; }
        .total-box .price { font-size: 2.5rem; font-weight: bold; color: #d4af37; }

        .btn-book { background: #d4af37; color: #fff; border: none; width: 100%; padding: 15px; border-radius: 10px; font-size: 1.1rem; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-book:hover { background: #bfa032; box-shadow: 0 5px 15px rgba(212, 175, 55, 0.4); }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>

    <nav>
        <div class="logo">Sam Studio</div>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="packages.jsp" class="active">Packages</a></li>
            <li><a href="book.jsp">Book Now</a></li>
        </ul>
    </nav>

    <div class="container">
        <h1 class="page-title">Our Photography Collections</h1>
        
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Service Collection</th>
                        <th>Visual Demo</th>
                        <th>Est. Duration</th>
                        <th>Investment Range</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>Wedding Shoot</strong></td>
                        <td><img src="https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=500" alt="Wedding" class="demo-img"></td>
                        <td>2-3 Days</td>
                        <td style="color: #d4af37;">₹50,000 - ₹1,00,000</td>
                        <td><button class="btn-custom" onclick="openModal('Wedding Shoot', 50000)">Customize</button></td>
                    </tr>
                    <tr>
                        <td><strong>Pre-Wedding</strong></td>
                        <td><img src="https://images.unsplash.com/photo-1583939003579-730e3918a45a?w=500" alt="Pre Wedding" class="demo-img"></td>
                        <td>1 Day</td>
                        <td style="color: #d4af37;">₹25,000 - ₹40,000</td>
                        <td><button class="btn-custom" onclick="openModal('Pre-Wedding', 25000)">Customize</button></td>
                    </tr>
                    <tr>
                        <td><strong>Cinematic Video</strong></td>
                        <td><img src="https://images.unsplash.com/photo-1604076913837-52ab5629fba9?w=500" alt="Cinematic" class="demo-img"></td>
                        <td>1-2 Days</td>
                        <td style="color: #d4af37;">₹35,000+</td>
                        <td><button class="btn-custom" onclick="openModal('Cinematic Video', 35000)">Customize</button></td>
                    </tr>
                    <tr>
                        <td><strong>Birthday Shoot</strong></td>
                        <td><img src="https://images.unsplash.com/photo-1530103862676-de8c9debad1d?w=500" alt="Birthday" class="demo-img"></td>
                        <td>4-6 Hours</td>
                        <td style="color: #d4af37;">₹8,000 - ₹15,000</td>
                        <td><button class="btn-custom" onclick="openModal('Birthday Shoot', 8000)">Customize</button></td>
                    </tr>
                    <tr>
                        <td><strong>Premium Albums</strong></td>
                        <td><img src="https://images.unsplash.com/photo-1541701494587-cb58502866ab?w=500" alt="Album" class="demo-img"></td>
                        <td>Delivered in 1 Week</td>
                        <td style="color: #d4af37;">₹4,000 - ₹8,000</td>
                        <td><button class="btn-custom" onclick="openModal('Premium Albums', 4000)">Customize</button></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <div class="modal-overlay" id="customModal">
        <div class="modal-box">
            <span class="close-btn" onclick="closeModal()">&#10006;</span>
            <h2 class="modal-title" id="modalTitle">Customize Package</h2>
            
            <div class="addon-list">
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="5000" onchange="calculateTotal()"> 🚁 Drone Coverage</label>
                    <span class="addon-price">+₹5,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="8000" onchange="calculateTotal()"> 🎞️ Cinematic 4K Teaser</label>
                    <span class="addon-price">+₹8,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="3000" onchange="calculateTotal()"> 📸 Extra Photographer</label>
                    <span class="addon-price">+₹3,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="6000" onchange="calculateTotal()"> 📓 50-Page Premium Photobook</label>
                    <span class="addon-price">+₹6,000</span>
                </div>
            </div>

            <div class="total-box">
                <h3>Estimated Investment</h3>
                <div class="price" id="totalPrice">₹0</div>
            </div>

            <button class="btn-book" onclick="window.location.href='book.jsp'">Confirm & Proceed to Book</button>
        </div>
    </div>

    <script>
        let currentBasePrice = 0;

        function openModal(serviceName, basePrice) {
            document.getElementById('modalTitle').innerText = 'Customize ' + serviceName;
            currentBasePrice = basePrice;
            
            // Reset all checkboxes when opening a new package
            let checkboxes = document.querySelectorAll('.addon-checkbox');
            checkboxes.forEach(cb => cb.checked = false);
            
            calculateTotal(); // Calculate initial price
            document.getElementById('customModal').classList.add('active');
        }

        function closeModal() {
            document.getElementById('customModal').classList.remove('active');
        }

        function calculateTotal() {
            let total = currentBasePrice;
            let checkboxes = document.querySelectorAll('.addon-checkbox');
            
            // Add value of checked addons
            checkboxes.forEach(cb => {
                if (cb.checked) {
                    total += parseInt(cb.value);
                }
            });

            // Format number to Indian Currency style (e.g., 50,000)
            document.getElementById('totalPrice').innerText = '₹' + total.toLocaleString('en-IN');
        }
    </script>

</body>
</html>
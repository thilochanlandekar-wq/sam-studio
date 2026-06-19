<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // URL se data fetch karna
    String pkgName = request.getParameter("pkg");
    String basePriceStr = request.getParameter("price");
    
    // Agar direct page open kiya ho bina package select kiye
    if(pkgName == null) pkgName = "Custom Studio Package";
    if(basePriceStr == null) basePriceStr = "0";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customize <%= pkgName %> | Sam Studio</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@300;400;500;600&display=swap');

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #fcfcfc; color: #333; }

        /* Navbar Styling */
        nav { 
            position: fixed; top: 0; width: 100%; background: #fff; padding: 20px 50px; 
            display: flex; justify-content: space-between; align-items: center; 
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05); z-index: 100; 
        }
        nav .logo { font-family: 'Playfair Display', serif; font-size: 2rem; color: #d4af37; font-weight: bold; }
        nav ul { list-style: none; display: flex; gap: 35px; }
        nav ul li a { text-decoration: none; color: #444; font-weight: 600; font-size: 1.05rem; transition: 0.3s; }

        /* Main Container Layout */
        .container { max-width: 1000px; margin: 130px auto 50px auto; display: flex; gap: 40px; padding: 20px; animation: slideUp 0.8s ease; }
        
        .left-panel { flex: 1; background: #fff; padding: 40px; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.06); }
        .right-panel { width: 350px; background: #111; color: #fff; padding: 40px; border-radius: 20px; box-shadow: 0 15px 40px rgba(0,0,0,0.2); height: fit-content; position: sticky; top: 130px;}

        h1 { font-family: 'Playfair Display', serif; color: #d4af37; font-size: 2.2rem; margin-bottom: 10px; }
        p.subtitle { color: #777; margin-bottom: 30px; font-size: 0.95rem; }

        /* Add-on List Options */
        .addon-list { display: flex; flex-direction: column; gap: 15px; }
        .addon-item { 
            display: flex; justify-content: space-between; align-items: center; background: #f9f9f9; 
            padding: 20px; border-radius: 12px; border: 1px solid #eaeaea; cursor: pointer; transition: 0.3s; 
        }
        .addon-item:hover { border-color: #d4af37; background: #fffbf0; transform: translateY(-2px); }
        .addon-item label { cursor: pointer; font-weight: 500; display: flex; align-items: center; gap: 15px; width: 100%; font-size: 1.1rem; }
        .addon-price { color: #d4af37; font-weight: 600; font-size: 1.1rem; }
        input[type="checkbox"] { width: 22px; height: 22px; accent-color: #d4af37; cursor: pointer; }

        /* Right Panel Summary */
        .summary-title { font-size: 1.2rem; margin-bottom: 20px; border-bottom: 1px solid #333; padding-bottom: 10px; color: #aaa; }
        .base-price-row { display: flex; justify-content: space-between; margin-bottom: 20px; font-size: 1.1rem; }
        
        .total-box { margin-top: 30px; padding-top: 20px; border-top: 2px dashed #444; text-align: center; }
        .total-box h3 { font-size: 1rem; color: #ccc; margin-bottom: 5px; text-transform: uppercase; letter-spacing: 1px;}
        .total-box .price { font-size: 3rem; font-weight: bold; color: #d4af37; }

        .btn-book { 
            background: #d4af37; color: #fff; border: none; width: 100%; padding: 18px; 
            border-radius: 10px; font-size: 1.1rem; font-weight: bold; cursor: pointer; 
            transition: 0.3s; margin-top: 25px; text-transform: uppercase; letter-spacing: 1px;
        }
        .btn-book:hover { background: #bfa032; box-shadow: 0 5px 20px rgba(212, 175, 55, 0.4); transform: scale(1.02); }

        .back-link { display: inline-block; margin-top: 20px; color: #aaa; text-decoration: none; font-size: 0.9rem; transition: 0.3s; }
        .back-link:hover { color: #fff; }

        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>

    <nav>
        <div class="logo">Sam Studio</div>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="packages.jsp" class="active">Packages</a></li>
        </ul>
    </nav>

    <div class="container">
        <!-- Left Side: Add-ons Selection -->
        <div class="left-panel">
            <h1>Build Your <%= pkgName %></h1>
            <p class="subtitle">Personalize your package by selecting premium add-ons below.</p>
            
            <div class="addon-list">
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="5000" onchange="calculateTotal()"> 🚁 Aerial Drone Coverage</label>
                    <span class="addon-price">+₹5,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="8000" onchange="calculateTotal()"> 🎞️ Cinematic 4K Teaser (1 Min)</label>
                    <span class="addon-price">+₹8,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="3000" onchange="calculateTotal()"> 📸 Extra Candid Photographer</label>
                    <span class="addon-price">+₹3,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="6000" onchange="calculateTotal()"> 📓 50-Page Premium Canvera Album</label>
                    <span class="addon-price">+₹6,000</span>
                </div>
                <div class="addon-item">
                    <label><input type="checkbox" class="addon-checkbox" value="12000" onchange="calculateTotal()"> 🎥 Pre-Wedding Love Story Video</label>
                    <span class="addon-price">+₹12,000</span>
                </div>
            </div>
        </div>

        <!-- Right Side: Sticky Price Summary -->
        <div class="right-panel">
            <h3 class="summary-title">Order Summary</h3>
            
            <div class="base-price-row">
                <span>Base Package</span>
                <span style="color: #d4af37;">₹<%= basePriceStr %></span>
            </div>
            
            <div id="selectedAddons" style="color: #888; font-size: 0.9rem; line-height: 1.8; margin-bottom: 20px;">
                <!-- JavaScript will inject selected add-on names here -->
            </div>

            <div class="total-box">
                <h3>Final Investment</h3>
                <div class="price" id="totalPrice">₹<%= basePriceStr %></div>
            </div>

            <button class="btn-book" onclick="window.location.href='book.jsp'">Proceed to Book</button>
            <div style="text-align: center;">
                <a href="packages.jsp" class="back-link">&larr; Back to Packages</a>
            </div>
        </div>
    </div>

    <script>
        // Getting base price securely from the JSP injection
        let basePrice = parseInt("<%= basePriceStr %>");

        function calculateTotal() {
            let total = basePrice;
            let checkboxes = document.querySelectorAll('.addon-checkbox');
            let addonsText = "";

            checkboxes.forEach(cb => {
                if (cb.checked) {
                    total += parseInt(cb.value);
                    // Extract text next to the checkbox
                    let itemName = cb.parentElement.innerText.trim();
                    addonsText += `<div style="display:flex; justify-content:space-between;"><span>+ ${itemName}</span> <span>₹${cb.value}</span></div>`;
                }
            });

            // Update live price text
            document.getElementById('totalPrice').innerText = '₹' + total.toLocaleString('en-IN');
            
            // Show selected items in the summary box
            if(addonsText === "") {
                document.getElementById('selectedAddons').innerHTML = "<em>No add-ons selected.</em>";
            } else {
                document.getElementById('selectedAddons').innerHTML = addonsText;
            }
        }
        
        // Initialize once on page load
        window.onload = calculateTotal;
    </script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Sam Photo Studio</title>
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600&family=Poppins:wght@300;400;500;600&display=swap');

        /* CSS Variables for Light/Dark Mode & Theming */
        :root {
            --primary: #d4af37;
            --bg-color: #f4f5f8;
            --text-main: #333333;
            --text-muted: #666666;
            --card-bg: rgba(255, 255, 255, 0.85);
            --sidebar-bg: rgba(255, 255, 255, 0.7);
            --input-bg: rgba(255, 255, 255, 0.9);
            --border-color: rgba(0, 0, 0, 0.1);
            --hover-bg: #ffffff;
        }

        /* Dark Mode Variables */
        body.dark-mode {
            --bg-color: #121212;
            --text-main: #f1f1f1;
            --text-muted: #aaaaaa;
            --card-bg: rgba(30, 30, 30, 0.85);
            --sidebar-bg: rgba(20, 20, 20, 0.8);
            --input-bg: rgba(40, 40, 40, 0.9);
            --border-color: rgba(255, 255, 255, 0.1);
            --hover-bg: #2a2a2a;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; transition: background-color 0.4s ease, color 0.4s ease; }
        
        body { 
            background-color: var(--bg-color); color: var(--text-main); overflow-x: hidden;
            background-image: radial-gradient(circle at 50% 0%, var(--primary) 0%, transparent 40%);
            background-repeat: no-repeat;
        }
        
        /* Sidebar Styling */
        .sidebar { 
            width: 260px; height: 100vh; position: fixed; padding: 30px 20px; z-index: 100;
            background: var(--sidebar-bg); backdrop-filter: blur(15px); border-right: 1px solid var(--border-color);
        }
        .sidebar h2 { 
            font-family: 'Playfair Display', serif; color: var(--primary); font-size: 2rem; 
            margin-bottom: 40px; text-transform: uppercase; text-align: center; 
        }
        .sidebar a { 
            display: block; padding: 12px 15px; color: var(--text-muted); text-decoration: none; font-weight: 500; 
            margin-bottom: 10px; border-radius: 8px; cursor: pointer; position: relative; overflow: hidden;
        }
        .sidebar a::before { 
            content: ''; position: absolute; left: 0; top: 0; height: 100%; width: 4px; 
            background: var(--primary); transform: scaleY(0); transition: 0.3s; border-radius: 4px;
        }
        .sidebar a:hover, .sidebar a.active { color: var(--primary); background: rgba(150, 150, 150, 0.1); padding-left: 20px; }
        .sidebar a:hover::before, .sidebar a.active::before { transform: scaleY(1); }
        .sidebar a.logout { color: #e74c3c; margin-top: 50px; }
        .sidebar a.logout::before { background: #e74c3c; }

        /* Main Content area */
        .content { margin-left: 260px; padding: 40px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; border-bottom: 1px solid var(--border-color); padding-bottom: 20px;}
        h1 { font-family: 'Playfair Display', serif; font-size: 2.5rem; color: var(--text-main); }
        
        /* Page Sections (For Tabs) */
        .page-section { display: none; animation: fadeIn 0.5s ease; }
        .page-section.active { display: block; }

        /* Cards */
        .card { 
            background: var(--card-bg); backdrop-filter: blur(15px); padding: 30px; 
            border-radius: 15px; border: 1px solid var(--border-color); margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.05);
        }
        .card h2 { color: var(--primary); margin-bottom: 20px; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; }

        /* Dashboard Stats Grid */
        .stats-grid { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-box { flex: 1; background: var(--card-bg); padding: 25px; border-radius: 15px; border: 1px solid var(--border-color); text-align: center; }
        .stat-box h3 { font-size: 2rem; color: var(--primary); margin-bottom: 5px; }
        .stat-box p { color: var(--text-muted); font-size: 0.9rem; text-transform: uppercase; letter-spacing: 1px;}

        /* Tables & Inputs */
        table { width: 100%; border-collapse: collapse; }
        th { color: var(--text-muted); text-align: left; padding: 15px; border-bottom: 1px solid var(--border-color); }
        td { padding: 15px; border-bottom: 1px solid var(--border-color); vertical-align: middle; }
        tr:hover { background: var(--hover-bg); }
        
        .admin-input { 
            padding: 10px; border: 1px solid var(--border-color); border-radius: 8px; 
            background: var(--input-bg); color: var(--text-main); width: 100%; 
        }
        .admin-input:focus { outline: none; border-color: var(--primary); }
        
        /* Buttons & Badges */
        .btn { padding: 10px 20px; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; color: #fff; }
        .btn-update { background: #444; }
        .btn-update:hover { background: #222; }
        .btn-accept { background: var(--primary); }
        .btn-accept:hover { opacity: 0.9; }
        .badge { padding: 5px 12px; border-radius: 20px; font-size: 0.8rem; font-weight: bold; }
        .badge.pending { background: rgba(243, 156, 18, 0.2); color: #f39c12; }

        /* Upload Preview Area */
        .upload-area { display: flex; gap: 30px; align-items: flex-start; flex-wrap: wrap; }
        .preview-box { 
            width: 300px; height: 200px; border: 2px dashed var(--border-color); border-radius: 12px;
            display: flex; justify-content: center; align-items: center; overflow: hidden; background: var(--hover-bg);
        }
        .preview-box img { width: 100%; height: 100%; object-fit: cover; display: none; }
        .preview-placeholder { color: var(--text-muted); text-align: center; }

        /* Settings Area */
        .settings-row { display: flex; justify-content: space-between; align-items: center; padding: 15px 0; border-bottom: 1px solid var(--border-color); }
        
        /* Toggle Switch for Dark Mode */
        .switch { position: relative; display: inline-block; width: 50px; height: 26px; }
        .switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; top: 0; left: 0; right: 0; bottom: 0; background-color: #ccc; transition: .4s; border-radius: 34px; }
        .slider:before { position: absolute; content: ""; height: 18px; width: 18px; left: 4px; bottom: 4px; background-color: white; transition: .4s; border-radius: 50%; }
        input:checked + .slider { background-color: var(--primary); }
        input:checked + .slider:before { transform: translateX(24px); }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>

    <div class="sidebar">
        <h2>Sam Studio</h2>
        <a onclick="switchTab('dashboard', this)" class="nav-link active">Dashboard</a>
        <a onclick="switchTab('bookings', this)" class="nav-link">Manage Bookings</a>
        
        <a onclick="switchTab('manage-packages', this)" class="nav-link">Manage Packages</a> 
        
        <a onclick="switchTab('upload', this)" class="nav-link">Upload Portfolio</a>
        <a onclick="switchTab('settings', this)" class="nav-link">Settings</a>
        <a href="#" class="logout">Logout</a>
    </div>

    <div class="content">
        <div class="header">
            <h1>Admin Panel</h1>
            <p style="color: var(--text-muted);">Today: <%= new java.util.Date().toString().substring(0, 10) %></p>
        </div>

        <div id="dashboard" class="page-section active">
            <div class="stats-grid">
                <div class="stat-box">
                    <h3>124</h3>
                    <p>Total Bookings</p>
                </div>
                <div class="stat-box">
                    <h3>12</h3>
                    <p>Pending Requests</p>
                </div>
                <div class="stat-box">
                    <h3>₹4.5L</h3>
                    <p>Revenue This Month</p>
                </div>
            </div>
            <div class="card">
                <h2>Welcome Back!</h2>
                <p style="color: var(--text-muted);">Use the sidebar to navigate through your studio's management tools. You can view latest bookings, upload new photos to your portfolio, and customize your studio dashboard in settings.</p>
            </div>
        </div>

        <div id="bookings" class="page-section">
            <div class="card">
                <h2>✨ Client Booking Requests</h2>
                <div style="overflow-x:auto;">
                    <table>
                        <thead>
                            <tr>
                                <th>Client Name</th>
                                <th>Shoot Type</th>
                                <th>Budget</th>
                                <th>Status</th>
                                <th>Revise (₹)</th>
                                <th>Notes</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/samstudio", "root", "root");
                                Statement stmt = con.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT * FROM bookings ORDER BY id DESC");
                                
                                boolean hasData = false;
                                while(rs.next()) {
                                    hasData = true;
                                    String bId = rs.getString("id");
                                    String status = rs.getString("status");
                                %>
                                <tr>
                                    <td><strong><%= rs.getString("client_name") %></strong><br><small style="color: var(--text-muted);"><%= rs.getString("client_email") %></small></td>
                                    <td><%= rs.getString("shoot_type") %></td>
                                    <td style="color: #2ecc71; font-weight: 600;">₹<%= rs.getString("budget") %></td>
                                    <td><span class="badge pending"><%= status %></span></td>
                                    <form action="AdminUpdateServlet" method="POST">
                                        <input type="hidden" name="bookingId" value="<%= bId %>">
                                        <td><input type="number" name="newBudget" class="admin-input" value="<%= rs.getString("budget") %>" style="width: 100px;"></td>
                                        <td><input type="text" name="adminNotes" class="admin-input" placeholder="Notes..."></td>
                                        <td style="display: flex; gap: 5px;">
                                            <button type="submit" name="action" value="update" class="btn btn-update">Update</button>
                                            <button type="submit" name="action" value="accept" class="btn btn-accept">Accept</button>
                                        </td>
                                    </form>
                                </tr>
                                <%
                                }
                                if(!hasData) { out.println("<tr><td colspan='7'>No pending bookings.</td></tr>"); }
                                con.close();
                            } catch(Exception e) { out.println("<tr><td colspan='7'>Database Error: " + e.getMessage() + "</td></tr>"); }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div id="manage-packages" class="page-section">
            <div class="card" style="overflow-x: auto;">
                <h2>🛠️ Customise Packages & Pricing</h2>
                <p style="color: var(--text-muted); margin-bottom: 20px;">Aap yahan se kisi bhi package ka naam, photo, time duration aur price change kar sakte hain. 'Update' par click karte hi website par changes live ho jayenge.</p>
                
                <table>
                    <thead>
                        <tr>
                            <th>Service Name</th>
                            <th>Image URL (Visual Demo)</th>
                            <th>Duration</th>
                            <th>Price Range (₹)</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/samstudio", "root", "root");
                            Statement stmt = con.createStatement();
                            // Database se packages table ka data uthana
                            ResultSet rs = stmt.executeQuery("SELECT * FROM packages");
                            
                            boolean hasPackages = false;
                            while(rs.next()) {
                                hasPackages = true;
                        %>
                        <tr>
                            <form action="UpdatePackageServlet" method="POST">
                                <input type="hidden" name="packageId" value="<%= rs.getInt("id") %>">
                                
                                <td><input type="text" name="serviceName" value="<%= rs.getString("service_name") %>" class="admin-input" required></td>
                                
                                <td><input type="text" name="imageUrl" value="<%= rs.getString("image_url") %>" class="admin-input" placeholder="Paste new image link..." required></td>
                                
                                <td><input type="text" name="duration" value="<%= rs.getString("duration") %>" class="admin-input" style="width: 100px;" required></td>
                                
                                <td><input type="text" name="priceRange" value="<%= rs.getString("price_range") %>" class="admin-input" style="width: 150px;" required></td>
                                
                                <td><button type="submit" class="btn btn-update">Update</button></td>
                            </form>
                        </tr>
                        <%
                            }
                            if(!hasPackages) { out.println("<tr><td colspan='5' style='text-align:center;'>Koi package nahi mila. Pehle database mein data add karein.</td></tr>"); }
                            con.close();
                        } catch(Exception e) {
                            out.println("<tr><td colspan='5' style='color:red;'>Database Error: " + e.getMessage() + " <br>(Kya aapne MySQL mein 'packages' table banaya hai?)</td></tr>");
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
        <div id="upload" class="page-section">
            <div class="card">
                <h2>📷 Upload New Masterpiece</h2>
                <div class="upload-area">
                    <div class="preview-box">
                        <div class="preview-placeholder" id="previewText">
                            <span style="font-size: 2rem;">🖼️</span><br>Live Preview
                        </div>
                        <img id="imagePreview" src="#" alt="Preview">
                    </div>

                    <form action="UploadServlet" method="POST" enctype="multipart/form-data" style="flex: 1; min-width: 300px; display: flex; flex-direction: column; gap: 15px;">
                        <div>
                            <label style="color: var(--text-muted); margin-bottom: 5px; display: block;">Select Image File</label>
                            <input type="file" name="photo" class="admin-input" id="fileInput" accept="image/*" required>
                        </div>
                        <div>
                            <label style="color: var(--text-muted); margin-bottom: 5px; display: block;">Category</label>
                            <select name="category" class="admin-input" style="cursor: pointer;">
                                <option value="wedding">💍 Wedding</option>
                                <option value="prewedding">❤️ Pre-Wedding</option>
                                <option value="birthday">🎂 Birthday</option>
                                <option value="cinematic">🎥 Cinematic</option>
                            </select>
                        </div>
                        <div>
                            <label style="color: var(--text-muted); margin-bottom: 5px; display: block;">Image Title/Caption (Optional)</label>
                            <input type="text" name="caption" class="admin-input" placeholder="e.g. Royal Wedding at Jaipur">
                        </div>
                        <button type="submit" class="btn btn-accept" style="padding: 12px; margin-top: 10px;">Upload Image to Gallery</button>
                    </form>
                </div>
            </div>
        </div>
        
        <div id="settings" class="page-section">
            <div class="card">
                <h2>⚙️ Dashboard Settings & Customization</h2>
                
                <div class="settings-row">
                    <div>
                        <strong style="font-size: 1.1rem;">Dark Mode</strong>
                        <p style="color: var(--text-muted); font-size: 0.9rem;">Toggle between dark and light themes</p>
                    </div>
                    <label class="switch">
                        <input type="checkbox" id="darkModeToggle">
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="settings-row">
                    <div>
                        <strong style="font-size: 1.1rem;">Theme Color</strong>
                        <p style="color: var(--text-muted); font-size: 0.9rem;">Change the primary golden color to match your brand</p>
                    </div>
                    <input type="color" id="colorPicker" value="#d4af37" class="admin-input" style="width: 80px; height: 40px; padding: 2px; cursor: pointer;">
                </div>

                <div class="settings-row" style="border-bottom: none;">
                    <div style="flex: 1;">
                        <strong style="font-size: 1.1rem;">Studio Name</strong>
                        <p style="color: var(--text-muted); font-size: 0.9rem;">Update how your studio name appears on invoices</p>
                        <br>
                        <div style="display: flex; gap: 10px; max-width: 400px;">
                            <input type="text" class="admin-input" value="Sam Photo Studio">
                            <button class="btn btn-update">Save</button>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
    
    <script>
        // 1. Tab Switching Logic
        function switchTab(tabId, element) {
            // Hide all pages
            document.querySelectorAll('.page-section').forEach(page => { page.classList.remove('active'); });
            // Remove active class from all links
            document.querySelectorAll('.nav-link').forEach(link => { link.classList.remove('active'); });
            
            // Show selected page & highlight link
            document.getElementById(tabId).classList.add('active');
            element.classList.add('active');
        }

        // 2. Live Image Preview Logic
        document.getElementById('fileInput').addEventListener('change', function(event) {
            const file = event.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    document.getElementById('imagePreview').src = e.target.result;
                    document.getElementById('imagePreview').style.display = 'block';
                    document.getElementById('previewText').style.display = 'none';
                }
                reader.readAsDataURL(file);
            }
        });

        // 3. Dark Mode Toggle Logic
        const toggle = document.getElementById('darkModeToggle');
        toggle.addEventListener('change', function() {
            if (this.checked) { document.body.classList.add('dark-mode'); } 
            else { document.body.classList.remove('dark-mode'); }
        });

        // 4. Custom Theme Color Picker Logic
        const colorPicker = document.getElementById('colorPicker');
        colorPicker.addEventListener('input', function(e) {
            document.documentElement.style.setProperty('--primary', e.target.value);
        });
    </script>
</body>
</html>
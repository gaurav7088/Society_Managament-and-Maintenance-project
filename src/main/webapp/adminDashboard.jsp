<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.society.model.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Society Maintenance Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin:0; padding:0;
            background: #f4f6f8;
        }
        .header {
            background:#1E3A8A;
            color:white;
            padding:20px 30px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            box-shadow:0 4px 10px rgba(0,0,0,0.2);
        }
        .header h2 { margin:0; font-size:26px; letter-spacing:1px; }

        .profile-circle {
            width:45px; height:45px;
            border-radius:50%; background:#fff; color:#1E3A8A;
            display:flex; align-items:center; justify-content:center;
            font-weight:bold; font-size:20px; cursor:pointer;
            box-shadow:0 2px 6px rgba(0,0,0,0.3);
            transition: transform 0.2s;
        }
        .profile-circle:hover { transform: scale(1.1); }

        .profile-details {
            display:none; position:absolute; top:60px; right:30px;
            background:#fff; border-radius:10px;
            padding:20px; width:260px;
            box-shadow:0 6px 18px rgba(0,0,0,0.3);
        }
        .profile-details p { margin:8px 0; font-size:14px; color:#333; }
        .logout-btn { display:inline-block; margin-top:10px; padding:8px 14px; background:#EF4444; color:white; border-radius:6px; text-decoration:none; font-weight:bold; }
        .logout-btn:hover { background:#B91C1C; }

        .role-btn {
            display:block;
            width:300px;
            margin:25px auto;
            padding:18px;
            background:#2563EB;
            color:white;
            border:none;
            border-radius:12px;
            font-size:18px;
            font-weight:bold;
            cursor:pointer;
            transition: background 0.3s, transform 0.2s;
        }
        .role-btn:hover { background:#1E40AF; transform: scale(1.03); }

        .form-section {
            display:none;
            margin:20px auto 50px;
            width:92%;
            max-width:1100px;
        }
        .grid {
            display:grid;
            grid-template-columns:repeat(auto-fill,minmax(300px,1fr));
            gap:20px;
            margin-top:15px;
        }
        .card {
            background:white; padding:22px; border-radius:14px;
            box-shadow:0 8px 25px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .card:hover { transform: translateY(-5px); box-shadow:0 12px 28px rgba(0,0,0,0.2); }
        .card h4 { margin:10px 0; color:#1E3A8A; font-size:18px; }
        .card p { font-size:14px; color:#555; line-height:1.4; }
        .card a {
            display:inline-block; margin-top:12px;
            padding:10px 18px; background:#1E3A8A; color:white;
            text-decoration:none; border-radius:8px; font-weight:bold;
            transition: background 0.3s;
        }
        .card a:hover { background:#2563EB; }

        /* Login box */
        .login-box {
            background:#fff; padding:40px; border-radius:20px;
            box-shadow:0 12px 30px rgba(0,0,0,0.2);
            width:360px; margin:120px auto; text-align:center;
        }
        .login-box h2 { margin-bottom:30px; color:#1E3A8A; letter-spacing:1px; }
        .login-box button {
            width:100%; padding:16px; margin:14px 0; border:none; border-radius:12px;
            cursor:pointer; font-size:16px; background:#1E3A8A; color:white; font-weight:bold; transition: background 0.3s, transform 0.2s;
        }
        .login-box button:hover { background:#2563EB; transform: scale(1.03); }
    </style>
    <script>
        function toggleProfile() {
            const details = document.getElementById("profileDetails");
            details.style.display = (details.style.display === "block") ? "none" : "block";
        }

        function toggleForms(id) {
            const section = document.getElementById(id);
            section.style.display = (section.style.display === "block") ? "none" : "block";
        }
    </script>
</head>
<body>

<% if(admin != null) { %>

<div class="header">
    <h2>Society Maintenance Dashboard</h2>
    <div style="position: relative;">
        <div class="profile-circle" onclick="toggleProfile()">
            <%= admin.getName().substring(0,1).toUpperCase() %>
        </div>
       
        <div class="profile-details" id="profileDetails">
            <p><b>Name:</b> <%= admin.getName() %></p>
            <p><b>Email:</b> <%= admin.getEmail() %></p>
            <a class="logout-btn" href="logout.jsp">Logout</a>
        </div>
    </div>
</div>

<!-- Role Buttons -->
<button class="role-btn" onclick="toggleForms('adminForms')">🔹 Administration</button>
<div class="form-section" id="adminForms">
    <div class="grid">
        <div class="card"><h4>Manage Residents</h4><p>Add/edit resident details including name, email, mobile, and role.</p><a href="userMaster.jsp">Go</a></div>
        <div class="card"><h4>Assign Roles</h4><p>Assign roles to residents such as Manager, Accountant, Security.</p><a href="roleAssignment.jsp">Go</a></div>
        <div class="card"><h4>Society Details</h4><p>Update society information like name, address, contact, registration.</p><a href="societyMaster.jsp">Go</a></div>
        <div class="card"><h4>Buildings & Wings</h4><p>Add buildings, wings, and floor details for the society.</p><a href="buildingMaster.jsp">Go</a></div>
        <div class="card"><h4>Flats/Units</h4><p>Register flats, link them to wings, floors, and owners.</p><a href="flatMaster.jsp">Go</a></div>
        <div class="card"><h4>Parking Slots</h4><p>Define parking slot numbers, types, and availability.</p><a href="parkingMaster.jsp">Go</a></div>
        <div class="card"><h4>Vehicle Registration</h4><p>Register vehicles for residents with type and owner details.</p><a href="vehicleRegistration.jsp">Go</a></div>
    </div>
</div>

<button class="role-btn" onclick="toggleForms('managerForms')">🔹 Society Manager</button>
<div class="form-section" id="managerForms">
    <div class="grid">
        <div class="card"><h4>Resident Overview</h4><p>View all residents with search and filter options.</p></div>
        <div class="card"><h4>Assign Flats</h4><p>Link flats to residents and manage occupancy.</p></div>
        <div class="card"><h4>Approve Vehicle Allotments</h4><p>Review vehicle registration requests and approve/reject.</p></div>
        <div class="card"><h4>Parking Mapping</h4><p>Assign parking slots to flats and residents.</p></div>
        <div class="card"><h4>Amenity Booking Approval</h4><p>Approve or reject requests for clubhouse, gym, or hall usage.</p></div>
        <div class="card"><h4>Resolve Complaints</h4><p>Check resident complaints and provide responses or resolutions.</p></div>
    </div>
</div>

<button class="role-btn" onclick="toggleForms('accountantForms')">🔹 Accountant / Treasurer</button>
<div class="form-section" id="accountantForms">
    <div class="grid">
        <div class="card"><h4>View Residents Financial Info</h4><p>Check payment history, dues, and account details.</p></div>
        <div class="card"><h4>Collect Parking Fees</h4><p>Record parking payments for residents with payment mode.</p></div>
        <div class="card"><h4>Collect Amenity Fees</h4><p>Track fees for amenities usage like hall, pool, gym.</p></div>
        <div class="card"><h4>Bill Entry</h4><p>Add society bills like electricity, maintenance, water charges.</p></div>
        <div class="card"><h4>Payment Receipts</h4><p>Generate receipts for all resident payments.</p></div>
    </div>
</div>

<button class="role-btn" onclick="toggleForms('securityForms')">🔹 Security</button>
<div class="form-section" id="securityForms">
    <div class="grid">
        <div class="card"><h4>Visitor Entry</h4><p>Log visitors with name, contact, visiting flat, in/out time.</p></div>
        <div class="card"><h4>Delivery Entry</h4><p>Record deliveries including delivery person and visiting flat.</p></div>
        <div class="card"><h4>Vehicle Log</h4><p>Track vehicle entry and exit in society premises.</p></div>
        <div class="card"><h4>Amenity Access</h4><p>Check-in/check-out residents using amenities like gym or clubhouse.</p></div>
    </div>
</div>

<% } else { %>

<div class="login-box">
    <h2>Welcome to Society Maintenance</h2>
    <form action="adminLogin.jsp" method="get">
        <button type="submit">Admin Login</button>
    </form>
    <form action="userLogin.jsp" method="post">
        <button type="submit">Resident Login</button>
    </form>
</div>

<% } %>

</body>
</html>



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.*" %>*
*<%@ page import="java.time.*" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
String serverName = InetAddress.getLocalHost().getHostName();
String serverIP = InetAddress.getLocalHost().getHostAddress();
String clientIP = request.getRemoteAddr();

```
String deploymentTime = ZonedDateTime.now()
    .format(DateTimeFormatter.ofPattern("dd-MMM-yyyy HH:mm:ss z"));

String environment = System.getProperty("app.environment", "Development");
String buildNumber = System.getProperty("app.build", "Manual Deployment");
```

%>

\<!DOCTYPE html>

\<html>
\<head>
\<meta charset="UTF-8">
\<title>KK FUNDA | DevOps Deployment\</title>

\<link href="images/kkfunda.jpg" rel="icon"> \<link href="[https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css](https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css)" rel="stylesheet">

\<style>     body {         background: #f3f6fb;         font-family: Arial, sans-serif;         color: #263238;     }      header {         background: linear-gradient(120deg, #0d47a1, #0288d1);         color: white;         padding: 35px 15px;         text-align: center;     }      header h1 {         font-weight: bold;     }      .deployment-banner {         background: #e8f5e9;         border: 1px solid #81c784;         color: #1b5e20;         border-radius: 12px;         padding: 18px;         margin: 25px auto;         max-width: 900px;         text-align: center;     }      .info-card {         background: white;         border-radius: 12px;         box-shadow: 0 4px 15px rgba(0,0,0,0.07);         padding: 25px;         margin: 20px auto;         max-width: 900px;     }      .info-card h3 {         color: #0d47a1;         font-weight: bold;     }      .info-row {         padding: 10px 0;         border-bottom: 1px solid #eee;     }      .info-row\:last-child {         border-bottom: none;     }      .status {         color: #198754;         font-weight: bold;     }      footer {         margin-top: 35px;         background: #17202a;         color: white;         padding: 20px;         text-align: center;     }      footer a {         color: #00c6ff;         text-decoration: none;     }      .logo {         width: 120px;         height: 120px;         object-fit: cover;         border-radius: 50%;     } \</style>

\</head>

\<body>

\<header>
&#x20;   \<h1>WELCOME TO KK FUNDA\</h1>
&#x20;   \<h4>DevOps | Cloud | AWS | Kubernetes | CI/CD\</h4>
&#x20;   \<p class="mb-0">Training | Development | Consulting\</p>
\</header>

\<div class="container">

```
<!-- Deployment Notification -->
<div class="deployment-banner">
    <h3>✅ Application Deployed Successfully!</h3>
    <p class="mb-1">
        Welcome to the KK FUNDA DevOps Demo Application.
    </p>
    <strong>Application Status: RUNNING</strong>
</div>

<!-- Application Information -->
<div class="info-card">
    <h3>🚀 Application Information</h3>
    <hr>

    <div class="info-row">
        <b>Application Name:</b> KK FUNDA Web Application
    </div>

    <div class="info-row">
        <b>Environment:</b> <%= environment %>
    </div>

    <div class="info-row">
        <b>Deployment Status:</b>
        <span class="status">SUCCESS</span>
    </div>

    <div class="info-row">
        <b>Build Number:</b> <%= buildNumber %>
    </div>

    <div class="info-row">
        <b>Deployment Time:</b> <%= deploymentTime %>
    </div>
</div>

<!-- Server Information -->
<div class="info-card">
    <h3>🌐 Server Side Information</h3>
    <hr>

    <div class="info-row">
        <b>Server Host Name:</b> <%= serverName %>
    </div>

    <div class="info-row">
        <b>Server Private IP:</b> <%= serverIP %>
    </div>

    <div class="info-row">
        <b>Java Version:</b> <%= System.getProperty("java.version") %>
    </div>

    <div class="info-row">
        <b>Operating System:</b> <%= System.getProperty("os.name") %>
    </div>
</div>

<!-- Client Information -->
<div class="info-card">
    <h3>💻 Client Side Information</h3>
    <hr>

    <div class="info-row">
        <b>Client IP Address:</b> <%= clientIP %>
    </div>

    <div class="info-row">
        <b>Client Host Name:</b> <%= request.getRemoteHost() %>
    </div>
</div>

<!-- DevOps Pipeline Information -->
<div class="info-card">
    <h3>⚙️ DevOps CI/CD Pipeline</h3>
    <hr>

    <div class="info-row">1. GitHub - Source Code Management</div>
    <div class="info-row">2. Jenkins - Continuous Integration and Deployment</div>
    <div class="info-row">3. Maven - Build WAR Artifact</div>
    <div class="info-row">4. SonarQube - Code Quality Analysis</div>
    <div class="info-row">5. Nexus - Artifact Repository</div>
    <div class="info-row">6. Apache Tomcat - Application Deployment</div>
</div>

<!-- Contact Information -->
<div class="info-card text-center">
    <img src="images/kkfunda.jpg" alt="KK FUNDA Logo" class="logo mb-3 shadow">

    <h3>KK FUNDA</h3>
    <p><b>Address:</b> Marathahalli, Bangalore</p>
    <p><b>Phone:</b> +91-9676831734</p>
    <p><b>Email:</b>
        <a href="mailto:kkeducationblr@gmail.com">
            kkeducationblr@gmail.com
        </a>
    </p>

    <a href="mailto:kkeducation@gmail.com"
       class="btn btn-primary mt-2">
       📧 Contact KK FUNDA
    </a>
</div>

<!-- Services -->
<div class="info-card text-center">
    <h3>🛠️ Our Services</h3>
    <p>Explore our employee services below.</p>

    <a href="services/employee/getEmployeeDetails"
       class="btn btn-success">
       Get Employee Details
    </a>
</div>
```

\</div>

\<footer>
&#x20;   \<p>© 2026 KK FUNDA Training & Development Center\</p>
&#x20;   \<p>\<small>Powered by KK FUNDA | DevOps CI/CD Demo\</small>\</p>
\</footer>

\<script src="[https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js](https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js)">\</script>

\</body>
\</html>

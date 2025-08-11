<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Indian Doctors Network</title>
  <link rel="stylesheet" href="styles/style.css" />
</head>
<body>

  <!-- Navbar -->
  <header>
    <div class="logo">Indian Doctors Network</div>
    <nav>
      <a href="#home">Home</a>
      <a href="#about">About</a>
              <a href="#">Premium</a>
      
          <div class="dropdown">
          <button class="dropbtn">Community</button>
          <div class="dropdown-content">
            <a href="create_post.jsp">Post Content</a>
            <a href="#">Submit Request</a>
            <a href="#">View Request</a>
            <a href="#">Polls</a>
            <a href="#">Submit Enquiry</a>
            <a href="#">View Enquiries</a>
            <a href="#">View Jobs</a>
          </div>
        </div>

      <div class="dropdown">
        <button class="dropbtn">Logout</button>
        <div class="dropdown-content">
                <a href="signout.jsp" class="dropbtn">Signout</a>

        </div>
      </div>
    </nav>
  </header>

  <!-- Video Background Section -->
  <div class="main" id="home">
    <video autoplay muted loop class="background-video">
      <source src="videos/vedio.mp4" type="video/mp4">
      Your browser does not support the video tag.
    </video>
    <div class="content-overlay">
      <h1>Welcome to Indian Doctors Network</h1>
      <p>A platform for collaboration among healthcare professionals</p>
    </div>
  </div>

 
  <!-- About Us Section -->
  <div class="main" id="about">
    <h1>ABOUT US</h1>
    <p>We are reimagining the way healthcare resources are managed, to improve clinical outcomes.</p>
    <p>The Indian Doctors Network is a dedicated online platform designed to connect medical professionals across India. Our mission is to foster a vibrant community where doctors can collaborate, share knowledge, seek guidance, and find professional opportunities.</p>
    <p>We believe in empowering doctors with the tools and connections they need to excel in their practice and contribute to the advancement of healthcare in India. From sharing complex case studies to discussing the latest medical research, our network is a hub for continuous learning and professional growth.</p>
    <p>Join us to expand your professional circle, get expert opinions on challenging cases, participate in insightful polls, and discover new career paths. Together, we can build a stronger, more connected medical fraternity.</p>
  </div>

  <!-- Cards Section 
  <div class="card">
    <img src="images/doc.jpg" alt="Indian Doctors Network Map" />
    <div class="card-footer">
      Connecting medical professionals for a healthier India.
    </div>
  </div>-->
  
  
  
<!-- Main Container with 2 rows of 3 sub-containers each -->
<div class="main-box">
  <!-- First row with 3 sub-containers -->
  <div class="row">
    <div class="box">
      <h3>Key Features</h3>
      <ul>
        <li><strong>Collaboration Platform:</strong> Share knowledge and case studies.</li>
        <li><strong>Continuing Education:</strong> Participate in webinars and workshops.</li>
        <li><strong>Networking:</strong> Connect with top medical professionals in India.</li>
      </ul>
    </div>
    <div class="box">
      <h3>Join the Discussion</h3>
      <p>Be part of the ongoing discussions and share your expertise in various medical topics.</p>
      <a href="#" class="cta-button">Join Now</a>
    </div>
    <div class="box">
      <h3>Success Stories</h3>
      <div class="testimonial">
        <p>"This platform helped me connect with specialists from around the country and improve my practice." – Dr.Amit Patil</p>
      </div>
      <div class="testimonial">
        <p>"I found a job through Indian Doctors Network that perfectly matches my skills." – Dr.Pratiksha Jadhav</p>
      </div>
    </div>
  </div>

  <!-- Second row with 3 sub-containers -->
  <div class="row">
    <div class="box">
      <h3>Why Join Indian Doctors Network?</h3>
      <ul>
        <li>Access to a vibrant community of healthcare professionals.</li>
        <li>Participate in polls and discussions on the latest medical trends.</li>
        <li>Find job opportunities and career resources.</li>
      </ul>
    </div>
    <div class="box">
      <h3>Upcoming Webinars & Events</h3>
      <ul>
        <li>Webinar on Advanced Surgery Techniques – September 2025</li>
        <li>Medical Research Forum – October 2025</li>
      </ul>
    </div>
    <div class="box">
      <h3>Medical Resources</h3>
      <p>Access a collection of resources including research papers, medical guidelines, and more.</p>
      <a href="#" class="cta-button">Explore Resources</a>
    </div>
  </div>
</div>


<!-- Open Healthcare Network Section -->
  <div class="main" id="about1">
    <h1>Open Healthcare Network Section</h1>
    <p>We are reimagining the way healthcare resources are managed, to improve clinical outcomes.</p>
  </div>
  


<div class="video-description-container">
  <!-- Video Section -->
  <div class="video-section">
    <video autoplay muted loop class="video-content">
      <source src="videos/vedio.mp4" type="video/mp4">
      Your browser does not support the video tag.
    </video>
  </div>

  <!-- Text & Description Section -->
  <div class="text-section">
    <h2>How the Indian Doctors Network Works</h2>
    <p>
      The Indian Doctors Network is an innovative platform connecting healthcare professionals for collaboration, knowledge sharing, and continuous learning. Watch the video to understand how this platform empowers doctors to engage with peers, share case studies, and access real-time medical discussions.
    </p>
  </div>
</div>
<!-- Footer Inclusion -->
<%@ include file="footer.jsp" %> <!-- This includes footer.jsp -->


</body>
</html>

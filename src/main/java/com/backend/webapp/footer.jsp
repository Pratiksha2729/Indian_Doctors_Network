<!-- footer.jsp or footer.html -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

<style>
  .footer {
    background-color: #1f2937; /* gray-900 */
    color: #d1d5db; /* gray-300 */
    padding: 3rem 1rem;
  }

  .footer-container {
    max-width: 1200px;
    margin: auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 2rem;
  }

  .footer h3 {
    color: #fff;
    margin-bottom: 1rem;
  }

  .footer a {
    color: #d1d5db;
    text-decoration: none;
  }

  .footer a:hover {
    text-decoration: underline;
  }

  .footer input[type="email"] {
    padding: 0.5rem;
    width: 100%;
    background-color: #374151; /* gray-800 */
    color: #fff;
    border: 1px solid #4b5563; /* gray-700 */
  }

  .footer button {
    padding: 0.5rem 1rem;
    background-color: #3b82f6; /* blue-500 */
    color: white;
    border: none;
    cursor: pointer;
    margin-top: 0.5rem;
  }

  .footer button:hover {
    background-color: #2563eb; /* blue-600 */
  }

  .footer-bottom {
    text-align: center;
    margin-top: 2rem;
    border-top: 1px solid #4b5563;
    padding-top: 1rem;
    font-size: 0.875rem;
    color: #9ca3af; /* gray-400 */
  }

  .social-icons a {
    color: #d1d5db;
    margin-right: 10px;
    font-size: 1.2rem;
  }

  .social-icons a:hover {
    color: #fff;
  }
</style>

<footer class="footer">
  <div class="footer-container">

    <!-- Section 1: Logo and Subscribe -->
    <div>
      <h3>Indian Doctors Network</h3>
      <p>Subscribe for latest updates:</p>
      <input type="email" placeholder="Enter your email address" />
      <button onclick="alert('Subscribed!')">Subscribe</button>
    </div>

    <!-- Section 2: Quick Links -->
    <div>
      <h3>Quick Links</h3>
      <ul style="list-style: none; padding: 0;">
        <li><a href="index.jsp">Home</a></li>
        <li><a href="#about">About Us</a></li>
        <li><a href="SignIn.jsp">Login</a></li>
        
       

    <!-- Section 3: Contact -->
    <div>
      <h3>Contact Us</h3>
      <p>Email: <a href="mailto:info@idnetwork.com">info@idnetwork.com</a></p>
      <p>Phone: <a href="tel:+911234567890">+91 12345 67890</a></p>
      <p>Support: <a href="mailto:support@idnetwork.com">support@idnetwork.com</a></p>

      <h3 style="margin-top: 1.5rem;">Connect with Us</h3>
      <div class="social-icons">
        <a href="https://www.facebook.com/" target="_blank"><i class="fab fa-facebook"></i></a>
        <a href="https://x.com/" target="_blank"><i class="fab fa-twitter"></i></a>
        <a href="https://www.instagram.com/" target="_blank"><i class="fab fa-instagram"></i></a>
        <a href="https://www.youtube.com/" target="_blank"><i class="fab fa-youtube"></i></a>
        <a href="https://in.linkedin.com/" target="_blank"><i class="fab fa-linkedin"></i></a>
      </div>
    </div>

    <!-- Section 4: About -->
    <div>
      <h3>About IDN</h3>
      <p>
        The Indian Doctors Network is a platform to connect medical professionals across India.
        <br />
        <a href="about.jsp">Read More</a>
      </p>
    </div>

  </div>

  <div class="footer-bottom">
    <p>&copy; 2025 Indian Doctors Network. All rights reserved.</p>
    <p>
      <a href="#">Terms of Service</a> | <a href="#">Privacy Policy</a>
    </p>
  </div>
</footer>




<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us - Alumni Management System</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                    url('https://images.unsplash.com/photo-1503676260728-1c00da094a0b') no-repeat center center/cover;
        color: white;
        margin: 0;
        padding: 0;
    }

    .contact-container {
        width: 60%;
        margin: 80px auto;
        background: rgba(0,0,0,0.6);
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 0 15px rgba(255,255,255,0.2);
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        color: #0d6efd;
    }

    .contact-form {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    input, textarea {
        padding: 12px;
        border: none;
        border-radius: 8px;
        outline: none;
        font-size: 16px;
    }

    textarea {
        resize: none;
        height: 120px;
    }

    button {
        background-color: #0d6efd;
        color: black;
        padding: 12px;
        border: none;
        border-radius: 8px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background-color: #ffc94d;
    }

    .contact-info {
        text-align: center;
        margin-top: 25px;
        font-size: 15px;
        line-height: 1.6;
    }

    .contact-info a {
        color: #0d6efd;
        text-decoration: none;
    }

    .contact-info a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="contact-container">
    <h1>Contact Us</h1>
    <form action="contact" method="post" class="contact-form">
        <input type="text" name="name" placeholder="Your Full Name" required>
        <input type="email" name="email" placeholder="Your Email Address" required>
        <textarea name="message" placeholder="Your Message..." required></textarea>
        <button type="submit">Send Message</button>
    </form>

    <div class="contact-info">
        <p>📍 <strong>Our Office:</strong> JIT College Campus, Borawan </p>
        <p>📞 <strong>Phone:</strong> +91 9998887770</p>
        <p>✉️ <strong>Email:</strong> <a href="mailto:alumni@jit.edu.in">alumni@jit.edu.in</a></p>
    </div>
</div>

</body>
</html>

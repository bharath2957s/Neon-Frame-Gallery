# 🎨 NeonFrame: Interactive Art & Photo Gallery

A feature-rich, full-stack web application designed for artists and photographers to share their work. The platform features a dark-themed UI with RGB glow effects, a masonry grid layout, and an immersive 3D fullscreen slider.

## 🌟 Key Features

### 🔐 Authentication & Profiles
* **Secure Login/Register:** Users can register with email/phone and password (hashed using bcrypt).
* **Profile Management:** Users can view their join date, login time, and update their profile pictures.
* **Session Handling:** LocalStorage is used to manage user sessions across pages.

### 🖼️ Gallery Views
1.  **Masonry Grid (`main page.html`):** A responsive grid layout where images glow with an RGB border on hover. Clicking an image opens a detailed modal.
2.  **3D Slider (`3D Slider view.html`):** An immersive fullscreen image slider powered by **Three.js** and **GSAP TweenMax**, featuring auto-play and mouse-movement parallax effects.

### 🚀 Social Interactions
* **Uploads:** Users can upload images with titles and descriptions.
* **Engagement:** Real-time **Like** system and **Comments** section for every image.
* **Moderation:** Users can edit or delete their own posts and comments.

---

## 🛠️ Tech Stack

* **Frontend:** HTML5, CSS3, JavaScript (Vanilla).
* **Libraries:** Socket.IO Client, Three.js, GSAP (TweenMax), ImagesLoaded.
* **Backend:** Node.js, Express.js.
* **Database:** MySQL.
* **File Handling:** Multer (for image uploads).

---

## 📂 Project Structure

| File | Description |
| :--- | :--- |
| **`Login.html`** | **Landing Page.** Contains the Login and Registration forms with a sliding panel animation. |
| **`Main page.html`** | **Main Gallery.** The primary dashboard showing the image grid, upload button, and profile settings. |
| **`3D Slider view.html`** | **Slider View.** A specialized fullscreen viewing mode using WebGL/Three.js effects. |
| **`server.js`** | **Backend API.** Handles routing, authentication, file uploads, and database queries. |
| **`mydb.sql`** | **Database Schema.** Contains the SQL structure for `users`, `images`, and `comments` tables. |

---

## ⚙️ Installation & Setup

### 1. Database Setup
1.  Ensure you have MySQL installed.
2.  Create a database named `userdb` (or update the config to match your preference).
3.  Import the provided SQL file:
    ```bash
    mysql -u your_username -p userdb < mydb.sql
    ```
    *This creates the `users`, `images`, and `comments` tables.*

### 2. Backend Setup
1.  Install dependencies:
    ```bash
    npm install express mysql2 body-parser cors bcrypt multer socket.io
    ```
2.  **Important:** Create a file named `db.js` in the root directory to handle the database connection (referenced in `server.js` but not included in source).
    ```javascript
    // db.js example
    const mysql = require('mysql2/promise');
    const pool = mysql.createPool({
      host: 'localhost',
      user: 'root',
      password: 'your_password',
      database: 'userdb'
    });
    module.exports = pool;
    ```
3.  Start the server:
    ```bash
    node server.js
    ```
    The server runs on **Port 5000**.

### 3. Frontend Access
1.  Open `login.html` in your browser to log in or register.
    * *Note: Ensure the file paths in the HTML redirect logic match your local folder structure.*
2.  Upon login, you will be redirected to `main page.html` (Main Gallery).
3.  Use the navigation icon in the header to switch to the 3D Slider view (`3D Slider view.html`).

---

## 📸 Usage Guide

1.  **Register:** Create an account on the landing page.
2.  **Upload:** Click the **+** floating button in the Main Gallery to upload an image.
3.  **Interact:** Click on any image to leave a comment or toggle the "Heart" icon to like it.
4.  **Edit:** If you are the owner of an image, you can click the "Edit" button in the modal to update the title/description or delete the post.

---

## 🤝 Credits

* **Design & Development :** Bharath S B
* **Icons:** Icons8
* **Fonts:** Google Fonts (Roboto, Montserrat)

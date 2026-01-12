// server.js
const express = require('express');
const bodyParser = require('body-parser');
const pool = require('./db'); // Ensure you have a configured MySQL pool in db.js
const bcrypt = require('bcrypt');
const cors = require('cors');
const multer = require('multer');
const fs = require('fs');
const path = require('path');

const app = express();
const port = 5000;

app.use(bodyParser.json());
app.use(cors());

// Serve static files from the uploads folder
app.use('/uploads', express.static('uploads'));

// Create the uploads folder if it doesn't exist
if (!fs.existsSync("uploads")) {
  fs.mkdirSync("uploads");
}

// Configure Multer for file uploads
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, 'uploads/');
  },
  filename: (req, file, cb) => {
    cb(null, Date.now() + path.extname(file.originalname));
  }
});
const upload = multer({ storage });


// Login endpoint (supports login by email, name, or phone)
app.post('/api/login', async (req, res) => {
  try {
    const { username, password } = req.body;
    if (!username || !password) {
      return res.status(400).json({ success: false, message: 'Please fill in all fields.' });
    }
    const [rows] = await pool.query(
      'SELECT * FROM users WHERE email = ? OR name = ? OR phone = ?',
      [username, username, username]
    );
    if (rows.length > 0) {
      const user = rows[0];
      const match = await bcrypt.compare(password, user.password);
      if (match) {
        return res.json({
          success: true,
          message: 'Login successful.',
          user: {
            id: user.id,
            name: user.name,
            email: user.email,
            memberSince: user.created_at
          }
        });
      }
    }
    return res.json({ success: false, message: 'Invalid email/name or password.' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Server error.' });
  }
});

// Registration endpoint
app.post('/api/register', async (req, res) => {
  try {
    const { name, email, phone, gender, password } = req.body;
    if (!name || !email || !phone || !gender || !password) {
      return res.status(400).json({ success: false, message: 'Please fill in all fields.' });
    }
    if (!/^\d{10,}$/.test(phone)) {
      return res.status(400).json({ success: false, message: 'Phone number must contain at least 10 digits.' });
    }
    if (!/^(?=.*[A-Za-z])(?=.*\d).+$/.test(password)) {
      return res.status(400).json({ success: false, message: 'Password must contain both letters and numbers.' });
    }
    const [rows] = await pool.query('SELECT id FROM users WHERE email = ?', [email]);
    if (rows.length > 0) {
      return res.status(400).json({ success: false, message: 'Email already registered.' });
    }
    const hashedPassword = await bcrypt.hash(password, 10);
    await pool.query(
      'INSERT INTO users (name, email, phone, gender, password) VALUES (?, ?, ?, ?, ?)',
      [name, email, phone, gender, hashedPassword]
    );
    res.json({ success: true, message: 'Registration successful.' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Server error.' });
  }
});

// GET all registered users
app.get('/api/users', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT id, name, email, phone, gender, created_at FROM users');
    res.json({ success: true, users: rows });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Server error.' });
  }
});


// Endpoint to upload an image
app.post('/api/upload-image', upload.single('imageFile'), async (req, res) => {
  try {
    const { title, description, uploader } = req.body;
    if (!req.file) {
      return res.status(400).json({ success: false, message: 'No file uploaded.' });
    }
    const imagePath = `/uploads/${req.file.filename}`;
    const sql = 'INSERT INTO images (title, description, image_path, uploader) VALUES (?, ?, ?, ?)';
    const values = [title, description, imagePath, uploader];
    const [result] = await pool.query(sql, values);
    res.json({ success: true, message: 'Image uploaded successfully', imagePath, id: result.insertId });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Error uploading image.' });
  }
});

// Endpoint to fetch all gallery images
app.get('/api/images', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM images ORDER BY id DESC');
    res.json({ success: true, images: rows });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: 'Error fetching images.' });
  }
});

// DELETE endpoint to delete an image (only if the uploader matches)
app.delete('/api/delete-image/:id', async (req, res) => {
  try {
    const imageId = req.params.id;
    const uploaderFromRequest = req.query.uploader;
    
    if (!uploaderFromRequest) {
      return res.status(400).json({ success: false, message: 'Uploader information is required.' });
    }
    
    const [rows] = await pool.query('SELECT uploader, image_path FROM images WHERE id = ?', [imageId]);
    if (rows.length === 0) {
      return res.status(404).json({ success: false, message: 'Image not found' });
    }
    
    const dbUploader = rows[0].uploader;
    if (dbUploader.trim().toLowerCase() !== uploaderFromRequest.trim().toLowerCase()) {
      return res.status(403).json({ success: false, message: 'You do not have permission to delete this image.' });
    }
    
    const imagePath = rows[0].image_path;
    await pool.query('DELETE FROM images WHERE id = ?', [imageId]);
    
    const filePath = path.join(__dirname, imagePath);
    await fs.promises.unlink(filePath);
    
    res.json({ success: true, message: 'Image deleted successfully' });
  } catch (err) {
    console.error('Error deleting image:', err);
    res.status(500).json({ success: false, message: 'Error deleting image.' });
  }
});

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});

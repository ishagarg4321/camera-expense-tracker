const express = require('express');
const multer = require('multer');
const { protect } = require('../middleware/authMiddleware');
const { createExpense, getExpenses, deleteExpense } = require('../controllers/expenseController');

const router = express.Router();
const upload = multer({ storage: multer.memoryStorage(), limits: { fileSize: 5 * 1024 * 1024 } });

router.route('/')
  .get(protect, getExpenses)
  .post(protect, upload.single('image'), createExpense);

router.delete('/:id', protect, deleteExpense);

module.exports = router;

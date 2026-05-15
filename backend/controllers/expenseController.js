const Expense = require('../models/Expense');
const { uploadImageBuffer } = require('../services/uploadService');

const createExpense = async (req, res) => {
  try {
    const { amount, category, note, date } = req.body;
    if (!req.file) return res.status(400).json({ message: 'Receipt image is required' });
    if (!amount || !category || !date) return res.status(400).json({ message: 'Amount, category and date are required' });

    const uploadResult = await uploadImageBuffer(req.file.buffer);
    const expense = await Expense.create({
      userId: req.user._id,
      amount: Number(amount),
      category,
      note: note || '',
      date: new Date(date),
      imageUrl: uploadResult.secure_url,
      imagePublicId: uploadResult.public_id,
    });

    res.status(201).json(expense);
  } catch (error) {
    res.status(500).json({ message: 'Expense creation failed', error: error.message });
  }
};

const getExpenses = async (req, res) => {
  try {
    const expenses = await Expense.find({ userId: req.user._id, deleted: false }).sort({ date: -1, createdAt: -1 });
    res.json(expenses);
  } catch (error) {
    res.status(500).json({ message: 'Failed to fetch expenses', error: error.message });
  }
};

const deleteExpense = async (req, res) => {
  try {
    const expense = await Expense.findOne({ _id: req.params.id, userId: req.user._id });
    if (!expense) return res.status(404).json({ message: 'Expense not found' });
    expense.deleted = true;
    await expense.save();
    res.json({ message: 'Expense deleted successfully' });
  } catch (error) {
    res.status(500).json({ message: 'Delete failed', error: error.message });
  }
};

module.exports = { createExpense, getExpenses, deleteExpense };

const mongoose = require('mongoose');

const expenseSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  amount: { type: Number, required: true },
  category: { type: String, required: true, enum: ['Food', 'Travel', 'Utilities', 'Shopping', 'Health', 'Other'] },
  note: { type: String, default: '' },
  date: { type: Date, required: true },
  imageUrl: { type: String, required: true },
  imagePublicId: { type: String },
  deleted: { type: Boolean, default: false },
}, { timestamps: true });

module.exports = mongoose.model('Expense', expenseSchema);

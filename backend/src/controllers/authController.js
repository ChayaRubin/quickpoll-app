const authService = require('../services/authService');
const { asyncHandler } = require('../utils/asyncHandler');

function validateCredentials(body) {
  const email = body?.email;
  const password = body?.password;
  if (!email || typeof email !== 'string' || !email.trim()) {
    const err = new Error('Email is required');
    err.status = 400;
    throw err;
  }
  if (!password || typeof password !== 'string' || password.length < 6) {
    const err = new Error('Password must be at least 6 characters');
    err.status = 400;
    throw err;
  }
  return { email: email.trim(), password };
}

const register = asyncHandler(async (req, res) => {
  const { email, password } = validateCredentials(req.body);
  const result = await authService.register(email, password);
  res.status(201).json(result);
});

const login = asyncHandler(async (req, res) => {
  const { email, password } = validateCredentials(req.body);
  const result = await authService.login(email, password);
  res.json(result);
});

module.exports = {
  register,
  login,
};


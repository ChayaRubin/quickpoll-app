const pollService = require('../services/pollService');
const { asyncHandler } = require('../utils/asyncHandler');

function validateCreatePoll(body) {
  const { question, options } = body || {};
  if (!question || typeof question !== 'string' || !question.trim()) {
    const err = new Error('Question is required');
    err.status = 400;
    throw err;
  }
  if (!Array.isArray(options) || options.length < 2) {
    const err = new Error('At least 2 options are required');
    err.status = 400;
    throw err;
  }
  const texts = options.map((o) => (typeof o === 'string' ? o : o?.text));
  if (texts.some((t) => !t || !String(t).trim())) {
    const err = new Error('Each option must have non-empty text');
    err.status = 400;
    throw err;
  }
  return { question: question.trim(), options: texts.map((text) => ({ text: String(text).trim() })), createdBy: body.createdBy };
}

function validateVote(body) {
  const optionId = body?.optionId;
  if (optionId === undefined || optionId === null) {
    const err = new Error('optionId is required');
    err.status = 400;
    throw err;
  }
  return Number(optionId);
}

const list = asyncHandler(async (req, res) => {
  const polls = await pollService.getPolls();
  res.json({ data: polls });
});

const getById = asyncHandler(async (req, res) => {
  const id = req.params.id;
  if (!id || isNaN(Number(id))) {
    const err = new Error('Invalid poll id');
    err.status = 400;
    throw err;
  }
  const poll = await pollService.getPollById(id);
  if (!poll) {
    const err = new Error('Poll not found');
    err.status = 404;
    throw err;
  }
  res.json(poll);
});

const create = asyncHandler(async (req, res) => {
  const { question, options, createdBy } = validateCreatePoll(req.body);
  const poll = await pollService.createPoll(question, options, createdBy);
  res.status(201).json(poll);
});

const remove = asyncHandler(async (req, res) => {
  const id = req.params.id;
  if (!id || isNaN(Number(id))) {
    const err = new Error('Invalid poll id');
    err.status = 400;
    throw err;
  }
  const poll = await pollService.getPollById(id);
  if (!poll) {
    const err = new Error('Poll not found');
    err.status = 404;
    throw err;
  }
  await pollService.deletePoll(id);
  res.status(204).send();
});

const vote = asyncHandler(async (req, res) => {
  const pollId = req.params.id;
  if (!pollId || isNaN(Number(pollId))) {
    const err = new Error('Invalid poll id');
    err.status = 400;
    throw err;
  }
  const optionId = validateVote(req.body);
  const userId = req.user?.id;
  if (!userId) {
    const err = new Error('Authentication required');
    err.status = 401;
    throw err;
  }
  const poll = await pollService.vote(pollId, optionId, userId);
  if (!poll) {
    const err = new Error('Poll or option not found');
    err.status = 404;
    throw err;
  }
  res.json(poll);
});

module.exports = { list, getById, create, remove, vote };

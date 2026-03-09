const express = require('express');
const pollController = require('../controllers/pollController');
const { asyncHandler } = require('../utils/asyncHandler');
const { authMiddleware } = require('../middleware/authMiddleware');

const router = express.Router();

router.get('/', asyncHandler(pollController.list));
router.get('/:id', asyncHandler(pollController.getById));
router.post('/', asyncHandler(pollController.create));
router.delete('/:id', asyncHandler(pollController.remove));
router.post('/:id/vote', authMiddleware, asyncHandler(pollController.vote));

module.exports = router;

/**
 * Wraps async route handlers so errors are passed to Express error middleware.
 * @param {Function} fn - Async route handler (req, res, next)
 * @returns {Function} Express middleware
 */
function asyncHandler(fn) {
  return (req, res, next) => {
    Promise.resolve(fn(req, res, next)).catch(next);
  };
}

module.exports = { asyncHandler };

const express = require('express');
const cors = require('cors');
const { port } = require('./config');
const { errorHandler } = require('./middleware/errorHandler');
const pollRoutes = require('./routes/pollRoutes');
const authRoutes = require('./routes/authRoutes');

const app = express();

app.use(cors());
app.use(express.json());

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

app.use('/auth', authRoutes);
app.use('/polls', pollRoutes);

app.use(errorHandler);

app.listen(port, () => {
  console.log(`QuickPoll API running on http://localhost:${port}`);
});

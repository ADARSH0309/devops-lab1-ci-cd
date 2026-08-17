const express = require('express');
const app = express();

const PORT = process.env.PORT || 3000;
const APP_VERSION = process.env.APP_VERSION || '1.0.0';
const ENVIRONMENT = process.env.NODE_ENV || 'development';

app.use(express.json());

// Root endpoint
app.get('/', (req, res) => {
  res.status(200).json({
    message: 'DevOps Foundations & Continuous Integration API',
    status: 'Running',
    version: APP_VERSION,
    environment: ENVIRONMENT,
    timestamp: new Date().toISOString()
  });
});

// Health check endpoint (for Jenkins / Docker / Load Balancers)
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'UP',
    uptime: process.uptime(),
    timestamp: new Date().toISOString()
  });
});

// System information endpoint
app.get('/api/info', (req, res) => {
  res.status(200).json({
    appName: 'DevOps Lab 1 Sample Application',
    version: APP_VERSION,
    environment: ENVIRONMENT,
    nodeVersion: process.version,
    memoryUsage: process.memoryUsage()
  });
});

if (require.main === module) {
  app.listen(PORT, () => {
    console.log(`[DevOps App] Server listening on port ${PORT} in ${ENVIRONMENT} mode.`);
  });
}

module.exports = app;

const request = require('supertest');
const app = require('./app');

describe('DevOps Lab 1 Application Unit & Integration Tests', () => {

  test('GET / should return 200 and application details', async () => {
    const response = await request(app).get('/');
    expect(response.statusCode).toBe(200);
    expect(response.body).toHaveProperty('message');
    expect(response.body).toHaveProperty('status', 'Running');
    expect(response.body).toHaveProperty('version');
    expect(response.body).toHaveProperty('timestamp');
  });

  test('GET /health should return status UP and HTTP 200', async () => {
    const response = await request(app).get('/health');
    expect(response.statusCode).toBe(200);
    expect(response.body).toHaveProperty('status', 'UP');
    expect(response.body).toHaveProperty('uptime');
    expect(typeof response.body.uptime).toBe('number');
  });

  test('GET /api/info should return system information', async () => {
    const response = await request(app).get('/api/info');
    expect(response.statusCode).toBe(200);
    expect(response.body).toHaveProperty('appName');
    expect(response.body).toHaveProperty('nodeVersion');
    expect(response.body).toHaveProperty('memoryUsage');
  });

});

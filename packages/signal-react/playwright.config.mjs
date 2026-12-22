export default {
  webServer: { command: 'npm run demo', url: 'http://127.0.0.1:4179' },
  use: { baseURL: 'http://127.0.0.1:4179', viewport: {width: 1080, height: 900} },
  workers: 1,
  snapshotPathTemplate: '{testDir}/goldens/{arg}{ext}',
};

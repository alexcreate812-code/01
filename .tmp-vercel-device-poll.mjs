import fs from 'node:fs/promises';
import path from 'node:path';

const stateFile = 'C:/Users/1/Desktop/claude/.vercel-device-private.json';
const publicFile = 'C:/Users/1/Desktop/claude/.vercel-device-status.json';
const outDir = 'C:/Users/1/Desktop/claude/.vercel-cli-home/com.vercel.cli';
const ua = 'vercel 54.9.1 node-v22.22.2';
const state = JSON.parse(await fs.readFile(stateFile, 'utf8'));

if (Date.now() > state.expiresAt) {
  await fs.writeFile(publicFile, JSON.stringify({ state: 'expired' }, null, 2));
  process.exit(2);
}

const res = await fetch(state.token_endpoint, {
  method: 'POST',
  headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'user-agent': ua },
  body: new URLSearchParams({
    client_id: state.client_id,
    grant_type: 'urn:ietf:params:oauth:grant-type:device_code',
    device_code: state.device_code
  })
});
const json = await res.json();

if (json.error === 'authorization_pending' || json.error === 'slow_down') {
  const publicState = JSON.parse(await fs.readFile(publicFile, 'utf8'));
  await fs.writeFile(publicFile, JSON.stringify({ ...publicState, state: 'waiting', lastPoll: new Date().toISOString() }, null, 2));
  console.log('waiting');
  process.exit(3);
}

if (!res.ok || !json.access_token) {
  await fs.writeFile(publicFile, JSON.stringify({ state: 'error', error: json.error || 'token_error' }, null, 2));
  console.log('error');
  process.exit(1);
}

await fs.mkdir(outDir, { recursive: true });
await fs.writeFile(path.join(outDir, 'auth.json'), JSON.stringify({
  '// Note': 'This is your Vercel credentials file. DO NOT SHARE!',
  '// Docs': 'https://vercel.com/docs/cli#global-options/token',
  token: json.access_token,
  refreshToken: json.refresh_token,
  expiresAt: Math.floor(Date.now() / 1000) + json.expires_in
}, null, 2));
await fs.writeFile(publicFile, JSON.stringify({ state: 'authenticated', at: new Date().toISOString() }, null, 2));
console.log('authenticated');

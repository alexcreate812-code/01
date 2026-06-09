import fs from 'node:fs/promises';
import path from 'node:path';

const outDir = 'C:/Users/1/Desktop/claude/.vercel-cli-home/com.vercel.cli';
const statusFile = 'C:/Users/1/Desktop/claude/.vercel-device-status.json';
const client_id = 'cl_HYyOPBNtFMfHhaUn9L4QPfTZz6TP47bp';
const ua = 'vercel 54.9.1 node-v22.22.2';

const meta = await (await fetch('https://vercel.com/.well-known/openid-configuration', {
  headers: { 'user-agent': ua }
})).json();

const device = await (await fetch(meta.device_authorization_endpoint, {
  method: 'POST',
  headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'user-agent': ua },
  body: new URLSearchParams({ client_id, scope: 'openid offline_access' })
})).json();

await fs.writeFile(statusFile, JSON.stringify({
  state: 'waiting',
  user_code: device.user_code,
  verification_uri_complete: device.verification_uri_complete,
  verification_uri: device.verification_uri,
  expiresAt: Date.now() + device.expires_in * 1000
}, null, 2));

let interval = (device.interval || 5) * 1000;
const expiresAt = Date.now() + device.expires_in * 1000;

while (Date.now() < expiresAt) {
  await new Promise((resolve) => setTimeout(resolve, interval));
  const res = await fetch(meta.token_endpoint, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'user-agent': ua },
    body: new URLSearchParams({
      client_id,
      grant_type: 'urn:ietf:params:oauth:grant-type:device_code',
      device_code: device.device_code
    })
  });
  const json = await res.json();

  if (json.error === 'authorization_pending') continue;
  if (json.error === 'slow_down') {
    interval += 5000;
    continue;
  }

  if (!res.ok || !json.access_token) {
    await fs.writeFile(statusFile, JSON.stringify({
      state: 'error',
      error: json.error || 'token_error',
      detail: json.error_description || json
    }, null, 2));
    process.exit(1);
  }

  await fs.mkdir(outDir, { recursive: true });
  const auth = {
    '// Note': 'This is your Vercel credentials file. DO NOT SHARE!',
    '// Docs': 'https://vercel.com/docs/cli#global-options/token',
    token: json.access_token,
    refreshToken: json.refresh_token,
    expiresAt: Math.floor(Date.now() / 1000) + json.expires_in
  };
  await fs.writeFile(path.join(outDir, 'auth.json'), JSON.stringify(auth, null, 2));
  await fs.writeFile(statusFile, JSON.stringify({ state: 'authenticated', at: new Date().toISOString() }, null, 2));
  process.exit(0);
}

await fs.writeFile(statusFile, JSON.stringify({ state: 'expired' }, null, 2));
process.exit(1);

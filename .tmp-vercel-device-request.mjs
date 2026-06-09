import fs from 'node:fs/promises';

const stateFile = 'C:/Users/1/Desktop/claude/.vercel-device-private.json';
const publicFile = 'C:/Users/1/Desktop/claude/.vercel-device-status.json';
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

const expiresAt = Date.now() + device.expires_in * 1000;
await fs.writeFile(stateFile, JSON.stringify({
  token_endpoint: meta.token_endpoint,
  client_id,
  device_code: device.device_code,
  interval: device.interval || 5,
  expiresAt
}, null, 2));

await fs.writeFile(publicFile, JSON.stringify({
  state: 'waiting',
  user_code: device.user_code,
  verification_uri_complete: device.verification_uri_complete,
  verification_uri: device.verification_uri,
  expiresAt
}, null, 2));

console.log(JSON.stringify({
  user_code: device.user_code,
  verification_uri_complete: device.verification_uri_complete
}, null, 2));

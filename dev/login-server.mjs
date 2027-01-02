// Practice login for this computer only. It answers like the real login service, with seeded accounts, and forgets everything when it stops.
// The passwords are made at random the first time and kept in dev/seed-logins.json, which git ignores. Never use them anywhere else.
import {createServer} from 'node:http';import {randomBytes, timingSafeEqual, createHash} from 'node:crypto';import {existsSync, readFileSync, writeFileSync} from 'node:fs';
const PORT = 8265, FILE = new URL('seed-logins.json', import.meta.url), OK = ['http://localhost:8264', 'http://127.0.0.1:8264'];
if (!existsSync(FILE)) { const pw = () => randomBytes(9).toString('base64url'); writeFileSync(FILE, JSON.stringify({note: 'Practice logins. They work only on this computer, at http://localhost:8264/admin.html', owner: {email: 'owner@rwandaf1.test', password: pw()}, admin: {email: 'admin@rwandaf1.test', password: pw()}, waiting: {email: 'waiting@rwandaf1.test', password: pw()}}, null, 2) + '\n', {mode: 0o600}); }
const seed = JSON.parse(readFileSync(FILE, 'utf8')), users = new Map, sess = new Map, counts = {}, hist = [], S = {data: {}, version: 0};
for (const role of ['owner', 'admin', 'waiting']) users.set(seed[role].email, {email: seed[role].email, pw: seed[role].password, role, at: new Date().toISOString()});
const h = s => createHash('sha256').update(String(s)).digest(), same = (a, b) => timingSafeEqual(h(a), h(b));
const session = u => { const t = `x.${Buffer.from(JSON.stringify({sub: u.email, aal: 'aal2'})).toString('base64url')}.${randomBytes(24).toString('base64url')}`, r = randomBytes(24).toString('base64url'); sess.set(t, {u, r}); return {access_token: t, refresh_token: r, expires_in: 3600}; };
const log = (u, what, data) => hist.unshift({id: hist.length + 1, at: new Date().toISOString(), who: u.email, what, data: data ?? null});
const err = (status, code) => ({status, body: {code, error_code: code, msg: code}}), ok = body => ({status: 200, body});
const answer = (method, path, q, b, token) => {
  const me = sess.get(token), u = me?.u, need = owner => u && (u.role === 'owner' || !owner && u.role === 'admin');
  if (path === '/health') return ok({practice: true});
  if (path === '/auth/v1/token') {
    if (q.get('grant_type') === 'refresh_token') { const e = [...sess].find(([, s]) => s.r === b.refresh_token); if (!e) return err(400, 'refresh_token_not_found'); sess.delete(e[0]); return ok(session(e[1].u)); }
    const x = users.get(String(b.email).toLowerCase()); return same(x?.pw ?? randomBytes(9), b.password) && x ? ok(session(x)) : err(400, 'invalid_credentials'); }
  if (path === '/auth/v1/signup') { const e = String(b.email).toLowerCase(); if (String(b.password).length < 12) return err(422, 'weak_password'); if (!users.has(e) && users.size < 50) users.set(e, {email: e, pw: b.password, role: 'waiting', at: new Date().toISOString()}); return ok({}); }
  if (path === '/auth/v1/recover') return ok({});
  if (path === '/rest/v1/settings') return ok([S]);
  if (path === '/rest/v1/rpc/hit') { for (const k of b.p_keys ?? []) if (/^(tot-[pmvrfl]|day-[pr])$/.test(k)) { const d = k.replace('day', new Date(Date.now() + 72e5).toISOString().slice(0, 10)); counts[d] = (counts[d] ?? 0) + 1; } return ok(null); }
  if (!u) return err(401, 'no_session');
  if (path === '/auth/v1/logout') { for (const [t, s] of sess) if (t === token || q.get('scope') === 'global' && s.u === u) sess.delete(t); return ok(null); }
  if (path === '/auth/v1/user') { if (method === 'PUT') { if (String(b.password).length < 12) return err(422, 'weak_password'); u.pw = b.password; } return ok({email: u.email, factors: []}); }
  if (path === '/rest/v1/rpc/my_access') return ok(u.role);
  if (path === '/rest/v1/rpc/get_members') return need(true) ? ok([...users.values()].map(x => ({user_id: x.email, email: x.email, role: x.role, asked_at: x.at}))) : err(403, '42501');
  if (path === '/rest/v1/rpc/set_member') { const x = users.get(b.p_user); if (!need(true)) return err(403, '42501'); if (!x || x.role === 'owner' || !['admin', 'blocked'].includes(b.p_role)) return err(400, '22023'); x.role = b.p_role; log(u, (b.p_role === 'admin' ? 'Let in ' : 'Blocked ') + x.email); return ok(null); }
  if (!need()) return err(403, '42501');
  if (path === '/rest/v1/rpc/get_history') return ok(hist.slice(0, 20));
  if (path === '/rest/v1/rpc/get_counts') return ok(counts);
  if (path === '/rest/v1/rpc/save_settings') { if (b.p_version !== S.version) return err(400, 'P0001'); S.data = b.p_data; S.version++; log(u, 'Saved the settings', b.p_data); return ok(S.version); }
  return err(404, 'not_found'); };
createServer(async (q, r) => {
  const o = q.headers.origin, url = new URL(q.url, 'http://localhost');
  if (!['localhost:' + PORT, '127.0.0.1:' + PORT].includes(q.headers.host) || o && !OK.includes(o)) { r.writeHead(403).end(); return; }
  if (url.pathname === '/') { r.writeHead(302, {Location: OK[0] + '/admin.html'}).end(); return; }
  const head = {'Content-Type': 'application/json', 'Cache-Control': 'no-store', ...(o ? {'Access-Control-Allow-Origin': o, 'Access-Control-Allow-Headers': 'apikey,authorization,content-type', 'Access-Control-Allow-Methods': 'GET,POST,PUT,DELETE', Vary: 'Origin'} : {})};
  if (q.method === 'OPTIONS') { r.writeHead(204, head).end(); return; }
  let s = ''; for await (const c of q) if ((s += c).length > 1e5) { r.writeHead(413, head).end(); return; }
  let a; try { a = answer(q.method, url.pathname, url.searchParams, s ? JSON.parse(s) : {}, (q.headers.authorization ?? '').slice(7)); } catch { a = err(400, 'bad_request'); }
  r.writeHead(a.status, head).end(JSON.stringify(a.body));
}).listen(PORT, '127.0.0.1', () => console.log('Practice login ready. The accounts are in dev/seed-logins.json'));

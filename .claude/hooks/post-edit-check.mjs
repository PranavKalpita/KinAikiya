// PostToolUse hook: after an edit, prove the code still compiles.
// Exit code 2 = surface the failure to Claude so it fixes it before moving on.
import { existsSync } from 'node:fs';
import { spawnSync } from 'node:child_process';
import path from 'node:path';

let raw = '';
process.stdin.on('data', (d) => (raw += d)).on('end', () => {
  let input = {};
  try { input = JSON.parse(raw); } catch { process.exit(0); }

  const root = process.env.CLAUDE_PROJECT_DIR || process.cwd();
  const file = String((input.tool_input || {}).file_path || '').replace(/\\/g, '/');

  const run = (cmd, args, cwd, timeout) =>
    spawnSync(cmd, args, { cwd, encoding: 'utf8', timeout, shell: process.platform === 'win32' });

  const fail = (title, r) => {
    const out = `${r.stdout || ''}\n${r.stderr || ''}`.trim().split('\n').slice(-30).join('\n');
    console.error(`${title}\n${out}`);
    process.exit(2);
  };

  if (/\.(cs|csproj)$/i.test(file) && existsSync(path.join(root, 'KinAikya.sln'))) {
    const r = run('dotnet', ['build', 'KinAikya.sln', '-nologo', '-v', 'q', '-clp:ErrorsOnly'], root, 120000);
    if (r.status !== 0) fail('dotnet build FAILED after your edit — fix before continuing:', r);
  }

  const web = path.join(root, 'src', 'kinaikya-web');
  if (/\.(ts|html)$/i.test(file) && file.includes('kinaikya-web') && existsSync(path.join(web, 'node_modules'))) {
    const tsconfig = existsSync(path.join(web, 'tsconfig.app.json')) ? 'tsconfig.app.json' : 'tsconfig.json';
    const r = run('npx', ['tsc', '--noEmit', '-p', tsconfig], web, 90000);
    if (r.status !== 0) fail('TypeScript check FAILED after your edit — fix before continuing:', r);
  }
  process.exit(0);
});

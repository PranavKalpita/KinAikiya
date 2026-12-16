// PreToolUse hook: deterministic guardrails. CLAUDE.md asks; this hook enforces.
// Exit code 2 = block the tool call and feed the message back to Claude.
let raw = '';
process.stdin.on('data', (d) => (raw += d)).on('end', () => {
  let input = {};
  try { input = JSON.parse(raw); } catch { process.exit(0); }

  const ti = input.tool_input || {};
  const file = String(ti.file_path || '').replace(/\\/g, '/');
  const content = [ti.content, ti.new_string, ...(ti.edits || []).map((e) => e.new_string)]
    .filter(Boolean)
    .join('\n');

  const block = (msg) => {
    console.error(`BLOCKED by guard-paths hook: ${msg}`);
    process.exit(2);
  };

  if (/\/Migrations\//i.test(file) && process.env.ALLOW_MIGRATIONS !== '1') {
    block('EF migrations are human-approved. Describe the schema change and ask the human; ' +
          'they can set ALLOW_MIGRATIONS=1 for this session.');
  }
  if (/(^|\/)\.env(\.|$)/.test(file)) {
    block('.env files must not be written by the agent. Use environment variables or user-secrets.');
  }
  if (/appsettings\.Production/i.test(file)) {
    block('Production settings are not edited by the agent.');
  }
  const looksLikeSecret =
    /sk-ant-[A-Za-z0-9_-]{10,}/.test(content) ||
    /(api[_-]?key|secret|password|token)\s*["']?\s*[:=]\s*["'][A-Za-z0-9_\-\/+=]{16,}["']/i.test(content);
  if (looksLikeSecret) {
    block('This looks like a hard-coded secret. Read it from an environment variable / user-secrets instead.');
  }
  process.exit(0);
});

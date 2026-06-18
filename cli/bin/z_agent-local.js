#!/usr/bin/env node

import { homedir } from 'node:os';
import { join } from 'node:path';

process.env.Z_AGENT_ENV ??= 'local';
process.env.Z_AGENT_API_URL ??= 'http://localhost:8000';
process.env.Z_AGENT_CONFIG_DIR ??= join(homedir(), '.z_agent-local');

await import('../dist/index.js');

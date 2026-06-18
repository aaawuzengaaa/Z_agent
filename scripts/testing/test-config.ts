import { loadConfig } from './cli/dist/utils/config.js';

async function test() {
  const config = await loadConfig();
  console.log('Config:', config);
  
  const apiKey = process.env.Z_AGENT_API_KEY || config['api-key'] || '';
  const apiUrl = process.env.Z_AGENT_API_URL || config['base-url'] || 'https://api.z_agent.im';
  
  console.log('API Key:', apiKey);
  console.log('API URL:', apiUrl);
  
  const url = `${apiUrl}/api/v1/brand-assets/selection`;
  console.log('Full URL:', url);
}

test();

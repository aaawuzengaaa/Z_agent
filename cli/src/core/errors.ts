import { Z_agentApiError } from './client.js';

export class CliError extends Error {
  readonly code: string;
  readonly exitCode: number;
  readonly nextSteps: string[];
  readonly details?: unknown;

  constructor(
    message: string,
    options: {
      code: string;
      exitCode?: number;
      nextSteps?: string[];
      details?: unknown;
    },
  ) {
    super(message);
    this.name = 'CliError';
    this.code = options.code;
    this.exitCode = options.exitCode ?? 1;
    this.nextSteps = options.nextSteps ?? [];
    this.details = options.details;
  }
}

export function createAuthRequiredError(): CliError {
  return new CliError('Z_agent API key required.', {
    code: 'AUTH_REQUIRED',
    exitCode: 78,
    nextSteps: [
      'Run `z_agent login` to authenticate',
      'Or set your key directly: `z_agent config set api-key <your-key>`',
      'Or use the `Z_AGENT_API_KEY` environment variable',
    ],
  });
}

export function createNoBrandError(): CliError {
  return new CliError('No brand profile found.', {
    code: 'NO_BRAND',
    exitCode: 1,
    nextSteps: [
      'Run `npx z_agent brand init` to create a brand profile',
    ],
  });
}

export function createInvalidArgumentError(message: string, nextSteps: string[] = []): CliError {
  return new CliError(message, {
    code: 'INVALID_ARGUMENT',
    exitCode: 2,
    nextSteps,
  });
}

export function createUnsupportedModeError(message: string, nextSteps: string[] = []): CliError {
  return new CliError(message, {
    code: 'UNSUPPORTED_MODE',
    exitCode: 2,
    nextSteps,
  });
}

export function normalizeError(error: unknown): CliError {
  if (error instanceof CliError) {
    return error;
  }

  if (error instanceof Z_agentApiError) {
    return new CliError(error.message, {
      code: error.code,
      exitCode: error.exitCode,
      nextSteps: nextStepsForApiCode(error.code),
      details: {
        statusCode: error.statusCode,
      },
    });
  }

  if (error instanceof Error) {
    return new CliError(error.message, {
      code: 'UNEXPECTED_ERROR',
      exitCode: 1,
    });
  }

  return new CliError(String(error), {
    code: 'UNEXPECTED_ERROR',
    exitCode: 1,
  });
}

function nextStepsForApiCode(code: string): string[] {
  switch (code) {
    case 'INVALID_KEY':
      return [
        'Run `z_agent login` to re-authenticate',
        'Or set a valid key: `z_agent config set api-key <your-key>`',
      ];
    case 'KEY_EXPIRED':
      return [
        'Run `z_agent login` to get a new key',
      ];
    case 'KEY_DISABLED':
      return [
        'Run `z_agent login` to re-authenticate',
        'Or re-enable your key at https://z_agent.im/settings/api-keys',
      ];
    case 'INSUFFICIENT_CREDITS':
      return [
        'Check the current API key credit balance or limit',
        'Retry with an API key that has available credits',
      ];
    case 'MISSING_SCOPE':
      return [
        'Create or update an API key that includes the required scope for this command',
        'For `z_agent chat`, verify the key includes `conversations:create`',
      ];
    case 'NO_BRAND':
      return [
        'Run `npx z_agent brand init` to create a brand profile',
      ];
    case 'REQUEST_TIMEOUT':
      return [
        'Retry the command to rule out a transient backend delay',
        'If this happens only when resuming chat, clear the saved conversation with `npx z_agent config set last-conversation-id ""`',
      ];
    case 'STREAM_TIMEOUT':
      return [
        'Check that the local API backend and agent runtime are both running',
        'If direct commands like `z_agent x post` work but `z_agent chat` hangs, the agent runtime pipeline is likely stalled',
        'Retry after restarting the local agent services or clearing the saved conversation with `npx z_agent config set last-conversation-id ""`',
      ];
    default:
      return [];
  }
}

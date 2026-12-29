import { loggedAiFetch } from '@pie/solver/ai-call-log';
import { useState, useCallback, useEffect, useRef, type ReactNode } from 'react';
import { useHintStore } from '../../store';

/** Settings of the models behind the hints. Each field is saved when it loses the focus. */
export function AISettingsPanel() {
  const apiKey = useHintStore((s) => s.apiKey);
  const generalLlmProxyUrl = useHintStore((s) => s.generalLlmProxyUrl);
  const setApiKey = useHintStore((s) => s.setApiKey);
  const loraServerUrl = useHintStore((s) => s.loraServerUrl);
  const setLoraServerUrl = useHintStore((s) => s.setLoraServerUrl);
  const loraApiKey = useHintStore((s) => s.loraApiKey);
  const setLoraApiKey = useHintStore((s) => s.setLoraApiKey);

  const [inputValue, setInputValue] = useState(apiKey || '');
  const [loraInput, setLoraInput] = useState(loraServerUrl || '');
  const [loraKeyInput, setLoraKeyInput] = useState(loraApiKey || '');

  // A Runpod serverless URL needs a Bearer token; a local server does not.
  const isRunpodUrl = loraInput.includes('runpod.ai');

  // Sync input fields when store values change (e.g., loaded from localStorage)
  useEffect(() => { setInputValue(apiKey || ''); }, [apiKey]);
  useEffect(() => { setLoraInput(loraServerUrl || ''); }, [loraServerUrl]);
  useEffect(() => { setLoraKeyInput(loraApiKey || ''); }, [loraApiKey]);
  const [loraHealth, setLoraHealth] = useState<'unknown' | 'checking' | 'ok' | 'error'>('unknown');

  const handleSaveKey = useCallback(() => {
    const trimmedKey = inputValue.trim();
    setApiKey(trimmedKey || null);
  }, [inputValue, setApiKey]);

  const handleClearKey = useCallback(() => {
    setInputValue('');
    setApiKey(null);
  }, [setApiKey]);

  const handleSaveLoraUrl = useCallback(() => {
    const trimmed = loraInput.trim();
    setLoraServerUrl(trimmed || null);
    if (trimmed) {
      checkLoraHealth(trimmed);
    } else {
      setLoraHealth('unknown');
    }
  }, [loraInput, setLoraServerUrl]);

  const handleClearLoraUrl = useCallback(() => {
    setLoraInput('');
    setLoraServerUrl(null);
    setLoraHealth('unknown');
  }, [setLoraServerUrl]);

  const handleSaveLoraKey = useCallback(() => {
    const trimmed = loraKeyInput.trim();
    setLoraApiKey(trimmed || null);
  }, [loraKeyInput, setLoraApiKey]);

  const handleClearLoraKey = useCallback(() => {
    setLoraKeyInput('');
    setLoraApiKey(null);
  }, [setLoraApiKey]);

  // The check in flight, so a newer check or unmounting cancels it.
  const healthCheck = useRef<AbortController | null>(null);

  const checkLoraHealth = useCallback(async (url: string) => {
    healthCheck.current?.abort();
    const controller = new AbortController();
    healthCheck.current = controller;
    const timeout = setTimeout(() => controller.abort(), 5000);

    setLoraHealth('checking');
    try {
      // Runpod's /health requires the Bearer token; a local server ignores it.
      const key = useHintStore.getState().loraApiKey;
      const headers: Record<string, string> = {};
      if (key && url.includes('runpod.ai')) headers['Authorization'] = `Bearer ${key}`;
      const resp = await loggedAiFetch({ provider: url.includes('runpod.ai') ? 'runpod' : 'lora', operation: 'health' }, `${url.replace(/\/+$/, '')}/health`, {
        headers,
        signal: controller.signal,
      });
      if (healthCheck.current === controller) {
        setLoraHealth(resp.ok ? 'ok' : 'error');
      }
    } catch {
      // A newer check or unmounting also aborts; then healthCheck no longer
      // holds this controller, and whoever replaced it owns the state. The
      // timeout aborts with the controller still current: the server is down.
      if (healthCheck.current === controller) {
        setLoraHealth('error');
      }
    } finally {
      clearTimeout(timeout);
    }
  }, []);

  // Cancel a check still in flight when the panel unmounts.
  useEffect(() => {
    return () => {
      healthCheck.current?.abort();
      healthCheck.current = null;
    };
  }, []);

  // On mount only: a URL edited later is checked when it is saved.
  useEffect(() => {
    if (loraServerUrl) {
      checkLoraHealth(loraServerUrl);
    }
  }, []);

  const hasGeneralLlm = !!apiKey || !!generalLlmProxyUrl;

  return (
    <div className="pe-settings">
      <p>Hints work without a key, using built-in rules. A model gives better ones and explains them.</p>

      <Field
        id="lora-url"
        label="Tactic model server (optional)"
        placeholder="http://localhost:8000"
        value={loraInput}
        onChange={setLoraInput}
        onSave={handleSaveLoraUrl}
        onClear={loraServerUrl ? handleClearLoraUrl : undefined}
      >
        {loraServerUrl && loraHealth === 'checking' && <p className="pe-note" role="status">Checking the server…</p>}
        {loraServerUrl && loraHealth === 'ok' && <p className="pe-note ok" role="status">The server answers.</p>}
        {loraServerUrl && loraHealth === 'error' && (
          <p className="pe-err-text" role="status">No answer from {loraServerUrl}. Is the server running?</p>
        )}
        <p className="pe-note">
          Suggests tactics. Run <code>python training/serve.py --adapter &lt;path&gt;</code>, or give a Runpod
          endpoint, <code>https://api.runpod.ai/v2/&lt;id&gt;</code>.
        </p>
      </Field>

      {isRunpodUrl && (
        <Field
          id="lora-key"
          label="Runpod API key"
          isSecret
          placeholder="rpa_…"
          value={loraKeyInput}
          onChange={setLoraKeyInput}
          onSave={handleSaveLoraKey}
          onClear={loraApiKey ? handleClearLoraKey : undefined}
        >
          <p className="pe-note">
            Stored only in this browser. The first hint after a pause can take a minute while the server starts.
          </p>
        </Field>
      )}

      <Field
        id="deepseek-key"
        label="DeepSeek API key (optional)"
        isSecret
        placeholder="sk-…"
        value={inputValue}
        onChange={setInputValue}
        onSave={handleSaveKey}
        onClear={apiKey ? handleClearKey : undefined}
      >
        <p className="pe-note">
          Explains hints and puts goals in plain English.{' '}
          {generalLlmProxyUrl && !apiKey
            ? 'This site provides one; a key entered here is used instead.'
            : 'Stored only in this browser.'}{' '}
          <a className="pe-link" href="https://platform.deepseek.com/api_keys" target="_blank" rel="noopener noreferrer">
            Get a key
          </a>
        </p>
      </Field>

      <p className="pe-settings-mode">
        Hints now use{' '}
        {loraServerUrl && loraHealth !== 'error'
          ? hasGeneralLlm ? 'the tactic model, explained by DeepSeek' : 'the tactic model'
          : hasGeneralLlm ? 'DeepSeek' : 'the built-in rules'}
        .
      </p>
    </div>
  );
}

function Field({
  id,
  label,
  isSecret = false,
  placeholder,
  value,
  onChange,
  onSave,
  onClear,
  children,
}: {
  id: string;
  label: string;
  isSecret?: boolean;
  placeholder: string;
  value: string;
  onChange: (value: string) => void;
  onSave: () => void;
  /** Given once there is a saved value. */
  onClear?: () => void;
  children?: ReactNode;
}) {
  const [isShown, setIsShown] = useState(false);
  return (
    <div className="pe-field">
      <label htmlFor={id}>{label}</label>
      <div className="pe-field-row">
        <input
          id={id}
          className="pe-input"
          type={isSecret && !isShown ? 'password' : 'text'}
          placeholder={placeholder}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          onBlur={onSave}
          onKeyDown={(e) => {
            if (e.key === 'Enter') onSave();
          }}
          autoComplete="off"
          spellCheck={false}
        />
        {isSecret && value && (
          <button type="button" className="pe-btn" onClick={() => setIsShown(!isShown)} aria-label={`${isShown ? 'Hide' : 'Show'} the ${label}`}>
            {isShown ? 'Hide' : 'Show'}
          </button>
        )}
        {onClear && (
          <button type="button" className="pe-btn" onClick={onClear} aria-label={`Clear the ${label}`}>Clear</button>
        )}
      </div>
      {children}
    </div>
  );
}

"use client";

import { useCallback, useEffect, useRef, useState, type FormEvent, type KeyboardEvent } from "react";
import type { AgentEvent } from "@/lib/agent/events";
import { createNdjsonParser } from "@/lib/ndjson";
import { applyEvent, failTurn, newTurn, type Turn } from "@/lib/turn-state";
import { TurnCard } from "./TurnCard";

const EXAMPLES = [
  "What were our top 5 merchant categories by spend last quarter?",
  "Which customers had failed transactions over $1,000 in March?",
  "Show monthly revenue in USD vs EUR for 2026",
  "How did the EUR to USD rate move over the last 12 months?",
  "Break down failed transactions by failure reason",
];

export function ChatApp() {
  const [turns, setTurns] = useState<Turn[]>([]);
  const [input, setInput] = useState("");
  const [busy, setBusy] = useState(false);
  const abortRef = useRef<AbortController | null>(null);
  const nextId = useRef(0);
  const endRef = useRef<HTMLDivElement>(null);

  const updateTurn = useCallback((id: string, fn: (turn: Turn) => Turn) => {
    setTurns((prev) => prev.map((t) => (t.id === id ? fn(t) : t)));
  }, []);

  useEffect(() => {
    endRef.current?.scrollIntoView({ behavior: "smooth", block: "end" });
  }, [turns.length]);

  const ask = useCallback(
    async (raw: string) => {
      const question = raw.trim();
      if (!question || busy) return;

      const id = `turn-${nextId.current++}`;
      setTurns((prev) => [...prev, newTurn(id, question)]);
      setInput("");
      setBusy(true);
      const controller = new AbortController();
      abortRef.current = controller;

      try {
        const res = await fetch("/api/ask", {
          method: "POST",
          headers: { "content-type": "application/json" },
          body: JSON.stringify({ question }),
          signal: controller.signal,
        });
        if (!res.ok || !res.body) {
          const body = (await res.json().catch(() => null)) as { error?: string } | null;
          updateTurn(id, (t) => failTurn(t, body?.error ?? `Request failed (HTTP ${res.status}).`));
          return;
        }

        const reader = res.body.getReader();
        const decoder = new TextDecoder();
        const parser = createNdjsonParser<AgentEvent>((event) => updateTurn(id, (t) => applyEvent(t, event)));
        for (;;) {
          const { value, done } = await reader.read();
          if (done) break;
          parser.push(decoder.decode(value, { stream: true }));
        }
        parser.flush();
        updateTurn(id, (t) => (t.status === "running" ? failTurn(t, "The response ended unexpectedly.") : t));
      } catch (e) {
        updateTurn(id, (t) => failTurn(t, controller.signal.aborted ? "Stopped." : (e as Error).message));
      } finally {
        abortRef.current = null;
        setBusy(false);
      }
    },
    [busy, updateTurn],
  );

  const onSubmit = (e: FormEvent) => {
    e.preventDefault();
    void ask(input);
  };

  const onKeyDown = (e: KeyboardEvent<HTMLTextAreaElement>) => {
    if (e.key === "Enter" && !e.shiftKey && !e.nativeEvent.isComposing) {
      e.preventDefault();
      void ask(input);
    }
  };

  return (
    <div className="app">
      <header className="app-header">
        <h1>Fintech Data Agent</h1>
        <p>
          Ask questions about a synthetic card-payments dataset (Jan 2025 – Jun 2026, USD/EUR/GBP/TRY). Answers are
          computed with read-only SQL you can inspect.
        </p>
      </header>

      <main className="conversation" aria-live="polite">
        {turns.length === 0 && (
          <section className="empty-state">
            <h2>Try one of these</h2>
            <div className="chips">
              {EXAMPLES.map((q) => (
                <button key={q} type="button" className="chip" onClick={() => void ask(q)} disabled={busy}>
                  {q}
                </button>
              ))}
            </div>
          </section>
        )}
        {turns.map((turn) => (
          <TurnCard key={turn.id} turn={turn} />
        ))}
        <div ref={endRef} />
      </main>

      <form className="composer" onSubmit={onSubmit}>
        {turns.length > 0 && (
          <div className="chips chips-compact">
            {EXAMPLES.slice(0, 3).map((q) => (
              <button key={q} type="button" className="chip" onClick={() => void ask(q)} disabled={busy}>
                {q}
              </button>
            ))}
          </div>
        )}
        <div className="composer-row">
          <label htmlFor="question" className="visually-hidden">
            Your question
          </label>
          <textarea
            id="question"
            value={input}
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={onKeyDown}
            placeholder="Ask about spend, revenue, customers, failures, FX…"
            rows={2}
            maxLength={500}
          />
          {busy ? (
            <button type="button" className="button secondary" onClick={() => abortRef.current?.abort()}>
              Stop
            </button>
          ) : (
            <button type="submit" className="button" disabled={input.trim().length < 3}>
              Ask
            </button>
          )}
        </div>
      </form>
    </div>
  );
}

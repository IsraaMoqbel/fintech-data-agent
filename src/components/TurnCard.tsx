"use client";

import { Fragment } from "react";
import { parseAnswer, parseInline, type AnswerBlock } from "@/lib/answer-blocks";
import type { StepView, Turn } from "@/lib/turn-state";
import { ResultChart } from "./ResultChart";
import { ResultTable } from "./ResultTable";

/** Answer text with `**bold**` spans rendered as <strong>; everything stays React text (no HTML). */
function RichText({ text }: { text: string }) {
  return (
    <>
      {parseInline(text).map((segment, i) =>
        segment.bold ? <strong key={i}>{segment.text}</strong> : <Fragment key={i}>{segment.text}</Fragment>,
      )}
    </>
  );
}

function AnswerTable({ block }: { block: Extract<AnswerBlock, { kind: "table" }> }) {
  const numClass = (col: number) => (block.numeric[col] ? "num" : undefined);
  return (
    <div className="answer-table">
      <table>
        <thead>
          <tr>
            {block.header.map((h, c) => (
              <th key={c} className={numClass(c)} scope="col">
                <RichText text={h} />
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {block.rows.map((row, r) => (
            <tr key={r}>
              {row.map((cell, c) => (
                <td key={c} className={numClass(c)}>
                  <RichText text={cell} />
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

function StepIcon({ state }: { state: StepView["state"] }) {
  if (state === "running") return <span className="step-icon spinner" aria-label="in progress" />;
  if (state === "error") return <span className="step-icon step-error" aria-label="failed">!</span>;
  return <span className="step-icon step-ok" aria-label="done">✓</span>;
}

function StepList({ steps }: { steps: StepView[] }) {
  return (
    <ol className="steps">
      {steps.map((s) => (
        <li key={s.id} className={`step step-${s.state}`}>
          <StepIcon state={s.state} />
          <span className="step-label">{s.state === "running" ? `${s.label}…` : s.label}</span>
          {s.detail && <span className="step-detail">{s.detail}</span>}
        </li>
      ))}
    </ol>
  );
}

export function TurnCard({ turn }: { turn: Turn }) {
  const running = turn.status === "running";
  const toolSteps = turn.steps.filter((s) => s.id.startsWith("tool-")).length;

  return (
    <article className="turn">
      <h2 className="turn-question">{turn.question}</h2>

      {running ? (
        <StepList steps={turn.steps} />
      ) : (
        turn.steps.length > 0 && (
          <details className="steps-details">
            <summary>
              How I got this ({toolSteps} tool call{toolSteps === 1 ? "" : "s"})
            </summary>
            <StepList steps={turn.steps} />
          </details>
        )
      )}

      {turn.answer && (
        <div className="answer">
          {parseAnswer(turn.answer).map((block, i) =>
            block.kind === "paragraph" ? (
              <p key={i}>
                <RichText text={block.text} />
              </p>
            ) : (
              <AnswerTable key={i} block={block} />
            ),
          )}
        </div>
      )}

      {turn.error && (
        <div className="error" role="alert">
          {turn.error}
        </div>
      )}

      {turn.query && turn.chart && <ResultChart result={turn.query.result} spec={turn.chart} />}
      {turn.query && <ResultTable result={turn.query.result} />}
      {turn.query && (
        <details className="sql">
          <summary>SQL</summary>
          <pre>
            <code>{turn.query.sql}</code>
          </pre>
        </details>
      )}

      {turn.meta && (
        <footer className="meta">
          {turn.meta.model} · {turn.meta.steps} model call{turn.meta.steps === 1 ? "" : "s"} ·{" "}
          {(turn.meta.durationMs / 1000).toFixed(1)}s ·{" "}
          {(turn.meta.inputTokens + turn.meta.outputTokens).toLocaleString("en-US")} tokens
        </footer>
      )}
    </article>
  );
}

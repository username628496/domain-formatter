"use client";
import { ReactNode } from "react";
import CopyButton from "./CopyButton";

interface Props {
  title: string;
  badge: string;
  count?: number;
  countLabel?: string;
  outputValue?: string;
  onGenerate: () => void;
  onClear: () => void;
  toolbar?: ReactNode;
  children: ReactNode;
}

export default function PageShell({ title, badge, count, countLabel = "items", outputValue, onGenerate, onClear, toolbar, children }: Props) {
  return (
    <div style={{ display: "flex", flexDirection: "column", flex: 1, overflow: "hidden" }}>
      {/* Header */}
      <div style={{
        height: 48,
        padding: "0 20px",
        borderBottom: "1px solid var(--border)",
        background: "var(--surface)",
        display: "flex",
        alignItems: "center",
        gap: 10,
        flexShrink: 0,
      }}>
        <span style={{ fontSize: 13, fontWeight: 600, color: "var(--text)" }}>{title}</span>
        <span style={{
          fontSize: 11, fontFamily: "monospace",
          background: "var(--accent-muted)", color: "var(--accent)",
          padding: "2px 8px", borderRadius: 4,
          border: "1px solid rgba(47,129,247,0.25)",
        }}>{badge}</span>
      </div>

      {/* Toolbar — tất cả controls bên phải */}
      <div style={{
        height: 44,
        padding: "0 14px",
        borderBottom: "1px solid var(--border)",
        background: "var(--surface)",
        display: "flex",
        alignItems: "center",
        flexShrink: 0,
      }}>
        {/* Spacer */}
        <div style={{ flex: 1 }} />

        {/* Tool-specific controls */}
        {toolbar && (
          <div style={{ display: "flex", alignItems: "center", gap: 8, marginRight: 10 }}>
            {toolbar}
          </div>
        )}

        {/* Divider */}
        {toolbar && <div style={{ width: 1, height: 18, background: "var(--border)", marginRight: 10 }} />}

        {/* Action buttons */}
        <div style={{ display: "flex", alignItems: "center", gap: 6 }}>
          {count !== undefined && (
            <span style={{ fontSize: 12, color: "var(--muted)", paddingRight: 4 }}>
              {count}
              <span style={{ color: "var(--border2)", marginLeft: 4 }}>{countLabel}</span>
            </span>
          )}
          {outputValue !== undefined && <CopyButton text={outputValue} />}
          <button
            onClick={onClear}
            style={{
              fontSize: 12, padding: "0 12px", height: 28,
              background: "transparent", color: "var(--subtle)",
              border: "1px solid var(--border)", borderRadius: 6,
              cursor: "pointer", fontFamily: "inherit", transition: "all 0.1s",
            }}
            onMouseEnter={e => {
              (e.currentTarget as HTMLButtonElement).style.borderColor = "var(--border2)";
              (e.currentTarget as HTMLButtonElement).style.color = "var(--text)";
            }}
            onMouseLeave={e => {
              (e.currentTarget as HTMLButtonElement).style.borderColor = "var(--border)";
              (e.currentTarget as HTMLButtonElement).style.color = "var(--subtle)";
            }}
          >Clear</button>
          <button
            onClick={onGenerate}
            style={{
              fontSize: 12, padding: "0 14px", height: 28,
              background: "var(--accent)", color: "#fff",
              border: "none", borderRadius: 6,
              cursor: "pointer", fontFamily: "inherit", fontWeight: 500,
              transition: "background 0.1s",
              display: "flex", alignItems: "center", gap: 5,
            }}
            onMouseEnter={e => { (e.currentTarget as HTMLButtonElement).style.background = "var(--accent-hover)"; }}
            onMouseLeave={e => { (e.currentTarget as HTMLButtonElement).style.background = "var(--accent)"; }}
          >
            Go
            <svg width="10" height="10" viewBox="0 0 12 12" fill="none" stroke="currentColor" strokeWidth="2">
              <path d="M2 6h8M6 2l4 4-4 4"/>
            </svg>
          </button>
        </div>
      </div>

      {/* Panels */}
      <div style={{ flex: 1, display: "flex", overflow: "hidden" }}>
        {children}
      </div>
    </div>
  );
}

"use client";
import { useState } from "react";

export default function CopyButton({ text }: { text: string }) {
  const [copied, setCopied] = useState(false);
  const handleCopy = async () => {
    if (!text) return;
    await navigator.clipboard.writeText(text);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };
  return (
    <button
      onClick={handleCopy}
      title="Copy output"
      style={{
        display: "flex", alignItems: "center", gap: 5,
        fontSize: 12, padding: "0 10px", height: 28,
        background: copied ? "var(--success-muted)" : "transparent",
        color: copied ? "var(--success)" : "var(--subtle)",
        border: `1px solid ${copied ? "rgba(63,185,80,0.4)" : "var(--border)"}`,
        borderRadius: 6, cursor: "pointer", transition: "all 0.15s",
        fontFamily: "inherit",
      }}
      onMouseEnter={e => {
        if (!copied) {
          (e.currentTarget as HTMLButtonElement).style.borderColor = "var(--border2)";
          (e.currentTarget as HTMLButtonElement).style.color = "var(--text)";
        }
      }}
      onMouseLeave={e => {
        if (!copied) {
          (e.currentTarget as HTMLButtonElement).style.borderColor = "var(--border)";
          (e.currentTarget as HTMLButtonElement).style.color = "var(--subtle)";
        }
      }}
    >
      {copied ? (
        <>
          <svg width="11" height="11" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="2.2">
            <path d="M2 8l4 4 8-8"/>
          </svg>
          Copied
        </>
      ) : (
        <>
          <svg width="11" height="11" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
            <rect x="5" y="5" width="9" height="9" rx="1.5"/>
            <path d="M11 5V3.5A1.5 1.5 0 009.5 2h-6A1.5 1.5 0 002 3.5v6A1.5 1.5 0 003.5 11H5"/>
          </svg>
          Copy
        </>
      )}
    </button>
  );
}

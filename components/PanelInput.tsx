"use client";

// ── Syntax highlighter (VSCode Dark+ palette) ──────────────────────────────

function esc(s: string): string {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

function highlightLine(raw: string): string {
  const line = raw;
  if (!line.trim()) return "";

  // "key": "value",   or   "key":"value"
  const kv = line.match(/^"(.*?)"(\s*:\s*)"(.*?)"(,?)$/);
  if (kv) {
    return (
      `<span style="color:#858585">"</span>` +
      `<span style="color:#9cdcfe">${esc(kv[1])}</span>` +
      `<span style="color:#858585">"${esc(kv[2])}"</span>` +
      `<span style="color:#ce9178">${esc(kv[3])}</span>` +
      `<span style="color:#858585">"${kv[4]}</span>`
    );
  }

  // 'value',
  const sq = line.match(/^'(.*?)'(,?)$/);
  if (sq) {
    return (
      `<span style="color:#ce9178">'${esc(sq[1])}'</span>` +
      `<span style="color:#858585">${sq[2]}</span>`
    );
  }

  // "value",
  const dq = line.match(/^"(.*?)"(,?)$/);
  if (dq) {
    return (
      `<span style="color:#ce9178">"${esc(dq[1])}"</span>` +
      `<span style="color:#858585">${dq[2]}</span>`
    );
  }

  // https:// URL
  if (/^https?:\/\//.test(line)) {
    return `<span style="color:#79b8ff">${esc(line)}</span>`;
  }

  // plain domain
  return `<span style="color:#7ee787">${esc(line)}</span>`;
}

// ── Code output panel with line numbers ────────────────────────────────────

function CodeOutput({ text }: { text: string }) {
  const lines = text ? text.split("\n") : [];

  if (!lines.length || !text.trim()) {
    return (
      <div style={{
        flex: 1, background: "#060d14",
        display: "flex", alignItems: "center", justifyContent: "center",
      }}>
        <span style={{ color: "#2a3244", fontSize: 12, fontFamily: "monospace" }}>— empty —</span>
      </div>
    );
  }

  const highlighted = lines.map(highlightLine).join("\n");

  return (
    <div style={{ flex: 1, display: "flex", overflow: "auto", background: "#060d14" }}>
      {/* Gutter */}
      <div style={{
        paddingTop: 14, paddingBottom: 14,
        minWidth: 48, flexShrink: 0,
        background: "#04090f",
        borderRight: "1px solid #1a2030",
        userSelect: "none",
      }}>
        {lines.map((_, i) => (
          <div key={i} style={{
            padding: "0 14px 0 8px",
            textAlign: "right",
            fontSize: 12, lineHeight: "1.75",
            color: "#2e3b52",
            fontFamily: "ui-monospace, monospace",
          }}>{i + 1}</div>
        ))}
      </div>
      {/* Code */}
      <pre
        style={{
          flex: 1, margin: 0,
          padding: "14px 20px",
          fontSize: 13, lineHeight: "1.75",
          fontFamily: "ui-monospace, SFMono-Regular, 'SF Mono', Menlo, Consolas, monospace",
          whiteSpace: "pre",
          background: "transparent",
          color: "#d4d4d4",
          overflow: "visible",
        }}
        dangerouslySetInnerHTML={{ __html: highlighted }}
      />
    </div>
  );
}

// ── Main component ─────────────────────────────────────────────────────────

interface Props {
  label: string;
  value: string;
  onChange?: (v: string) => void;
  readOnly?: boolean;
  placeholder?: string;
}

export default function Panel({ label, value, onChange, readOnly, placeholder }: Props) {
  return (
    <div style={{
      flex: 1, display: "flex", flexDirection: "column",
      borderRight: "1px solid var(--border)", overflow: "hidden",
    }}>
      {/* Panel header */}
      <div style={{
        padding: "0 14px", height: 34,
        borderBottom: "1px solid var(--border)",
        background: readOnly ? "#04090f" : "var(--surface2)",
        display: "flex", alignItems: "center",
        flexShrink: 0,
      }}>
        <span style={{
          fontSize: 10,
          color: readOnly ? "#3d5a80" : "var(--muted)",
          fontFamily: "monospace", textTransform: "uppercase",
          letterSpacing: "0.1em", fontWeight: 600,
        }}>
          {label}
        </span>
      </div>

      {readOnly ? (
        <CodeOutput text={value} />
      ) : (
        <textarea
          value={value}
          onChange={e => onChange?.(e.target.value)}
          placeholder={placeholder}
          spellCheck={false}
          style={{
            flex: 1,
            background: "var(--surface)",
            border: "none", outline: "none",
            padding: "14px 16px",
            fontSize: 13, lineHeight: 1.75,
            color: "var(--text)",
            resize: "none",
            fontFamily: "ui-monospace, SFMono-Regular, 'SF Mono', Menlo, Consolas, monospace",
            minHeight: 0,
            caretColor: "var(--accent)",
          }}
        />
      )}
    </div>
  );
}

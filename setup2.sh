#!/bin/bash
# Chạy trong thư mục domain-formatter

# globals.css
cat > app/globals.css << 'EOF'
@import "tailwindcss";

:root {
  --bg: #0d1117;
  --surface: #161b22;
  --surface2: #21262d;
  --surface3: #30363d;
  --border: #30363d;
  --border2: #484f58;
  --text: #e6edf3;
  --muted: #7d8590;
  --subtle: #8b949e;
  --accent: #2f81f7;
  --accent-hover: #388bfd;
  --accent-muted: #1f3a6e;
  --success: #3fb950;
  --success-muted: #1a3726;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  background: var(--bg);
  color: var(--text);
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Noto Sans", Helvetica, Arial, sans-serif;
  font-size: 14px;
  line-height: 1.5;
}

textarea {
  font-family: ui-monospace, SFMono-Regular, "SF Mono", Menlo, Consolas, "Liberation Mono", monospace;
}

::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: var(--surface3); border-radius: 3px; }
::-webkit-scrollbar-thumb:hover { background: var(--border2); }

select {
  background: var(--surface2);
  border: 1px solid var(--border);
  border-radius: 6px;
  padding: 5px 10px;
  font-size: 12px;
  color: var(--text);
  outline: none;
  cursor: pointer;
  transition: border-color 0.15s;
}
select:hover { border-color: var(--border2); }
select:focus { border-color: var(--accent); }
EOF

# app/layout.tsx
cat > app/layout.tsx << 'EOF'
import type { Metadata } from "next";
import "./globals.css";
import Sidebar from "@/components/Sidebar";

export const metadata: Metadata = {
  title: "DomainKit",
  description: "Domain Format Generator",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="vi">
      <body>
        <div style={{ display: "flex", minHeight: "100vh" }}>
          <Sidebar />
          <main style={{ flex: 1, display: "flex", flexDirection: "column", overflow: "hidden" }}>
            {children}
          </main>
        </div>
      </body>
    </html>
  );
}
EOF

# app/page.tsx
cat > app/page.tsx << 'EOF'
import { redirect } from "next/navigation";
export default function Home() { redirect("/format1"); }
EOF

# components/Sidebar.tsx
cat > components/Sidebar.tsx << 'EOF'
"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";

const nav = [
  {
    href: "/format1",
    label: "Redirect Mapping",
    tag: "F1",
    desc: "domain → target url",
    icon: (
      <svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
        <path d="M1 8h10M7 4l4 4-4 4"/>
        <path d="M13 4v8" strokeDasharray="2 1.5"/>
      </svg>
    ),
  },
  {
    href: "/format2",
    label: "IP Mapping",
    tag: "F2",
    desc: "ip → domain",
    icon: (
      <svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
        <rect x="1" y="4" width="14" height="8" rx="1.5"/>
        <path d="M5 8h6M8 6v4"/>
      </svg>
    ),
  },
  {
    href: "/format3",
    label: "Domain List",
    tag: "F3",
    desc: "list với quote",
    icon: (
      <svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
        <path d="M2 4h12M2 8h8M2 12h5"/>
      </svg>
    ),
  },
  {
    href: "/format4",
    label: "URL Transform",
    tag: "F4",
    desc: "thêm / xóa prefix",
    icon: (
      <svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
        <path d="M3 8h10M10 5l3 3-3 3M6 5L3 8l3 3"/>
      </svg>
    ),
  },
];

export default function Sidebar() {
  const pathname = usePathname();
  return (
    <aside style={{
      width: 232,
      minHeight: "100vh",
      background: "var(--surface)",
      borderRight: "1px solid var(--border)",
      display: "flex",
      flexDirection: "column",
      flexShrink: 0,
    }}>
      <div style={{ padding: "16px 16px 14px", borderBottom: "1px solid var(--border)" }}>
        <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
          <div style={{
            width: 24, height: 24, background: "var(--accent)", borderRadius: 6,
            display: "flex", alignItems: "center", justifyContent: "center",
          }}>
            <svg width="13" height="13" viewBox="0 0 16 16" fill="white">
              <path d="M2 3h5v5H2zM9 3h5v5H9zM2 9h5v5H2zM9 12l2 2 4-4"/>
            </svg>
          </div>
          <span style={{ fontWeight: 600, fontSize: 14, color: "var(--text)" }}>DomainKit</span>
        </div>
      </div>

      <nav style={{ padding: "8px 0", flex: 1 }}>
        <div style={{ padding: "8px 16px 4px", fontSize: 11, color: "var(--muted)", fontWeight: 600, textTransform: "uppercase", letterSpacing: "0.08em" }}>
          Tools
        </div>
        {nav.map((item) => {
          const active = pathname === item.href;
          return (
            <Link key={item.href} href={item.href} style={{ textDecoration: "none" }}>
              <div style={{
                display: "flex",
                alignItems: "center",
                gap: 10,
                padding: "7px 12px 7px 16px",
                margin: "1px 8px",
                borderRadius: 6,
                background: active ? "var(--surface2)" : "transparent",
                color: active ? "var(--text)" : "var(--subtle)",
                cursor: "pointer",
                transition: "all 0.1s",
                border: active ? "1px solid var(--border)" : "1px solid transparent",
              }}
              onMouseEnter={e => { if (!active) (e.currentTarget as HTMLDivElement).style.background = "var(--surface2)"; }}
              onMouseLeave={e => { if (!active) (e.currentTarget as HTMLDivElement).style.background = "transparent"; }}
              >
                <span style={{ color: active ? "var(--accent)" : "var(--muted)", flexShrink: 0 }}>{item.icon}</span>
                <div style={{ flex: 1, minWidth: 0 }}>
                  <div style={{ fontSize: 13, fontWeight: active ? 500 : 400, color: active ? "var(--text)" : "var(--subtle)" }}>
                    {item.label}
                  </div>
                </div>
                <span style={{
                  fontSize: 10, fontFamily: "monospace",
                  background: active ? "var(--accent-muted)" : "var(--surface3)",
                  color: active ? "var(--accent)" : "var(--muted)",
                  padding: "1px 6px", borderRadius: 4, flexShrink: 0,
                  border: active ? "1px solid var(--accent-muted)" : "1px solid transparent",
                }}>{item.tag}</span>
              </div>
            </Link>
          );
        })}
      </nav>

      <div style={{ padding: "12px 16px", borderTop: "1px solid var(--border)" }}>
        <div style={{ fontSize: 11, color: "var(--muted)" }}>v1.0.0</div>
      </div>
    </aside>
  );
}
EOF

# components/CopyButton.tsx
cat > components/CopyButton.tsx << 'EOF'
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
    <button onClick={handleCopy} style={{
      display: "flex", alignItems: "center", gap: 5,
      fontSize: 12, padding: "4px 10px",
      background: copied ? "var(--success-muted)" : "var(--surface2)",
      color: copied ? "var(--success)" : "var(--subtle)",
      border: `1px solid ${copied ? "var(--success-muted)" : "var(--border)"}`,
      borderRadius: 6, cursor: "pointer", transition: "all 0.15s",
      fontFamily: "inherit",
    }}>
      {copied ? (
        <>
          <svg width="12" height="12" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="2">
            <path d="M2 8l4 4 8-8"/>
          </svg>
          Copied
        </>
      ) : (
        <>
          <svg width="12" height="12" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
            <rect x="5" y="5" width="9" height="9" rx="1.5"/>
            <path d="M11 5V3.5A1.5 1.5 0 009.5 2h-6A1.5 1.5 0 002 3.5v6A1.5 1.5 0 003.5 11H5"/>
          </svg>
          Copy
        </>
      )}
    </button>
  );
}
EOF

# components/PageShell.tsx
cat > components/PageShell.tsx << 'EOF'
"use client";
import { ReactNode } from "react";

interface Props {
  title: string;
  desc: string;
  badge: string;
  count?: number;
  countLabel?: string;
  onGenerate: () => void;
  onClear: () => void;
  toolbar?: ReactNode;
  children: ReactNode;
}

export default function PageShell({ title, desc, badge, count, countLabel = "items", onGenerate, onClear, toolbar, children }: Props) {
  return (
    <div style={{ display: "flex", flexDirection: "column", flex: 1, overflow: "hidden" }}>
      {/* Header */}
      <div style={{
        padding: "12px 20px", borderBottom: "1px solid var(--border)",
        background: "var(--surface)", display: "flex", alignItems: "center", gap: 10,
        flexShrink: 0,
      }}>
        <span style={{ fontSize: 14, fontWeight: 600, color: "var(--text)" }}>{title}</span>
        <span style={{ fontSize: 12, color: "var(--muted)" }}>{desc}</span>
        <span style={{
          marginLeft: "auto", fontSize: 11, fontFamily: "monospace",
          background: "var(--accent-muted)", color: "var(--accent)",
          padding: "2px 8px", borderRadius: 4, border: "1px solid var(--accent-muted)",
        }}>{badge}</span>
      </div>

      {/* Toolbar */}
      {toolbar && (
        <div style={{
          padding: "8px 20px", borderBottom: "1px solid var(--border)",
          background: "var(--surface)", display: "flex", alignItems: "center", gap: 10,
          flexWrap: "wrap", flexShrink: 0,
        }}>
          {toolbar}
        </div>
      )}

      {/* Panels */}
      <div style={{ flex: 1, display: "flex", gap: 0, overflow: "hidden" }}>
        {children}
      </div>

      {/* Footer */}
      <div style={{
        padding: "7px 20px", borderTop: "1px solid var(--border)",
        background: "var(--surface)", display: "flex", alignItems: "center", gap: 12,
        flexShrink: 0,
      }}>
        {count !== undefined && (
          <span style={{ fontSize: 11, color: "var(--muted)", fontFamily: "monospace" }}>
            {countLabel}: <span style={{ color: "var(--text)" }}>{count}</span>
          </span>
        )}
        <div style={{ marginLeft: "auto", display: "flex", gap: 8 }}>
          <button onClick={onClear} style={{
            fontSize: 12, padding: "5px 12px",
            background: "transparent", color: "var(--subtle)",
            border: "1px solid var(--border)", borderRadius: 6,
            cursor: "pointer", fontFamily: "inherit", transition: "all 0.1s",
          }}>Clear</button>
          <button onClick={onGenerate} style={{
            fontSize: 12, padding: "5px 14px",
            background: "var(--accent)", color: "#fff",
            border: "1px solid var(--accent)", borderRadius: 6,
            cursor: "pointer", fontFamily: "inherit", fontWeight: 500,
            transition: "opacity 0.1s",
          }}>Generate</button>
        </div>
      </div>
    </div>
  );
}
EOF

# components/PanelInput.tsx
cat > components/PanelInput.tsx << 'EOF'
"use client";
import CopyButton from "./CopyButton";

interface Props {
  label: string;
  value: string;
  onChange?: (v: string) => void;
  readOnly?: boolean;
  placeholder?: string;
  hint?: string;
}

export default function Panel({ label, value, onChange, readOnly, placeholder, hint }: Props) {
  return (
    <div style={{
      flex: 1, display: "flex", flexDirection: "column",
      borderRight: "1px solid var(--border)", overflow: "hidden",
    }}>
      <div style={{
        padding: "7px 14px", borderBottom: "1px solid var(--border)",
        background: "var(--surface2)", display: "flex", alignItems: "center", gap: 8,
        flexShrink: 0,
      }}>
        <span style={{ fontSize: 11, color: "var(--muted)", fontFamily: "monospace", textTransform: "uppercase", letterSpacing: "0.08em", flex: 1 }}>
          {label}
        </span>
        {hint && <span style={{ fontSize: 11, color: "var(--muted)" }}>{hint}</span>}
        {readOnly && <CopyButton text={value} />}
      </div>
      <textarea
        readOnly={readOnly}
        value={value}
        onChange={e => onChange?.(e.target.value)}
        placeholder={placeholder}
        style={{
          flex: 1, background: readOnly ? "var(--bg)" : "var(--surface)",
          border: "none", outline: "none", padding: "12px 14px",
          fontSize: 12.5, color: readOnly ? "#79c0ff" : "var(--text)",
          resize: "none", lineHeight: 1.7,
          fontFamily: "ui-monospace, SFMono-Regular, 'SF Mono', Menlo, Consolas, monospace",
          minHeight: 0,
        }}
      />
    </div>
  );
}
EOF

# app/format1/page.tsx
cat > app/format1/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function parse(input: string, appendPath: boolean): string {
  const output: string[] = [];
  const blocks = input.trim().split(/\n\s*\n/);
  for (const block of blocks) {
    const trimmed = block.trim();
    if (!trimmed) continue;
    const match = trimmed.match(/^"([\s\S]+?)"\s+(\S+)$/);
    if (!match) continue;
    const domains = match[1].split("\n").map(d => d.trim()).filter(Boolean);
    let target = match[2].trim();
    if (!target.startsWith("http")) target = "https://" + target;
    target = target.replace(/\/+$/, "");
    if (appendPath) target = target + "/$1";
    for (const domain of domains) {
      output.push(`"${domain}": "${target}",`);
    }
  }
  return output.join("\n");
}

const PLACEHOLDER = `"gmnc.la
gmnc.krd" eudes.org.mx

"keovip.baby
chookyrecords.io" gposanmarino.com.mx

"v7mcn.com
v7mcn.net
retropawz.io" ultraled.com.mx`;

export default function Format1() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [appendPath, setAppendPath] = useState(true);

  const generate = () => setOutput(parse(input, appendPath));
  const clear = () => { setInput(""); setOutput(""); };
  const count = output ? output.split("\n").filter(Boolean).length : 0;

  const toolbar = (
    <>
      <span style={{ fontSize: 12, color: "var(--muted)", marginRight: 4 }}>Redirect type</span>
      <div style={{ display: "flex", background: "var(--surface2)", border: "1px solid var(--border)", borderRadius: 6, overflow: "hidden" }}>
        <button
          onClick={() => setAppendPath(true)}
          style={{
            padding: "4px 12px", fontSize: 12, border: "none", cursor: "pointer",
            background: appendPath ? "var(--surface3)" : "transparent",
            color: appendPath ? "var(--text)" : "var(--muted)",
            fontFamily: "monospace", transition: "all 0.1s",
            borderRight: "1px solid var(--border)",
          }}
        >with /$1</button>
        <button
          onClick={() => setAppendPath(false)}
          style={{
            padding: "4px 12px", fontSize: 12, border: "none", cursor: "pointer",
            background: !appendPath ? "var(--surface3)" : "transparent",
            color: !appendPath ? "var(--text)" : "var(--muted)",
            fontFamily: "monospace", transition: "all 0.1s",
          }}
        >without /$1</button>
      </div>
      <span style={{ fontSize: 11, color: "var(--muted)", marginLeft: 8 }}>
        {appendPath ? "→ chuyển hướng kèm path gốc" : "→ chuyển hướng về trang chủ"}
      </span>
    </>
  );

  return (
    <PageShell
      title="Redirect Mapping"
      desc="Tạo cặp &quot;domain&quot;: &quot;target_url&quot;"
      badge="Format 1"
      count={count}
      countLabel="domains"
      onGenerate={generate}
      onClear={clear}
      toolbar={toolbar}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={PLACEHOLDER}
        hint={`cú pháp: "domain1\\ndomain2" target`}
      />
      <Panel
        label="Output — Python dict"
        value={output}
        readOnly
      />
    </PageShell>
  );
}
EOF

# app/format2/page.tsx
cat > app/format2/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function parse(input: string): string {
  return input.split("\n").map(l => l.trim()).filter(Boolean).map(line => {
    const parts = line.split(/\s+/);
    if (parts.length < 2) return "";
    return `"${parts[0]}":"${parts[1]}"`;
  }).filter(Boolean).join("\n");
}

export default function Format2() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");

  const generate = () => setOutput(parse(input));
  const clear = () => { setInput(""); setOutput(""); };
  const count = output ? output.split("\n").filter(Boolean).length : 0;

  return (
    <PageShell
      title="IP Mapping"
      desc='Tạo cặp "ip":"domain"'
      badge="Format 2"
      count={count}
      countLabel="pairs"
      onGenerate={generate}
      onClear={clear}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"175.41.132.243 freakmails.uk.com\n175.41.132.243 9qhtsul.uk.com\n13.251.70.173 aquaoin.io"}
        hint="ip space domain — mỗi dòng 1 cặp"
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}
EOF

# app/format3/page.tsx
cat > app/format3/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function parse(input: string, quote: string, comma: boolean): string {
  return input.split("\n").map(l => l.trim()).filter(Boolean)
    .map(d => `${quote}${d}${quote}${comma ? "," : ""}`)
    .join("\n");
}

export default function Format3() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [quote, setQuote] = useState("'");
  const [comma, setComma] = useState(true);

  const generate = () => setOutput(parse(input, quote, comma));
  const clear = () => { setInput(""); setOutput(""); };
  const count = output ? output.split("\n").filter(Boolean).length : 0;

  const toolbar = (
    <>
      <span style={{ fontSize: 12, color: "var(--muted)" }}>Quote</span>
      <select value={quote} onChange={e => setQuote(e.target.value)} style={{ fontSize: 12 }}>
        <option value="'">Single  '</option>
        <option value='"'>Double  "</option>
      </select>
      <div style={{ width: 1, height: 20, background: "var(--border)", margin: "0 4px" }} />
      <span style={{ fontSize: 12, color: "var(--muted)" }}>Trailing comma</span>
      <select value={comma ? "yes" : "no"} onChange={e => setComma(e.target.value === "yes")} style={{ fontSize: 12 }}>
        <option value="yes">Có</option>
        <option value="no">Không</option>
      </select>
    </>
  );

  return (
    <PageShell
      title="Domain List"
      desc="Tạo list domain có quote"
      badge="Format 3"
      count={count}
      countLabel="domains"
      onGenerate={generate}
      onClear={clear}
      toolbar={toolbar}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"fundforhoosierexcellence.org\neathanasushi.com\n12by12.net\npragmaticonca.com"}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}
EOF

# app/format4/page.tsx
cat > app/format4/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function transform(input: string, mode: "remove" | "add", https: boolean, http: boolean, slash: boolean): string {
  return input.split("\n").map(l => l.trim()).filter(Boolean).map(u => {
    if (mode === "remove") {
      if (https) u = u.replace(/^https:\/\//i, "");
      if (http) u = u.replace(/^http:\/\//i, "");
      if (slash) u = u.replace(/\/$/, "");
    } else {
      if (https && !u.startsWith("http")) u = "https://" + u;
      if (slash && !u.endsWith("/")) u = u + "/";
    }
    return u;
  }).join("\n");
}

export default function Format4() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [mode, setMode] = useState<"remove" | "add">("remove");
  const [https, setHttps] = useState(true);
  const [http, setHttp] = useState(true);
  const [slash, setSlash] = useState(true);

  const generate = () => setOutput(transform(input, mode, https, http, slash));
  const clear = () => { setInput(""); setOutput(""); };
  const count = output ? output.split("\n").filter(Boolean).length : 0;

  const Check = ({ label, checked, onChange }: { label: string; checked: boolean; onChange: (v: boolean) => void }) => (
    <label style={{ display: "flex", alignItems: "center", gap: 6, cursor: "pointer", fontSize: 12, color: "var(--text)" }}>
      <input
        type="checkbox"
        checked={checked}
        onChange={e => onChange(e.target.checked)}
        style={{ accentColor: "var(--accent)", width: 13, height: 13, cursor: "pointer" }}
      />
      <code style={{ fontSize: 12, color: checked ? "var(--text)" : "var(--muted)" }}>{label}</code>
    </label>
  );

  const toolbar = (
    <>
      <span style={{ fontSize: 12, color: "var(--muted)" }}>Mode</span>
      <div style={{ display: "flex", background: "var(--surface2)", border: "1px solid var(--border)", borderRadius: 6, overflow: "hidden" }}>
        {(["remove", "add"] as const).map(m => (
          <button key={m} onClick={() => setMode(m)} style={{
            padding: "4px 12px", fontSize: 12, border: "none", cursor: "pointer",
            background: mode === m ? "var(--surface3)" : "transparent",
            color: mode === m ? "var(--text)" : "var(--muted)",
            fontFamily: "inherit", transition: "all 0.1s",
            borderRight: m === "remove" ? "1px solid var(--border)" : "none",
          }}>{m === "remove" ? "Xóa" : "Thêm"}</button>
        ))}
      </div>
      <div style={{ width: 1, height: 20, background: "var(--border)", margin: "0 4px" }} />
      <Check label="https://" checked={https} onChange={setHttps} />
      <Check label="http://" checked={http} onChange={setHttp} />
      <Check label="/ (trailing)" checked={slash} onChange={setSlash} />
    </>
  );

  return (
    <PageShell
      title="URL Transform"
      desc="Thêm / xóa prefix và suffix"
      badge="Format 4"
      count={count}
      countLabel="lines"
      onGenerate={generate}
      onClear={clear}
      toolbar={toolbar}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"https://domain.com/\nhttp://example.net/\ndomain.org"}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}
EOF

echo ""
echo "✅ Done! Chạy: npm run dev"

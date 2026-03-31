"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function Check({ label, checked, onChange }: { label: string; checked: boolean; onChange: (v: boolean) => void }) {
  return (
    <label style={{ display: "flex", alignItems: "center", gap: 7, cursor: "pointer", userSelect: "none" }}>
      <div
        role="checkbox"
        aria-checked={checked}
        tabIndex={0}
        onClick={() => onChange(!checked)}
        onKeyDown={e => e.key === " " && onChange(!checked)}
        style={{
          width: 15, height: 15, flexShrink: 0,
          borderRadius: 4,
          border: `1.5px solid ${checked ? "var(--accent)" : "var(--border2)"}`,
          background: checked ? "var(--accent)" : "transparent",
          display: "flex", alignItems: "center", justifyContent: "center",
          transition: "all 0.15s",
        }}
      >
        {checked && (
          <svg width="9" height="7" viewBox="0 0 9 7" fill="none" stroke="white" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round">
            <path d="M1 3.5L3.5 6 8 1"/>
          </svg>
        )}
      </div>
      <code style={{ fontSize: 12, color: checked ? "var(--text)" : "var(--muted)", transition: "color 0.15s" }}>{label}</code>
    </label>
  );
}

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

const modeSeg = [
  { value: "remove" as const, label: "Remove" },
  { value: "add" as const, label: "Add" },
];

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

  const toolbar = (
    <>
      <div style={{ display: "flex", background: "var(--bg)", border: "1px solid var(--border)", borderRadius: 8, padding: 3, gap: 2 }}>
        {modeSeg.map(({ value, label }) => {
          const active = mode === value;
          return (
            <button
              key={value}
              onClick={() => setMode(value)}
              style={{
                padding: "3px 14px", height: 24, fontSize: 12,
                border: "none", cursor: "pointer", borderRadius: 6,
                background: active ? "var(--surface)" : "transparent",
                color: active ? "var(--text)" : "var(--muted)",
                fontFamily: "inherit", fontWeight: active ? 500 : 400,
                transition: "all 0.15s",
                boxShadow: active ? "0 1px 3px rgba(0,0,0,0.5), 0 0 0 1px var(--border)" : "none",
              }}
            >{label}</button>
          );
        })}
      </div>
      <div style={{ width: 1, height: 18, background: "var(--border)" }} />
      <Check label="https://" checked={https} onChange={setHttps} />
      <Check label="http://" checked={http} onChange={setHttp} />
      <Check label="/ (trailing)" checked={slash} onChange={setSlash} />
    </>
  );

  return (
    <PageShell
      title="https//"
      badge="Format 4"
      count={count}
      countLabel="lines"
      outputValue={output}
      onGenerate={generate}
      onClear={clear}
      toolbar={toolbar}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"https://shop-a.com/\nhttp://brand-x.net/\nold-site.vn\nmyblog.com/"}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}

"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function parse(input: string, quote: string, comma: boolean): string {
  return input.split("\n").map(l => l.trim()).filter(Boolean)
    .map(d => `${quote}${d}${quote}${comma ? "," : ""}`)
    .join("\n");
}

const seg = [
  { value: "yes", label: "Comma" },
  { value: "no", label: "No comma" },
];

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
      <select value={quote} onChange={e => setQuote(e.target.value)}>
        <option value="'">Single &apos;</option>
        <option value='"'>Double &quot;</option>
      </select>
      <div style={{ width: 1, height: 18, background: "var(--border)" }} />
      <div style={{ display: "flex", background: "var(--bg)", border: "1px solid var(--border)", borderRadius: 8, padding: 3, gap: 2 }}>
        {seg.map(({ value, label }) => {
          const active = (value === "yes") === comma;
          return (
            <button
              key={value}
              onClick={() => setComma(value === "yes")}
              style={{
                padding: "3px 12px", height: 24, fontSize: 12,
                border: "none", cursor: "pointer", borderRadius: 6,
                background: active ? "var(--surface)" : "transparent",
                color: active ? "var(--text)" : "var(--muted)",
                fontFamily: "inherit", fontWeight: active ? 500 : 400,
                transition: "all 0.15s",
                boxShadow: active ? "0 1px 3px rgba(0,0,0,0.5), 0 0 0 1px var(--border)" : "none",
                whiteSpace: "nowrap",
              }}
            >{label}</button>
          );
        })}
      </div>
    </>
  );

  return (
    <PageShell
      title="xoardr.py"
      badge="Format 3"
      count={count}
      countLabel="domains"
      outputValue={output}
      onGenerate={generate}
      onClear={clear}
      toolbar={toolbar}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"shop-a.com\nshop-b.net\nbrand-x.io\nbrand-x.vn\nmyblog.com\nold-site.org"}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}

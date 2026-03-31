"use client";
import { useState } from "react";
import PageShell from "@/components/PageShell";
import Panel from "@/components/PanelInput";

function parseWithPath(input: string): string {
  const blocks: string[][] = [];
  let current: string[] = [];
  const lines = input.split("\n");
  let inBlock = false;
  let blockDomains: string[] = [];

  const flushBlock = (domains: string[], target: string) => {
    if (!domains.length) return;
    let t = target.trim();
    if (!t.startsWith("http")) t = "https://" + t;
    t = t.replace(/\/+$/, "") + "/$1";
    const group = domains.filter(Boolean).map(d => `"${d}": "${t}",`);
    if (group.length) blocks.push(group);
  };

  for (const line of lines) {
    const trimmed = line.trim();
    if (!trimmed) continue;

    if (!inBlock) {
      if (trimmed.startsWith('"')) {
        // Single-line quoted: "domain" target
        const single = trimmed.match(/^"(.+?)"[\t ]+(\S+)$/);
        if (single) {
          flushBlock([single[1].trim()], single[2]);
          continue;
        }
        // Multi-line block start
        inBlock = true;
        const firstDomain = trimmed.replace(/^"+/, "").trim();
        blockDomains = firstDomain ? [firstDomain] : [];
        continue;
      }
      // Single line no quote: domain[tab/space]target
      const parts = trimmed.split(/[\t ]+/);
      if (parts.length >= 2) {
        flushBlock([parts[0]], parts[1]);
      }
    } else {
      // Inside block — find closing "
      const closing = trimmed.match(/^(.*?)"[\t ]+(\S+)$/);
      if (closing) {
        if (closing[1].trim()) blockDomains.push(closing[1].trim());
        flushBlock(blockDomains, closing[2]);
        inBlock = false;
        blockDomains = [];
      } else {
        blockDomains.push(trimmed);
      }
    }
  }

  return blocks.map(g => g.join("\n")).join("\n\n");
}

function parseWithoutPath(input: string): string {
  const blocks: string[][] = [];
  const lines = input.split("\n");
  let inBlock = false;
  let blockTarget = "";
  let blockDomains: string[] = [];

  const flushBlock = (domains: string[], target: string) => {
    if (!domains.length) return;
    let t = target.trim();
    if (!t.startsWith("http")) t = "https://" + t;
    t = t.replace(/\/+$/, "");
    const group = domains.filter(Boolean).map(d => `"${d}": "${t}",`);
    if (group.length) blocks.push(group);
  };

  for (const line of lines) {
    const trimmed = line.trim();
    if (!trimmed) continue;

    if (!inBlock) {
      const startBlock = trimmed.match(/^(\S+)[\t ]+"(.*)$/);
      if (startBlock) {
        blockTarget = startBlock[1].trim();
        const firstDomain = startBlock[2].trim();
        if (firstDomain.endsWith('"')) {
          flushBlock([firstDomain.replace(/"+$/, "").trim()], blockTarget);
        } else {
          inBlock = true;
          blockDomains = firstDomain ? [firstDomain] : [];
        }
        continue;
      }
      // Single line: target[tab/space]domain
      const parts = trimmed.split(/[\t ]+/);
      if (parts.length >= 2) {
        flushBlock([parts[1]], parts[0]);
      }
    } else {
      if (trimmed.endsWith('"')) {
        const domain = trimmed.replace(/"+$/, "").trim();
        if (domain) blockDomains.push(domain);
        flushBlock(blockDomains, blockTarget);
        inBlock = false;
        blockDomains = [];
        blockTarget = "";
      } else {
        blockDomains.push(trimmed);
      }
    }
  }

  return blocks.map(g => g.join("\n")).join("\n\n");
}

const PLACEHOLDER_WITH = `"old-brand.com
old-brand.net"	newsite.com
"shop-vn.io
shop-vn.store
shop-vn.online"	mainshop.vn
blog-archive.net	myblog.com`;

const PLACEHOLDER_WITHOUT = `newsite.com	"old-brand.com
old-brand.net
old-brand.io"
mainshop.vn	shop-old.com
myblog.com	blog-archive.net`;

export default function Format1() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [appendPath, setAppendPath] = useState(true);

  const generate = () => {
    setOutput(appendPath ? parseWithPath(input) : parseWithoutPath(input));
  };

  const clear = () => { setInput(""); setOutput(""); };
  const count = output ? output.split("\n").filter(Boolean).length : 0;

  const toolbar = (
    <div style={{ display: "flex", background: "var(--bg)", border: "1px solid var(--border)", borderRadius: 8, padding: 3, gap: 2 }}>
      {([true, false] as const).map((val) => {
        const active = appendPath === val;
        return (
          <button
            key={String(val)}
            onClick={() => { setAppendPath(val); setInput(""); setOutput(""); }}
            style={{
              padding: "3px 14px", height: 24, fontSize: 12,
              border: "none", cursor: "pointer", borderRadius: 6,
              background: active ? "var(--surface)" : "transparent",
              color: active ? "var(--text)" : "var(--muted)",
              fontFamily: "monospace", fontWeight: active ? 500 : 400,
              transition: "all 0.15s",
              boxShadow: active ? "0 1px 3px rgba(0,0,0,0.5), 0 0 0 1px var(--border)" : "none",
              whiteSpace: "nowrap",
            }}
          >{val ? "with /$1" : "without /$1"}</button>
        );
      })}
    </div>
  );

  return (
    <PageShell
      title="rdrdomaintodomain.py"
      badge="Format 1"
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
        placeholder={appendPath ? PLACEHOLDER_WITH : PLACEHOLDER_WITHOUT}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}
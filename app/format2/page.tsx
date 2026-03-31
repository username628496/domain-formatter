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
      title="remotexoasite.sh"
      badge="Format 2"
      count={count}
      countLabel="pairs"
      outputValue={output}
      onGenerate={generate}
      onClear={clear}
    >
      <Panel
        label="Input"
        value={input}
        onChange={setInput}
        placeholder={"103.75.182.41 shop-a.com\n103.75.182.41 shop-b.net\n45.119.212.88 brand-x.io\n45.119.212.88 brand-x.vn\n103.253.145.12 myblog.com"}
      />
      <Panel label="Output" value={output} readOnly />
    </PageShell>
  );
}

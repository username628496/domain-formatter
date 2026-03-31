#!/bin/bash
# Chạy trong thư mục domain-formatter

# layout.tsx
cat > app/layout.tsx << 'EOF'
import type { Metadata } from "next";
import { Geist_Mono } from "next/font/google";
import "./globals.css";
import Sidebar from "@/components/Sidebar";

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "DomainKit",
  description: "Domain Format Generator",
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="vi">
      <body className={`${geistMono.variable} antialiased bg-[#0e0e0f] text-[#e8e8ea]`}>
        <div className="flex min-h-screen">
          <Sidebar />
          <main className="flex-1 flex flex-col">{children}</main>
        </div>
      </body>
    </html>
  );
}
EOF

# app/page.tsx
cat > app/page.tsx << 'EOF'
import { redirect } from "next/navigation";

export default function Home() {
  redirect("/format1");
}
EOF

# components/Sidebar.tsx
cat > components/Sidebar.tsx << 'EOF'
"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";

const nav = [
  { href: "/format1", label: "Redirect Mapping", tag: "F1" },
  { href: "/format2", label: "IP Mapping", tag: "F2" },
  { href: "/format3", label: "Domain List", tag: "F3" },
  { href: "/format4", label: "URL Transform", tag: "F4" },
];

export default function Sidebar() {
  const pathname = usePathname();
  return (
    <aside className="w-52 min-h-screen bg-[#161618] border-r border-[#2a2a2e] flex flex-col flex-shrink-0">
      <div className="px-5 py-6 border-b border-[#2a2a2e]">
        <div className="font-mono text-xs font-medium text-[#4ade80] tracking-widest uppercase">DomainKit</div>
        <div className="font-mono text-[11px] text-[#6b6b72] mt-1">Format Generator</div>
      </div>
      <nav className="py-3 flex-1">
        <div className="px-5 py-2 text-[10px] font-mono text-[#6b6b72] uppercase tracking-widest">Công cụ</div>
        {nav.map((item) => {
          const active = pathname === item.href;
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`flex items-center gap-2 px-5 py-2.5 text-[13px] border-l-2 transition-all ${
                active
                  ? "border-[#4ade80] bg-[#1e1e21] text-[#e8e8ea]"
                  : "border-transparent text-[#6b6b72] hover:bg-[#1e1e21] hover:text-[#e8e8ea]"
              }`}
            >
              <span className="flex-1">{item.label}</span>
              <span className="text-[10px] font-mono bg-[#1a2e1f] text-[#4ade80] px-1.5 py-0.5 rounded">
                {item.tag}
              </span>
            </Link>
          );
        })}
      </nav>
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
    await navigator.clipboard.writeText(text);
    setCopied(true);
    setTimeout(() => setCopied(false), 1500);
  };
  return (
    <button
      onClick={handleCopy}
      className="text-[11px] font-mono text-[#6b6b72] px-2 py-1 border border-[#3a3a3f] rounded hover:text-[#4ade80] hover:border-[#22c55e] transition-all"
    >
      {copied ? "Copied!" : "Copy"}
    </button>
  );
}
EOF

# app/format1/page.tsx
cat > app/format1/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import CopyButton from "@/components/CopyButton";

function parseFormat1(input: string): string {
  const output: string[] = [];
  // Split by blocks separated by blank lines
  const blocks = input.trim().split(/\n\s*\n/);
  for (const block of blocks) {
    const trimmed = block.trim();
    if (!trimmed) continue;
    // Match "domain1\ndomain2\n..." target_url
    const match = trimmed.match(/^"([\s\S]+?)"\s+(\S+)$/);
    if (match) {
      const domains = match[1].split("\n").map((d) => d.trim()).filter(Boolean);
      let target = match[2].trim();
      // auto add https:// and /$1 if missing
      if (!target.startsWith("http")) target = "https://" + target;
      if (!target.endsWith("/$1")) target = target.replace(/\/$/, "") + "/$1";
      for (const domain of domains) {
        output.push(`"${domain}": "${target}",`);
      }
    }
  }
  return output.join("\n");
}

export default function Format1() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");

  const generate = () => setOutput(parseFormat1(input));
  const domainCount = output ? output.split("\n").filter(Boolean).length : 0;

  return (
    <div className="flex flex-col flex-1">
      <div className="px-7 py-4 border-b border-[#2a2a2e] bg-[#161618] flex items-center gap-3">
        <span className="font-mono text-sm font-medium">Redirect Mapping</span>
        <span className="text-xs text-[#6b6b72]">— tạo cặp "domain": "target_url"</span>
        <span className="ml-auto text-[10px] font-mono bg-[#1a2e1f] text-[#4ade80] px-2.5 py-1 rounded border border-[#2d5a3a]">Format 1</span>
      </div>

      <div className="flex-1 p-7 grid grid-cols-2 grid-rows-[auto_1fr] gap-4">
        {/* Instructions */}
        <div className="col-span-2 bg-[#161618] border border-[#2a2a2e] rounded-md px-4 py-3 text-[12px] font-mono text-[#6b6b72]">
          Cú pháp: <span className="text-[#e8e8ea]">"domain1\ndomain2" target_url</span> — phân tách block bằng dòng trống. Target URL tự động thêm <span className="text-[#4ade80]">https://</span> và <span className="text-[#4ade80]">/$1</span> nếu thiếu.
        </div>

        {/* Input */}
        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Input</span>
            <button onClick={() => setInput("")} className="text-[11px] font-mono text-[#6b6b72] px-2 py-1 border border-[#3a3a3f] rounded hover:text-[#e8e8ea] transition-all">Clear</button>
          </div>
          <textarea
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#e8e8ea] resize-none outline-none leading-relaxed placeholder:text-[#6b6b72] min-h-[400px]"
            placeholder={`"gmnc.la\ngmnc.krd" eudes.org.mx\n\n"keovip.baby\nchookyrecords.io" gposanmarino.com.mx`}
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />
        </div>

        {/* Output */}
        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center gap-2">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Output</span>
            <CopyButton text={output} />
          </div>
          <textarea
            readOnly
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#86efac] resize-none outline-none leading-relaxed min-h-[400px]"
            value={output}
          />
        </div>
      </div>

      <div className="px-7 py-2 border-t border-[#2a2a2e] bg-[#161618] flex gap-4 items-center">
        <span className="text-[11px] font-mono text-[#6b6b72]">Domains: <span className="text-[#4ade80]">{domainCount}</span></span>
        <button onClick={generate} className="ml-auto bg-[#4ade80] text-[#0e0e0f] text-xs font-mono font-medium px-5 py-2 rounded hover:opacity-85 active:scale-95 transition-all">Generate →</button>
      </div>
    </div>
  );
}
EOF

# app/format2/page.tsx
cat > app/format2/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import CopyButton from "@/components/CopyButton";

function parseFormat2(input: string): string {
  return input
    .split("\n")
    .map((line) => line.trim())
    .filter(Boolean)
    .map((line) => {
      const parts = line.split(/\s+/);
      if (parts.length < 2) return "";
      const [ip, domain] = parts;
      return `"${ip}":"${domain}"`;
    })
    .filter(Boolean)
    .join("\n");
}

export default function Format2() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");

  const generate = () => setOutput(parseFormat2(input));
  const lineCount = output ? output.split("\n").filter(Boolean).length : 0;

  return (
    <div className="flex flex-col flex-1">
      <div className="px-7 py-4 border-b border-[#2a2a2e] bg-[#161618] flex items-center gap-3">
        <span className="font-mono text-sm font-medium">IP Mapping</span>
        <span className="text-xs text-[#6b6b72]">— tạo cặp "ip":"domain"</span>
        <span className="ml-auto text-[10px] font-mono bg-[#1a2e1f] text-[#4ade80] px-2.5 py-1 rounded border border-[#2d5a3a]">Format 2</span>
      </div>

      <div className="flex-1 p-7 grid grid-cols-2 grid-rows-[auto_1fr] gap-4">
        <div className="col-span-2 bg-[#161618] border border-[#2a2a2e] rounded-md px-4 py-3 text-[12px] font-mono text-[#6b6b72]">
          Cú pháp: <span className="text-[#e8e8ea]">ip domain</span> — mỗi dòng 1 cặp, cách nhau bằng space.
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Input</span>
            <button onClick={() => setInput("")} className="text-[11px] font-mono text-[#6b6b72] px-2 py-1 border border-[#3a3a3f] rounded hover:text-[#e8e8ea] transition-all">Clear</button>
          </div>
          <textarea
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#e8e8ea] resize-none outline-none leading-relaxed placeholder:text-[#6b6b72] min-h-[400px]"
            placeholder={"175.41.132.243 freakmails.uk.com\n175.41.132.243 9qhtsul.uk.com\n13.251.70.173 aquaoin.io"}
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center gap-2">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Output</span>
            <CopyButton text={output} />
          </div>
          <textarea
            readOnly
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#86efac] resize-none outline-none leading-relaxed min-h-[400px]"
            value={output}
          />
        </div>
      </div>

      <div className="px-7 py-2 border-t border-[#2a2a2e] bg-[#161618] flex gap-4 items-center">
        <span className="text-[11px] font-mono text-[#6b6b72]">Lines: <span className="text-[#4ade80]">{lineCount}</span></span>
        <button onClick={generate} className="ml-auto bg-[#4ade80] text-[#0e0e0f] text-xs font-mono font-medium px-5 py-2 rounded hover:opacity-85 active:scale-95 transition-all">Generate →</button>
      </div>
    </div>
  );
}
EOF

# app/format3/page.tsx
cat > app/format3/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import CopyButton from "@/components/CopyButton";

function parseFormat3(input: string, quote: string, comma: boolean): string {
  return input
    .split("\n")
    .map((line) => line.trim())
    .filter(Boolean)
    .map((domain) => `${quote}${domain}${quote}${comma ? "," : ""}`)
    .join("\n");
}

export default function Format3() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [quote, setQuote] = useState("'");
  const [comma, setComma] = useState(true);

  const generate = () => setOutput(parseFormat3(input, quote, comma));
  const domainCount = output ? output.split("\n").filter(Boolean).length : 0;

  return (
    <div className="flex flex-col flex-1">
      <div className="px-7 py-4 border-b border-[#2a2a2e] bg-[#161618] flex items-center gap-3">
        <span className="font-mono text-sm font-medium">Domain List</span>
        <span className="text-xs text-[#6b6b72]">— tạo list domain có quote</span>
        <span className="ml-auto text-[10px] font-mono bg-[#1a2e1f] text-[#4ade80] px-2.5 py-1 rounded border border-[#2d5a3a]">Format 3</span>
      </div>

      <div className="flex-1 p-7 grid grid-cols-2 grid-rows-[auto_1fr] gap-4">
        <div className="col-span-2 bg-[#161618] border border-[#2a2a2e] rounded-md px-4 py-3 flex items-center gap-6">
          <span className="text-[12px] font-mono text-[#6b6b72]">Tùy chọn:</span>
          <div className="flex items-center gap-3">
            <span className="text-[11px] font-mono text-[#6b6b72] uppercase tracking-widest">Quote</span>
            <select
              value={quote}
              onChange={(e) => setQuote(e.target.value)}
              className="bg-[#1e1e21] border border-[#3a3a3f] rounded px-2.5 py-1.5 font-mono text-xs text-[#e8e8ea] outline-none"
            >
              <option value="'">Single '</option>
              <option value='"'>Double "</option>
            </select>
          </div>
          <div className="flex items-center gap-3">
            <span className="text-[11px] font-mono text-[#6b6b72] uppercase tracking-widest">Trailing comma</span>
            <select
              value={comma ? "yes" : "no"}
              onChange={(e) => setComma(e.target.value === "yes")}
              className="bg-[#1e1e21] border border-[#3a3a3f] rounded px-2.5 py-1.5 font-mono text-xs text-[#e8e8ea] outline-none"
            >
              <option value="yes">Có</option>
              <option value="no">Không</option>
            </select>
          </div>
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Input</span>
            <button onClick={() => setInput("")} className="text-[11px] font-mono text-[#6b6b72] px-2 py-1 border border-[#3a3a3f] rounded hover:text-[#e8e8ea] transition-all">Clear</button>
          </div>
          <textarea
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#e8e8ea] resize-none outline-none leading-relaxed placeholder:text-[#6b6b72] min-h-[400px]"
            placeholder={"fundforhoosierexcellence.org\neathanasushi.com\n12by12.net"}
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center gap-2">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Output</span>
            <CopyButton text={output} />
          </div>
          <textarea
            readOnly
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#86efac] resize-none outline-none leading-relaxed min-h-[400px]"
            value={output}
          />
        </div>
      </div>

      <div className="px-7 py-2 border-t border-[#2a2a2e] bg-[#161618] flex gap-4 items-center">
        <span className="text-[11px] font-mono text-[#6b6b72]">Domains: <span className="text-[#4ade80]">{domainCount}</span></span>
        <button onClick={generate} className="ml-auto bg-[#4ade80] text-[#0e0e0f] text-xs font-mono font-medium px-5 py-2 rounded hover:opacity-85 active:scale-95 transition-all">Generate →</button>
      </div>
    </div>
  );
}
EOF

# app/format4/page.tsx
cat > app/format4/page.tsx << 'EOF'
"use client";
import { useState } from "react";
import CopyButton from "@/components/CopyButton";

function transformUrl(url: string, removeHttps: boolean, removeHttp: boolean, removeSlash: boolean, addHttps: boolean, addSlash: boolean): string {
  let u = url.trim();
  if (removeHttps) u = u.replace(/^https:\/\//i, "");
  if (removeHttp) u = u.replace(/^http:\/\//i, "");
  if (removeSlash) u = u.replace(/\/$/, "");
  if (addHttps && !u.startsWith("http")) u = "https://" + u;
  if (addSlash && !u.endsWith("/")) u = u + "/";
  return u;
}

export default function Format4() {
  const [input, setInput] = useState("");
  const [output, setOutput] = useState("");
  const [mode, setMode] = useState<"remove" | "add">("remove");
  const [https, setHttps] = useState(true);
  const [http, setHttp] = useState(true);
  const [slash, setSlash] = useState(true);

  const generate = () => {
    const lines = input.split("\n").map((l) => l.trim()).filter(Boolean);
    const result = lines.map((line) =>
      transformUrl(
        line,
        mode === "remove" && https,
        mode === "remove" && http,
        mode === "remove" && slash,
        mode === "add" && https,
        mode === "add" && slash,
      )
    );
    setOutput(result.join("\n"));
  };

  const lineCount = output ? output.split("\n").filter(Boolean).length : 0;

  return (
    <div className="flex flex-col flex-1">
      <div className="px-7 py-4 border-b border-[#2a2a2e] bg-[#161618] flex items-center gap-3">
        <span className="font-mono text-sm font-medium">URL Transform</span>
        <span className="text-xs text-[#6b6b72]">— thêm / xóa https:// và /</span>
        <span className="ml-auto text-[10px] font-mono bg-[#1a2e1f] text-[#4ade80] px-2.5 py-1 rounded border border-[#2d5a3a]">Format 4</span>
      </div>

      <div className="flex-1 p-7 grid grid-cols-2 grid-rows-[auto_1fr] gap-4">
        <div className="col-span-2 bg-[#161618] border border-[#2a2a2e] rounded-md px-4 py-3 flex items-center gap-6 flex-wrap">
          <div className="flex items-center gap-2">
            <span className="text-[11px] font-mono text-[#6b6b72] uppercase tracking-widest">Mode</span>
            <select
              value={mode}
              onChange={(e) => setMode(e.target.value as "remove" | "add")}
              className="bg-[#1e1e21] border border-[#3a3a3f] rounded px-2.5 py-1.5 font-mono text-xs text-[#e8e8ea] outline-none"
            >
              <option value="remove">Xóa</option>
              <option value="add">Thêm</option>
            </select>
          </div>
          <div className="w-px h-6 bg-[#2a2a2e]" />
          <label className="flex items-center gap-2 cursor-pointer">
            <input type="checkbox" checked={https} onChange={(e) => setHttps(e.target.checked)} className="accent-[#4ade80]" />
            <span className="font-mono text-xs text-[#e8e8ea]">https://</span>
          </label>
          <label className="flex items-center gap-2 cursor-pointer">
            <input type="checkbox" checked={http} onChange={(e) => setHttp(e.target.checked)} className="accent-[#4ade80]" />
            <span className="font-mono text-xs text-[#e8e8ea]">http://</span>
          </label>
          <label className="flex items-center gap-2 cursor-pointer">
            <input type="checkbox" checked={slash} onChange={(e) => setSlash(e.target.checked)} className="accent-[#4ade80]" />
            <span className="font-mono text-xs text-[#e8e8ea]">/ (trailing slash)</span>
          </label>
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Input</span>
            <button onClick={() => setInput("")} className="text-[11px] font-mono text-[#6b6b72] px-2 py-1 border border-[#3a3a3f] rounded hover:text-[#e8e8ea] transition-all">Clear</button>
          </div>
          <textarea
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#e8e8ea] resize-none outline-none leading-relaxed placeholder:text-[#6b6b72] min-h-[400px]"
            placeholder={"https://domain.com/\nhttp://example.net/\ndomain.org"}
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />
        </div>

        <div className="bg-[#161618] border border-[#2a2a2e] rounded-md flex flex-col overflow-hidden">
          <div className="px-3.5 py-2.5 border-b border-[#2a2a2e] bg-[#1e1e21] flex items-center gap-2">
            <span className="font-mono text-[11px] text-[#6b6b72] uppercase tracking-widest flex-1">Output</span>
            <CopyButton text={output} />
          </div>
          <textarea
            readOnly
            className="flex-1 bg-transparent p-3.5 font-mono text-xs text-[#86efac] resize-none outline-none leading-relaxed min-h-[400px]"
            value={output}
          />
        </div>
      </div>

      <div className="px-7 py-2 border-t border-[#2a2a2e] bg-[#161618] flex gap-4 items-center">
        <span className="text-[11px] font-mono text-[#6b6b72]">Lines: <span className="text-[#4ade80]">{lineCount}</span></span>
        <button onClick={generate} className="ml-auto bg-[#4ade80] text-[#0e0e0f] text-xs font-mono font-medium px-5 py-2 rounded hover:opacity-85 active:scale-95 transition-all">Generate →</button>
      </div>
    </div>
  );
}
EOF

echo "✅ Tất cả file đã được tạo xong!"

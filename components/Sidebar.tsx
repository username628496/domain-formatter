"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { useState } from "react";

const nav = [
  {
    href: "/format1",
    label: "Redirect Mapping",
    tag: "F1",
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
    icon: (
      <svg width="15" height="15" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.5">
        <path d="M3 8h10M10 5l3 3-3 3M6 5L3 8l3 3"/>
      </svg>
    ),
  },
];

function Logo() {
  return (
    <div style={{
      width: 26, height: 26, background: "var(--accent)", borderRadius: 7,
      display: "flex", alignItems: "center", justifyContent: "center", flexShrink: 0,
    }}>
      <svg width="13" height="13" viewBox="0 0 16 16" fill="white">
        <path d="M2 3h5v5H2zM9 3h5v5H9zM2 9h5v5H2zM9 12l2 2 4-4"/>
      </svg>
    </div>
  );
}

export default function Sidebar() {
  const pathname = usePathname();
  const [open, setOpen] = useState(true);

  return (
    <aside style={{
      width: open ? 220 : 52,
      minHeight: "100vh",
      background: "var(--surface)",
      borderRight: "1px solid var(--border)",
      display: "flex",
      flexDirection: "column",
      flexShrink: 0,
      transition: "width 0.2s ease",
      overflow: "hidden",
    }}>
      {/* Header — khi collapsed chỉ hiển thị nút toggle */}
      <div style={{
        height: 48,
        padding: "0 12px",
        borderBottom: "1px solid var(--border)",
        display: "flex",
        alignItems: "center",
        justifyContent: open ? "flex-start" : "center",
        gap: 8,
        flexShrink: 0,
      }}>
        {open && <Logo />}
        {open && (
          <span style={{ fontWeight: 600, fontSize: 14, color: "var(--text)", flex: 1, whiteSpace: "nowrap" }}>
            DomainKit
          </span>
        )}
        <button
          onClick={() => setOpen(o => !o)}
          title={open ? "Collapse sidebar" : "Expand sidebar"}
          style={{
            width: 26, height: 26, flexShrink: 0,
            display: "flex", alignItems: "center", justifyContent: "center",
            background: "transparent", border: "none", borderRadius: 5,
            color: "var(--muted)", cursor: "pointer",
            transition: "color 0.1s, background 0.1s",
          }}
          onMouseEnter={e => {
            (e.currentTarget as HTMLButtonElement).style.background = "var(--surface2)";
            (e.currentTarget as HTMLButtonElement).style.color = "var(--text)";
          }}
          onMouseLeave={e => {
            (e.currentTarget as HTMLButtonElement).style.background = "transparent";
            (e.currentTarget as HTMLButtonElement).style.color = "var(--muted)";
          }}
        >
          {open ? (
            <svg width="13" height="13" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.8">
              <path d="M10 3L6 8l4 5"/>
            </svg>
          ) : (
            <svg width="13" height="13" viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth="1.8">
              <path d="M6 3l4 5-4 5"/>
            </svg>
          )}
        </button>
      </div>

      {/* Nav */}
      <nav style={{ padding: "6px 0", flex: 1 }}>
        {open && (
          <div style={{ padding: "8px 16px 4px", fontSize: 11, color: "var(--muted)", fontWeight: 600, textTransform: "uppercase", letterSpacing: "0.08em" }}>
            Tools
          </div>
        )}
        {nav.map((item) => {
          const active = pathname === item.href;
          return (
            <Link key={item.href} href={item.href} style={{ textDecoration: "none" }}>
              <div
                title={!open ? item.label : undefined}
                style={{
                  display: "flex",
                  alignItems: "center",
                  gap: open ? 10 : 0,
                  padding: open ? "7px 12px 7px 14px" : "7px 0",
                  justifyContent: open ? "flex-start" : "center",
                  margin: "1px 6px",
                  borderRadius: 6,
                  background: active ? "var(--surface2)" : "transparent",
                  cursor: "pointer",
                  transition: "all 0.1s",
                  border: active ? "1px solid var(--border)" : "1px solid transparent",
                }}
                onMouseEnter={e => { if (!active) (e.currentTarget as HTMLDivElement).style.background = "var(--surface2)"; }}
                onMouseLeave={e => { if (!active) (e.currentTarget as HTMLDivElement).style.background = "transparent"; }}
              >
                <span style={{ color: active ? "var(--accent)" : "var(--muted)", flexShrink: 0 }}>
                  {item.icon}
                </span>
                {open && (
                  <>
                    <div style={{
                      flex: 1, minWidth: 0, fontSize: 13,
                      fontWeight: active ? 500 : 400,
                      color: active ? "var(--text)" : "var(--subtle)",
                    }}>
                      {item.label}
                    </div>
                    <span style={{
                      fontSize: 10, fontFamily: "monospace",
                      background: active ? "var(--accent-muted)" : "var(--surface3)",
                      color: active ? "var(--accent)" : "var(--muted)",
                      padding: "1px 6px", borderRadius: 4, flexShrink: 0,
                      border: active ? "1px solid rgba(47,129,247,0.3)" : "1px solid transparent",
                    }}>{item.tag}</span>
                  </>
                )}
              </div>
            </Link>
          );
        })}
      </nav>

      {open && (
        <div style={{ padding: "10px 16px", borderTop: "1px solid var(--border)" }}>
          <div style={{ fontSize: 11, color: "var(--muted)" }}>v1.0.0</div>
        </div>
      )}
    </aside>
  );
}

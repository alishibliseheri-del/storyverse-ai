"use client";
import { useMemo, useState } from "react";
import Link from "next/link";

const CATS = ["All","Kids","Thriller","Fantasy","Comedy","Family","Mystery","Romance","Educational"];
const ICONS = {Kids:"🌱",Thriller:"⏱️",Fantasy:"✨",Comedy:"😄",Family:"🏠",Mystery:"🔍",Romance:"💌",Educational:"📚"};

export default function StoryBrowser({stories, showSearch=true, initialCat="All"}){
  const [q,setQ]=useState(""); const [cat,setCat]=useState(initialCat); const [lang,setLang]=useState("all");
  const list=useMemo(()=>stories.filter(s=>{
    const title=(s.title_bn||s.title_en||"").toLowerCase();
    const body=(s.body_bn||s.body_en||"").toLowerCase();
    return (cat==="All"||s.category===cat) && (lang==="all"||s.language===lang) &&
      (!q || title.includes(q.toLowerCase()) || body.includes(q.toLowerCase()));
  }),[stories,q,cat,lang]);
  return (<section>
    {showSearch && <div className="tools">
      <input className="search" placeholder="🔎 Search stories / গল্প খুঁজুন…" value={q} onChange={e=>setQ(e.target.value)} />
      <div className="chips">{CATS.map(c=><button key={c} className={cat===c?"chip on":"chip"} onClick={()=>setCat(c)}>{c==="All"?"All":`${ICONS[c]||""} ${c}`}</button>)}</div>
      <div className="chips">
        {[["all","All languages"],["bn","বাংলা"],["en","English"]].map(([v,l])=><button key={v} className={lang===v?"chip on":"chip"} onClick={()=>setLang(v)}>{l}</button>)}
      </div>
    </div>}
    <p className="count">{list.length} {list.length===1?"story":"stories"}</p>
    {list.length===0 ? <div className="empty">No story found. Try another word. / কোনো গল্প পাওয়া যায়নি।</div> :
    <div className="grid">{list.map((s,i)=>(
      <Link key={s.slug} href={`/stories/${s.slug}`} className="card">
        <div className="cover"><span className="serial">{s.serial ?? i+1}</span>{ICONS[s.category]||"📖"}</div>
        <span className="tag">গল্প {s.serial ?? i+1} · {s.category} · {s.language==="bn"?"বাংলা":"English"}</span>
        <h3>{s.serial ?? i+1}. {s.title_bn||s.title_en}</h3>
        <p>{(s.body_bn||s.body_en||"").replace(/\s+/g," ").slice(0,130)}…</p>
        <span className="read">Read story →</span>
      </Link>))}</div>}
  </section>);
}

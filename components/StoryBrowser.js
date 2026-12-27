"use client";
import { useMemo, useState } from "react";
import Link from "next/link";

const CATS = ["All","Kids","Thriller","Fantasy","Comedy","Family","Mystery","Romance","Educational"];
const ICONS = {Kids:"🌱",Thriller:"⏱️",Fantasy:"✨",Comedy:"😄",Family:"🏠",Mystery:"🔍",Romance:"💌",Educational:"📚"};
// One bright colour per category — badge, cover and section heading all match,
// so a reader can recognise a category at a glance.
const COLORS = {
  Kids:        ["#16a34a","#4ade80"],
  Thriller:    ["#dc2626","#f97316"],
  Fantasy:     ["#7c3aed","#c026d3"],
  Comedy:      ["#d97706","#facc15"],
  Family:      ["#db2777","#fb7185"],
  Mystery:     ["#1d4ed8","#06b6d4"],
  Romance:     ["#e11d48","#f472b6"],
  Educational: ["#0f766e","#2dd4bf"],
};
const colorOf = c => COLORS[c] || ["#7b2d8b","#e86a17"];

function StoryCard({s}){
  const [c1,c2] = colorOf(s.category);
  const n = s.serial;
  return (
    <Link href={`/stories/${s.slug}`} className="card storycard"
      style={{"--c1":c1,"--c2":c2}} aria-label={`গল্প ${n}: ${s.title_bn||s.title_en}`}>
      <div className="cover storycover">
        <span className="bignum" aria-hidden="true">{n}</span>
        <span className="covericon" aria-hidden="true">{ICONS[s.category]||"📖"}</span>
        <span className="serialbadge">{n}</span>
      </div>
      <div className="cardbody">
        <span className="tag storytag">গল্প {n} · {ICONS[s.category]||""} {s.category} · {s.language==="bn"?"বাংলা":"English"}</span>
        <h3>{s.title_bn||s.title_en}</h3>
        <p>{(s.body_bn||s.body_en||"").replace(/\s+/g," ").slice(0,110)}…</p>
        <span className="read">পড়ুন · Read story →</span>
      </div>
    </Link>
  );
}

export default function StoryBrowser({stories, showSearch=true, initialCat="All"}){
  const [q,setQ]=useState(""); const [cat,setCat]=useState(initialCat); const [lang,setLang]=useState("all");
  const numbered=useMemo(()=>stories.map((s,i)=>({serial:i+1,...s})),[stories]);
  const list=useMemo(()=>numbered.filter(s=>{
    const title=(s.title_bn||s.title_en||"").toLowerCase();
    const body=(s.body_bn||s.body_en||"").toLowerCase();
    return (cat==="All"||s.category===cat) && (lang==="all"||s.language===lang) &&
      (!q || title.includes(q.toLowerCase()) || body.includes(q.toLowerCase()));
  }),[numbered,q,cat,lang]);

  const countOf = c => c==="All" ? numbered.length : numbered.filter(s=>s.category===c).length;
  // Group into category sections (serial order kept inside each section)
  // whenever the reader is browsing everything; a chosen category stays one clean grid.
  const sections = useMemo(()=>{
    if(cat!=="All") return null;
    return CATS.slice(1)
      .map(c=>({cat:c, items:list.filter(s=>s.category===c)}))
      .filter(sec=>sec.items.length>0);
  },[list,cat]);

  return (<section>
    {showSearch && <div className="tools">
      <input className="search" placeholder="🔎 Search stories / গল্প খুঁজুন…" value={q} onChange={e=>setQ(e.target.value)} />
      <div className="chips">{CATS.map(c=>(
        <button key={c} className={cat===c?"chip catchip on":"chip catchip"} onClick={()=>setCat(c)}
          style={c!=="All"?{"--c1":colorOf(c)[0]}:undefined}>
          {c==="All"?"📚 সব গল্প · All":`${ICONS[c]||""} ${c}`}
          <span className="chipcount">{countOf(c)}</span>
        </button>))}</div>
      <div className="chips">
        {[["all","All languages"],["bn","বাংলা"],["en","English"]].map(([v,l])=><button key={v} className={lang===v?"chip on":"chip"} onClick={()=>setLang(v)}>{l}</button>)}
      </div>
    </div>}
    <p className="count bigcount">📚 {list.length} {list.length===1?"story":"stories"} · {list.length}টি গল্প
      {cat!=="All" && <> · {ICONS[cat]} {cat}</>}</p>
    {list.length===0 ? <div className="empty">No story found. Try another word. / কোনো গল্প পাওয়া যায়নি।</div> :
    sections ? sections.map(({cat:c,items})=>{
      const [c1,c2]=colorOf(c);
      const nums=items.map(s=>s.serial).filter(Boolean);
      return (
        <div key={c} className="catsection" style={{"--c1":c1,"--c2":c2}}>
          <div className="cathead">
            <span className="caticon" aria-hidden="true">{ICONS[c]}</span>
            <h3>{c}</h3>
            <span className="catcount">{items.length}টি গল্প · {items.length} {items.length===1?"story":"stories"}</span>
            {nums.length>0 && <span className="catrange">নম্বর {Math.min(...nums)}–{Math.max(...nums)}</span>}
          </div>
          <div className="grid storygrid">{items.map(s=><StoryCard key={s.slug} s={s} />)}</div>
        </div>
      );
    }) :
    <div className="grid storygrid">{list.map(s=><StoryCard key={s.slug} s={s} />)}</div>}
  </section>);
}

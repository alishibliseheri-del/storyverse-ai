"use client";
import { useEffect, useState } from "react";
export default function StoryActions({slug,title,body}){
  const [saved,setSaved]=useState(false); const [msg,setMsg]=useState("");
  useEffect(()=>{ try{ const a=JSON.parse(localStorage.getItem("sv-saved")||"[]"); setSaved(a.includes(slug)); }catch{} },[slug]);
  function toggle(){ try{ let a=JSON.parse(localStorage.getItem("sv-saved")||"[]");
    a = a.includes(slug)? a.filter(x=>x!==slug) : [...a,slug];
    localStorage.setItem("sv-saved",JSON.stringify(a)); setSaved(a.includes(slug));
    setMsg(a.includes(slug)?"Saved on this device ✓":"Removed"); }catch{} }
  async function copy(){ try{ await navigator.clipboard.writeText(`${title}\n\n${body}`); setMsg("Copied ✓"); }catch{ setMsg("Copy failed"); } }
  async function share(){ const url=window.location.href;
    if(navigator.share){ try{ await navigator.share({title,text:title,url}); }catch{} }
    else { try{ await navigator.clipboard.writeText(url); setMsg("Link copied ✓"); }catch{} } }
  return <div className="actions">
    <button onClick={toggle}>{saved?"♥ Saved":"♡ Save"}</button>
    <button onClick={copy}>Copy</button>
    <button onClick={share}>Share</button>
    {msg && <span className="msg">{msg}</span>}
    <p className="note">Save is on this device only for now. Account save comes with login (coming soon).</p>
  </div>;
}

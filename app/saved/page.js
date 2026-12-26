"use client";
import { useEffect, useState } from "react";
const fallback=[];
import StoryBrowser from "../../components/StoryBrowser";
export default function Saved(){
  const [list,setList]=useState(null);
  useEffect(()=>{ try{ const a=JSON.parse(localStorage.getItem("sv-saved")||"[]");
                       setList(fallback.filter(s=>a.includes(s.slug))); }catch{ setList([]); } },[]);
  return <><h1>Saved stories ♥</h1>
  <p className="note">Saved on this device only.</p>
  {list===null ? <p>Loading…</p> : list.length===0 ?
   <div className="empty">Nothing saved yet. Open a story and tap ♡ Save.</div> :
   <StoryBrowser stories={list} showSearch={false} />}
  </>;
  }
  

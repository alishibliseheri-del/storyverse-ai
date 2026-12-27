import Link from "next/link";
import { getStories, CATEGORIES } from "../lib/stories";
import StoryBrowser from "../components/StoryBrowser";
export const revalidate = 60;
const ICONS={Kids:"🌱",Thriller:"⏱️",Fantasy:"✨",Comedy:"😄",Family:"🏠",Mystery:"🔍",Romance:"💌",Educational:"📚"};
export default async function Home(){
  const {stories, source} = await getStories();
  return <>
    <section className="hero">
      <h1>Stories for everyone 📖</h1>
      <p className="storycount">📚 {stories.length} stories • {stories.length}টি গল্প</p>
      <p>Original short stories in Bangla &amp; English — for kids, family, mystery lovers and dreamers.</p>
      <p>বাংলা ও ইংরেজিতে ছোট ছোট মজার গল্প, সবার জন্য।</p>
      <Link className="btn" href="/stories">Start reading →</Link> <Link className="btn" href="/tools">🎬 Free video tools</Link>
    </section>
    {source!=="supabase" && <div className="notice">Preview mode: showing the {stories.length} stories saved in this code. When the Supabase key is added in Vercel, stories will load live from the owner's database.</div>}
    <h2>Categories</h2>
    <div className="cats">{CATEGORIES.map(c=>(
      <Link key={c} href={`/stories?category=${c}`} className="cat"><b>{ICONS[c]}</b>{c}<br/><small>{stories.filter(s=>s.category===c).length} stories</small></Link>))}
    </div>
    <h2>সিরিয়াল অনুযায়ী গল্প · Stories 1, 2, 3…</h2>
    <StoryBrowser stories={stories} />
  </>;
}

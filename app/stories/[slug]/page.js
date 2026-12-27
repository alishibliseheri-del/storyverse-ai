import Link from "next/link";
import { notFound } from "next/navigation";
import { getStories, titleOf, bodyOf } from "../../../lib/stories";
import StoryActions from "../../../components/StoryActions";
export const revalidate = 60;
export async function generateStaticParams(){
  const {stories} = await getStories();
  return stories.map(s=>({slug:s.slug}));
}
export default async function StoryPage({params}){
  const {slug} = await params;
  const {stories} = await getStories();
  const idx = stories.findIndex(s=>s.slug===slug);
  const story = idx>=0 ? stories[idx] : null;
  if(!story) notFound();
  const prev = idx>0 ? stories[idx-1] : null;
  const next = idx<stories.length-1 ? stories[idx+1] : null;
  const title=titleOf(story), body=bodyOf(story);
  return <article className="story">
    <Link href="/stories">← All stories</Link>
    <div><span className="tag">গল্প {story.serial} / {stories.length} · {story.category} · {story.language==="bn"?"বাংলা":"English"}</span></div>
    <h1>{story.serial}. {title}</h1>
    <div className="body">{body}</div>
    <StoryActions slug={story.slug} title={title} body={body} />
    <nav className="prevnext">
      {prev ? <Link className="pnbtn" href={`/stories/${prev.slug}`}>← আগের গল্প {prev.serial}</Link> : <span></span>}
      {next && <Link className="pnbtn" href={`/stories/${next.slug}`}>পরের গল্প {next.serial} →</Link>}
    </nav>
  </article>;
}

import Link from "next/link";
import { notFound } from "next/navigation";
import { getStory, getStories, titleOf, bodyOf } from "../../../lib/stories";
import StoryActions from "../../../components/StoryActions";
export const revalidate = 60;
export async function generateStaticParams(){
  const {stories} = await getStories();
  return stories.map(s=>({slug:s.slug}));
}
export default async function StoryPage({params}){
  const {slug} = await params;
  const {story} = await getStory(slug);
  if(!story) notFound();
  const title=titleOf(story), body=bodyOf(story);
  return <article className="story">
    <Link href="/stories">← All stories</Link>
    <div><span className="tag">{story.category} · {story.language==="bn"?"বাংলা":"English"}</span></div>
    <h1>{title}</h1>
    <div className="body">{body}</div>
    <StoryActions slug={story.slug} title={title} body={body} />
  </article>;
}

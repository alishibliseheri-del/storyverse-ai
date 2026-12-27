import { getStories, CATEGORIES } from "../../lib/stories";
import StoryBrowser from "../../components/StoryBrowser";
export const revalidate = 60;
export default async function Stories({searchParams}){
  const sp = await searchParams;
  const initialCat = CATEGORIES.includes(sp?.category) ? sp.category : "All";
  const {stories, source} = await getStories();
  return <>
    <h1>All stories · সিরিয়াল অনুযায়ী সব গল্প (1, 2, 3…)</h1>
    {source!=="supabase" && <div className="notice">Preview mode — live database connection is added in Vercel settings.</div>}
    <StoryBrowser stories={stories} initialCat={initialCat} />
  </>;
}

const fallback=[];
export const CATEGORIES=["Kids","Thriller","Fantasy","Comedy","Family","Mystery","Romance","Educational"];
export function titleOf(s){return s.title_bn||s.title_en||s.slug;}
export function bodyOf(s){return s.body_bn||s.body_en||"";}
export async function getStories(){
  const url=process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key=process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if(!url||!key||key.includes("paste-")) return {stories:fallback,source:"preview"};
  try{
    const res=await fetch(`${url}/rest/v1/stories?select=slug,title_bn,title_en,body_bn,body_en,category,language,cover_url,view_count,created_at&is_published=eq.true&order=created_at.desc`,{headers:{apikey:key,Authorization:`Bearer ${key}`},next:{revalidate:60}});
    if(!res.ok) throw new Error(String(res.status));
    const data=await res.json();
    if(Array.isArray(data)&&data.length) return {stories:data,source:"supabase"};
    return {stories:fallback,source:"preview-empty"};
  }catch{ return {stories:fallback,source:"preview-error"}; }
}
export async function getStory(slug){
  const {stories,source}=await getStories();
  return {story:stories.find(s=>s.slug===slug)||null,source};
}

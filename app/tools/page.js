import VideoTool from "../../components/VideoTool";
export const metadata = {
  title: "Free Video Script & Prompt Maker — StoryVerse AI",
  description: "Free tool: turn one story idea into a narration script, scene-by-scene AI video prompts, title, hashtags and description. No login, no payment.",
};
export default function Tools(){
  return <>
    <section className="hero">
      <h1>🎬 Free Video Maker Tools</h1>
      <p>One idea in — full script, scene prompts, title &amp; hashtags out. Free, no login.</p>
      <p>একটা আইডিয়া দাও — স্ক্রিপ্ট, সিনের প্রম্পট, টাইটেল আর হ্যাশট্যাগ তৈরি। সম্পূর্ণ ফ্রি।</p>
    </section>
    <h2>Script, Prompt &amp; Title Maker</h2>
    <VideoTool />
  </>;
}

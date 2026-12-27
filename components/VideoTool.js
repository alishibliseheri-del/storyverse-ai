"use client";
import { useMemo, useState } from "react";

const TYPES = [
  { id: "motivational", label: "Motivational story", bn: "অনুপ্রেরণার গল্প", tags: "#Motivation #NeverGiveUp #LifeLesson" },
  { id: "kids", label: "Kids cartoon story", bn: "বাচ্চাদের কার্টুন গল্প", tags: "#KidsStory #Cartoon #MoralStory" },
  { id: "funny", label: "Funny story", bn: "মজার গল্প", tags: "#Funny #Comedy #CartoonStory" },
  { id: "mystery", label: "Mystery story", bn: "রহস্য গল্প", tags: "#Mystery #Story #Suspense" },
  { id: "family", label: "Family / heartwarming", bn: "পরিবার / হৃদয়ছোঁয়া", tags: "#Family #Heartwarming #Kindness" },
];

function cap(s){ return s ? s.charAt(0).toUpperCase() + s.slice(1) : s; }

function build(idea, type, lang, scenes){
  const topic = idea.trim() || "a small boy who never gave up";
  const t = TYPES.find(x => x.id === type) || TYPES[0];
  const bn = lang === "bn";
  const titleCase = cap(topic.replace(/\.$/, ""));
  const titles = bn ? [
    `${titleCase} — শেষে যা হলো! 😱 #shorts`,
    `কেউ বিশ্বাস করেনি… তারপর এই ঘটনা! #shorts`,
    `${titleCase} | ছোট গল্প, বড় শিক্ষা #shorts`,
  ] : [
    `${titleCase}… Then This Happened! 😱 #shorts`,
    `Nobody Believed It… Watch The Ending! #shorts`,
    `${titleCase} | Small Story, Big Lesson #shorts`,
  ];
  const hashtags = `#Shorts ${t.tags} #StoryVerseAI #ViralStory`;
  const description = bn
    ? `${titleCase}। শেষ পর্যন্ত দেখো — শেষে একটা সুন্দর শিক্ষা আছে। ❤️ প্রতিদিন নতুন গল্পের জন্য ফলো করো।`
    : `${titleCase}. Watch till the end — there is a beautiful lesson waiting. ❤️ Follow for a new story every day.`;

  const beatsEn = [
    `HOOK (first 3 seconds): Nobody believed it could happen. But this is the story of ${topic}.`,
    `The problem grows. Everyone laughs, doubts, or walks away — but our hero keeps going, one small step at a time.`,
    `The hardest moment arrives. It looks like everything is lost… and then one kind, brave choice changes everything.`,
    `Slowly, the small steps begin to show. People who laughed now stop and stare in surprise.`,
    `ENDING + LESSON: In the end, it was never about being the strongest. Small steps every day build big dreams.`,
  ];
  const beatsBn = [
    `হুক (প্রথম ৩ সেকেন্ড): কেউ বিশ্বাস করেনি এটা হতে পারে। কিন্তু এটা ${topic}-এর গল্প।`,
    `সমস্যা বাড়তে থাকে। সবাই হাসে, সন্দেহ করে, চলে যায় — কিন্তু আমাদের নায়ক থামে না, একটু একটু করে এগিয়ে যায়।`,
    `সবচেয়ে কঠিন মুহূর্ত আসে। মনে হয় সব শেষ… তারপর একটা সাহসী, ভালো সিদ্ধান্ত সব বদলে দেয়।`,
    `আস্তে আস্তে ছোট ছোট পদক্ষেপের ফল দেখা যায়। যারা হেসেছিল, তারা অবাক হয়ে তাকিয়ে থাকে।`,
    `শেষ + শিক্ষা: শেষে বোঝা গেল, সবচেয়ে শক্তিশালী হওয়াই আসল নয়। প্রতিদিনের ছোট পদক্ষেপই বড় স্বপ্ন গড়ে।`,
  ];
  const beats = (bn ? beatsBn : beatsEn).slice(0, scenes);

  const scenePrompts = beats.map((b, i) =>
    `Scene ${i + 1} (${i * 8}–${(i + 1) * 8}s): Vertical 9:16, colourful 3D cartoon animation, same main character in every scene (keep face, clothes and colours identical), rich three-layer background, expressive reaction close-up. Story moment: ${topic}. Beat: ${b.replace(/^[^:]+:\s*/, "")} No text, no letters, no watermark, no subtitles in the image.`
  );

  return { titles, hashtags, description, beats, scenePrompts };
}

function CopyBlock({ title, text }){
  const [done, setDone] = useState(false);
  async function copy(){
    try { await navigator.clipboard.writeText(text); } catch(e) {}
    setDone(true); setTimeout(() => setDone(false), 1600);
  }
  return (
    <section className="panel toolout">
      <div className="toolhead"><h3>{title}</h3>
        <button type="button" className="copybtn" onClick={copy}>{done ? "Copied ✓" : "Copy"}</button>
      </div>
      <pre>{text}</pre>
    </section>
  );
}

export default function VideoTool(){
  const [idea, setIdea] = useState("");
  const [type, setType] = useState("motivational");
  const [lang, setLang] = useState("en");
  const [scenes, setScenes] = useState(5);
  const [made, setMade] = useState(false);
  const out = useMemo(() => build(idea, type, lang, scenes), [idea, type, lang, scenes]);

  return (
    <div>
      <section className="panel">
        <label className="flabel">Your story idea / তোমার গল্পের আইডিয়া</label>
        <textarea className="search" rows={3} value={idea} onChange={e => setIdea(e.target.value)}
          placeholder="Example: a girl who practiced singing in the rain every day" />
        <label className="flabel">Story type / গল্পের ধরন</label>
        <div className="chips">
          {TYPES.map(t => (
            <button type="button" key={t.id} className={"chip" + (type === t.id ? " on" : "")} onClick={() => setType(t.id)}>
              {t.label} · {t.bn}
            </button>
          ))}
        </div>
        <label className="flabel">Language / ভাষা</label>
        <div className="chips">
          <button type="button" className={"chip" + (lang === "en" ? " on" : "")} onClick={() => setLang("en")}>English (USA audience)</button>
          <button type="button" className={"chip" + (lang === "bn" ? " on" : "")} onClick={() => setLang("bn")}>বাংলা</button>
        </div>
        <label className="flabel">Scenes / সিন সংখ্যা (each scene ≈ 8 seconds)</label>
        <div className="chips">
          {[4, 5, 6].map(n => (
            <button type="button" key={n} className={"chip" + (scenes === n ? " on" : "")} onClick={() => setScenes(n)}>
              {n} scenes · {n * 8}s
            </button>
          ))}
        </div>
        <button type="button" className="bigbtn" onClick={() => setMade(true)}>✨ Make my script, prompts &amp; title — Free</button>
        <p className="note">Free forever. No login, no payment. Copy each part and paste it into your favourite free AI video tool.</p>
      </section>

      {made && (
        <div>
          <CopyBlock title="📌 Title options (pick one)" text={out.titles.join("\n")} />
          <CopyBlock title="🏷️ Hashtags" text={out.hashtags} />
          <CopyBlock title="📝 Description" text={out.description} />
          <CopyBlock title="🎙️ Narration script (read this as voiceover)" text={out.beats.map((b, i) => `Scene ${i + 1}: ${b}`).join("\n\n")} />
          <CopyBlock title="🎬 Scene prompts (paste one by one into an AI video tool)" text={out.scenePrompts.join("\n\n")} />
          <section className="notice">
            <b>How to make the video:</b> 1) Paste each scene prompt into a free AI video tool (portrait / 9:16).
            2) Join the clips in order. 3) Add the narration voice + light music.
            4) Add big captions at the bottom. 5) Upload with the title, hashtags and description above.
            Category: Film &amp; Animation · Audience: Not made for kids · AI/altered content: Yes.
          </section>
        </div>
      )}
    </div>
  );
}

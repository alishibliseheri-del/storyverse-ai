-- StoryVerse AI — Step 3: 30 new stories (safe to re-run)
-- Paste whole file in Supabase > SQL Editor > Run.

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-lighthouse-keepers-cat$sv$,
  null,
  $sv$The Lighthouse Keeper's Cat$sv$,
  null,
  $sv$Every night, old Elias lit the lighthouse and his cat Miso sat by the window, watching the sea. One stormy night the lamp flickered and died, and a fishing boat was heading for the rocks.

Miso leapt onto the lamp housing and batted the loose wire until sparks flew — and the great light blazed back to life.

The boat turned safely to harbour. Elias scratched Miso's chin. 'You saved them,' he said. Miso purred, as if to say: someone has to.$sv$,
  $sv$Family$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$one-more-lap$sv$,
  null,
  $sv$One More Lap$sv$,
  null,
  $sv$Maya was last in every race. Her coach only ever said two words: 'One more.'

One more lap after practice. One more try after falling. One more morning before sunrise.

At the city finals, Maya was last again — until the final stretch, where everyone else slowed and she didn't. She had trained for the part where it hurts.

She crossed first, crying and laughing. 'One more,' she whispered.$sv$,
  $sv$Educational$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-invisible-bridge$sv$,
  null,
  $sv$The Invisible Bridge$sv$,
  null,
  $sv$The gorge was too wide, and the village of Brindle was cut off from the market. Young Tomas claimed a bridge existed — you just had to believe in each step.

Everyone laughed, until Tomas walked across the empty air, one careful step at a time, painting footprints as he went.

One by one, the villagers followed the footprints. By winter, real planks replaced the paint. Every bridge begins as someone's first brave step.$sv$,
  $sv$Fantasy$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-wrong-suitcase$sv$,
  null,
  $sv$The Wrong Suitcase$sv$,
  null,
  $sv$At the airport, Dan grabbed the wrong suitcase. Inside: a wedding dress, a trumpet, and a note — 'Please, whoever finds this, bring it to Gate 12. My wedding is in one hour.'

Dan ran. Security ran after Dan. A trumpet fell out and honked down the terminal.

He reached Gate 12 breathless, dress held high like a flag. The bride hugged him. Dan was invited to the wedding — and caught the bouquet.$sv$,
  $sv$Comedy$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-garden-on-the-roof$sv$,
  null,
  $sv$The Garden on the Roof$sv$,
  null,
  $sv$Mrs. Alvarez grew tomatoes on the roof of her city building. Nobody knew, until the summer the elevator broke and everyone climbed the stairs — and found a green paradise above the concrete.

'You hid this?' asked the landlord. She handed him a tomato. 'I was waiting for you all to come up.'

Now the whole building gardens together, and the roof is the happiest floor of all.$sv$,
  $sv$Family$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-missing-melody$sv$,
  null,
  $sv$The Missing Melody$sv$,
  null,
  $sv$Violinist Sara woke one morning unable to remember her favourite song. She could play scales, but the melody was gone, like a word on the tip of her tongue.

She searched her old notebooks, her childhood street, her grandmother's kitchen. There, Grandma hummed while stirring soup — and the melody came flooding back.

Some songs don't live in our heads, Sara learned. They live in the people who love us.$sv$,
  $sv$Romance$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-boy-who-counted-stars$sv$,
  null,
  $sv$The Boy Who Counted Stars$sv$,
  null,
  $sv$Every night, little Noah counted stars and always lost count around forty. 'I'll never finish,' he sighed.

His sister said, 'You don't count stars to finish. You count them to look up.'

Years later, Noah became an astronomer. On his first night at the observatory, he counted to forty, smiled, and kept looking up.$sv$,
  $sv$Kids$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-locked-library$sv$,
  null,
  $sv$The Locked Library$sv$,
  null,
  $sv$The old library had one locked room nobody had opened in fifty years. Librarian June finally found the key inside a hollow book.

Inside was no treasure — just letters. Hundreds of letters readers had written to their future selves, sealed and waiting.

June began delivering them. People cried, laughed, and wrote new ones. The locked room became the most visited in town.$sv$,
  $sv$Mystery$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-last-seat-on-the-bus$sv$,
  null,
  $sv$The Last Seat on the Bus$sv$,
  null,
  $sv$Rain poured as the bus pulled up with one seat left. Two people ran for it: a tired nurse and an old man with a cane.

The nurse stepped back. 'Please,' she said. The old man sat, then patted his knee like a grandfather. 'Sit with your old uncle,' he joked, and the whole bus laughed and made room.

Kindness, it turns out, creates seats where none existed.$sv$,
  $sv$Family$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-mountain-that-moved$sv$,
  null,
  $sv$The Mountain That Moved$sv$,
  null,
  $sv$The villagers swore the mountain moved closer every year. Geologists laughed — until they measured. The mountain was indeed creeping, centimetre by centimetre, pushed by the river carving beneath it.

'Even mountains move,' the head geologist told the schoolchildren, 'if something patient pushes long enough.'

The children wrote it on the classroom wall, and never forgot it.$sv$,
  $sv$Educational$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-secret-ingredient$sv$,
  null,
  $sv$The Secret Ingredient$sv$,
  null,
  $sv$Two rival bakeries shared one street. Both claimed a secret ingredient. When the health inspector demanded the recipes, both owners arrived nervous.

Their recipes were identical — except one line. Bakery A: 'Rest the dough overnight.' Bakery B: 'Rest the dough overnight, and sing while you wait.'

The inspector tasted both. 'The singing one,' he said, 'is better. Science can't explain it. Love can.'$sv$,
  $sv$Comedy$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-night-train-to-nowhere$sv$,
  null,
  $sv$The Night Train to Nowhere$sv$,
  null,
  $sv$The midnight train appeared on no timetable. Conductor Eli collected tickets that passengers paid with memories — a first kiss, a childhood summer, a mother's laugh.

One night a girl offered her saddest memory. Eli refused. 'Keep it,' he said. 'One day it will show you how far you've come.'

She rode free, and woke at dawn in her own bed, smiling for the first time in months.$sv$,
  $sv$Fantasy$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-empty-chair$sv$,
  null,
  $sv$The Empty Chair$sv$,
  null,
  $sv$Every Sunday, Grandpa set an extra chair at the table. 'For whoever needs it,' he'd say.

One winter Sunday, a shivering delivery boy knocked with a package. Grandpa pulled out the chair. The boy stayed for soup, then for stories, then every Sunday after.

Years later, the boy — now a chef — sets an extra chair in his own restaurant. For whoever needs it.$sv$,
  $sv$Family$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-clock-that-ran-backwards$sv$,
  null,
  $sv$The Clock That Ran Backwards$sv$,
  null,
  $sv$When the town clock began running backwards, people panicked. Then strange things happened: apologies were said before arguments, umbrellas opened before rain, hugs lasted longer.

The clockmaker fixed it after a week. But the town kept one habit from that week: saying the kind thing first.

The clock runs forwards now. The town, somehow, runs better.$sv$,
  $sv$Mystery$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$the-smallest-hero$sv$,
  null,
  $sv$The Smallest Hero$sv$,
  null,
  $sv$Ant-sized robot Bolt lived in a toy shop, too small for the shelf. When fire broke out at night, the big toys panicked.

Bolt slipped under doors, pressed the alarm button with his whole body, and guided the firefighter's flashlight beam with his shiny head.

The shop was saved. Now Bolt sits in the window with a tiny medal. Size, the owner tells children, is not the same as courage.$sv$,
  $sv$Kids$sv$,
  $sv$en$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$nodi-o-bridge$sv$,
  $sv$নদী ও সেতু$sv$,
  null,
  $sv$গ্রামের দুই পাড়ে দুই ভাই থাকত, মাঝখানে নদী। ঝগড়া করে তারা সেতু ভেঙে ফেলেছিল।

এক বর্ষায় ছোট ভাইয়ের ছেলে অসুস্থ হলো, ওষুধ ছিল ওপারে। বড় ভাই রাতভর নৌকা বেয়ে ওষুধ পৌঁছে দিল।

পরদিন দুই ভাই মিলে আবার সেতু বানাতে শুরু করল। সেতু শুধু কাঠের হয় না, মনেরও হয়।$sv$,
  null,
  $sv$Family$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$chotto-bij$sv$,
  $sv$ছোট্ট বীজ$sv$,
  null,
  $sv$ছোট্ট বীজটা মাটির নিচে ভয়ে কাঁপছিল। 'আমি এত ছোট, আমি কি পারব?'

বৃষ্টি বলল, 'আমি আছি।' রোদ বলল, 'আমিও আছি।' বীজটা সাহস করে মাথা তুলল।

কয়েক মাস পরে সে বড় গাছ, তার ছায়ায় পাখিরা বাসা বাঁধে। ছোট শুরু মানেই ছোট শেষ নয়।$sv$,
  null,
  $sv$Kids$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$hariye-jaoa-chabi$sv$,
  $sv$হারিয়ে যাওয়া চাবি$sv$,
  null,
  $sv$দাদির পুরনো বাক্সের চাবি হারিয়ে গেছে। নাতি রিয়াদ সারা বাড়ি খুঁজল।

শেষে চাবি পেল দাদির বালিশের নিচে। বাক্স খুলে দেখা গেল টাকা নয়, আছে রিয়াদের ছোটবেলার আঁকা ছবি আর প্রথম দাঁত।

দাদি হেসে বললেন, 'সবচেয়ে দামি জিনিস টাকা দিয়ে কেনা যায় না।'$sv$,
  null,
  $sv$Family$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$megher-chithi$sv$,
  $sv$মেঘের চিঠি$sv$,
  null,
  $sv$মেঘলা প্রতিদিন আকাশের দিকে তাকিয়ে মেঘকে চিঠি লিখত, জানালায় রেখে দিত।

একদিন সত্যিই বৃষ্টি এলো, আর জানালায় ভেজা কাগজে লেখা — 'পেয়েছি।' আসলে লিখেছিল তার বড় ভাই, লুকিয়ে।

মেঘলা হেসে ফেলল। কল্পনা মিথ্যা নয়, যদি তা ভালোবাসা থেকে আসে।$sv$,
  null,
  $sv$Kids$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$stationer-shesh-train$sv$,
  $sv$স্টেশনের শেষ ট্রেন$sv$,
  null,
  $sv$রাত বারোটায় শেষ ট্রেন ছাড়বে। আরিফ দৌড়াচ্ছে, হাতে মায়ের ওষুধ।

ট্রেন ছাড়ার মুহূর্তে স্টেশনমাস্টার লাল বাতি দেখালেন — ট্রেন থামল। আরিফ উঠে পড়ল।

'আমার মায়ের জন্যও কেউ একদিন থামিয়েছিল,' মাস্টার বললেন। ভালোবাসা এভাবেই ঘুরে আসে।$sv$,
  null,
  $sv$Thriller$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$hasir-dokan$sv$,
  $sv$হাসির দোকান$sv$,
  null,
  $sv$পাড়ায় নতুন দোকান খুলল — 'হাসির দোকান'। এখানে টাকায় কিছু মেলে না, হাসলে মেলে।

গোমড়া মুখের কেরানি সাহেব এলেন রাগ করে। দোকানি এমন মুখভঙ্গি করলেন যে সাহেব হেসে গড়াগড়ি।

সেদিন থেকে পাড়ায় হাসি বেড়ে গেল, আর দোকানটা সবার প্রিয় হলো।$sv$,
  null,
  $sv$Comedy$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$pahari-meye$sv$,
  $sv$পাহাড়ি মেয়ে$sv$,
  null,
  $sv$পাহাড়ি মেয়ে সুমি প্রতিদিন তিন কিলোমিটার হেঁটে স্কুলে যেত। বৃষ্টি, কুয়াশা, কিছুই থামাতে পারত না।

শিক্ষক জিজ্ঞেস করলেন, 'কষ্ট হয় না?' সুমি বলল, 'পাহাড় চড়তে কষ্ট হয়, কিন্তু উপর থেকে সব সুন্দর দেখায়।'

বছর পরে সুমি সেই স্কুলেরই শিক্ষিকা হলো।$sv$,
  null,
  $sv$Educational$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$golper-bari$sv$,
  $sv$গল্পের বাড়ি$sv$,
  null,
  $sv$পুরনো বাড়িটার প্রতিটি দেয়ালে গল্প লুকিয়ে ছিল। নতুন মালিক ভাঙতে চেয়েছিলেন।

পাড়ার বাচ্চারা এসে প্রতিটি ঘরের গল্প শোনাল — এখানে বিয়ে, ওখানে জন্ম, ওই জানালায় প্রথম প্রেম।

মালিক বাড়ি না ভেঙে লাইব্রেরি বানালেন। কিছু বাড়ি ইটের নয়, স্মৃতির তৈরি।$sv$,
  null,
  $sv$Mystery$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$dui-bondhu-ek-chhata$sv$,
  $sv$দুই বন্ধু এক ছাতা$sv$,
  null,
  $sv$বৃষ্টিতে একটাই ছাতা, দুই বন্ধু। দুজনেই ভিজে গেল অর্ধেক করে।

'ছাতাটা তুই নে,' একজন বলল। 'না, তুই নে,' অন্যজন। শেষে ছাতা বন্ধ করে দুজনেই ভিজে হাসতে হাসতে বাড়ি ফিরল।

বন্ধুত্ব মানে শুকনো থাকা নয়, একসাথে ভেজা।$sv$,
  null,
  $sv$Family$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$ratri-belar-banshi$sv$,
  $sv$রাত্রিবেলার বাঁশি$sv$,
  null,
  $sv$প্রতি রাতে গ্রামে বাঁশির সুর ভেসে আসত, কেউ জানত না কে বাজায়।

এক রাতে সাহসী ছেলে তানিম খুঁজতে বেরোল। দেখল, অন্ধ বৃদ্ধ জব্বার নদীর ধারে বসে বাজাচ্ছেন — হারানো স্ত্রীর প্রিয় সুর।

তানিম প্রতিদিন তাঁর পাশে বসতে লাগল। সুর আর একা রইল না।$sv$,
  null,
  $sv$Romance$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$kagojer-nauka$sv$,
  $sv$কাগজের নৌকা$sv$,
  null,
  $sv$বর্ষায় রাস্তায় পানি, ছোট্ট মিম কাগজের নৌকা ভাসাল। নৌকা ভেসে গেল পাশের বাড়ির দরজায়।

সেই বাড়ির একাকী বৃদ্ধা নৌকাটা তুলে জানালায় রাখলেন, পরদিন মিমের জন্য বিস্কুট পাঠালেন।

একটা কাগজের নৌকা দুটো মন জুড়ে দিল।$sv$,
  null,
  $sv$Kids$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$shesh-bati$sv$,
  $sv$শেষ বাতি$sv$,
  null,
  $sv$গ্রামে বিদ্যুৎ নেই, হারিকেনের আলোয় পড়ত রফিক। তেল ফুরিয়ে এলে সে চাঁদের আলোয় পড়ত।

পরীক্ষায় সে জেলায় প্রথম হলো। সাংবাদিক জিজ্ঞেস করল, 'রহস্য কী?' রফিক বলল, 'আলো কম ছিল, তাই মনোযোগ বেশি ছিল।'

অভাব কখনো কখনো আশীর্বাদ হয়।$sv$,
  null,
  $sv$Educational$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$bhoot-bari-rahasya$sv$,
  $sv$ভূত বাড়ির রহস্য$sv$,
  null,
  $sv$পোড়ো বাড়িতে রাতে আলো জ্বলে, গ্রামে ভূতের গুজব। কিশোর দল সাহস করে ঢুকল।

ভিতরে দেখা গেল, এক বৃদ্ধা লুকিয়ে থাকেন — বাড়ি তাঁরই, ছেলেরা তাড়িয়ে দিয়েছে।

ছেলেরা গ্রামবাসীকে ডাকল, বৃদ্ধা ফিরে পেলেন তাঁর ঘর। ভূত ছিল না, ছিল অবহেলা।$sv$,
  null,
  $sv$Mystery$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$ek-cup-cha$sv$,
  $sv$এক কাপ চা$sv$,
  null,
  $sv$বাসস্ট্যান্ডে বৃদ্ধ রিকশাচালক কাঁপছিলেন ঠান্ডায়। ছাত্রী নুসরাত নিজের চা এগিয়ে দিল।

বৃদ্ধ বললেন, 'মা, তুমি খাও।' নুসরাত বলল, 'আমি আরেক কাপ নিচ্ছি, আপনি এটা খান।'

দুজনে পাশাপাশি চা খেল। শীতের সকালে এক কাপ চা কখনো শুধু চা নয়।$sv$,
  null,
  $sv$Family$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

insert into public.stories (slug, title_bn, title_en, body_bn, body_en, category, language, is_published) values (
  $sv$swapner-school$sv$,
  $sv$স্বপ্নের স্কুল$sv$,
  null,
  $sv$মাস্টারমশাই অবসরের পর নিজের বাড়ির উঠোনে স্কুল খুললেন — বেতন নেই, বই ফ্রি।

প্রথমে এলো তিনজন, তারপর ত্রিশজন। গাছের ছায়ায় পড়া, পাখির ডাকে ছুটি।

'স্কুল মানে দেয়াল নয়,' তিনি বলতেন, 'স্কুল মানে শেখার ইচ্ছা।'$sv$,
  null,
  $sv$Educational$sv$,
  $sv$bn$sv$,
  true
) on conflict (slug) do update set title_bn=excluded.title_bn, title_en=excluded.title_en, body_bn=excluded.body_bn, body_en=excluded.body_en, category=excluded.category, language=excluded.language, is_published=true, updated_at=now();

select count(*) as stories_loaded from public.stories;

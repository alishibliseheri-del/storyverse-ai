import "./globals.css";
import Link from "next/link";
export const metadata={title:"StoryVerse AI — Stories in Bangla & English",description:"Original short stories in Bangla and English. Read, save and share."};
export default function RootLayout({children}){
  return <html lang="en"><body>
    <header><div className="nav">
      <Link href="/" className="logo">Story<span>Verse</span> AI</Link>
      <nav><Link href="/">Home</Link><Link href="/stories">Stories</Link><Link href="/tools">Free Tools 🎬</Link><Link href="/saved">Saved</Link><Link href="/login">Login</Link></nav>
    </div></header>
    <main>{children}</main>
    <footer>StoryVerse AI — original stories, Bangla &amp; English<br/>
      <Link href="/privacy">Privacy</Link><Link href="/terms">Terms</Link><Link href="/status">What works</Link>
    </footer>
  </body></html>;
}

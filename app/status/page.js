export default function Status(){
  return <><h1>What works / কী কাজ করে</h1>
  <table><tbody>
    <tr><th>Feature</th><th>Status</th></tr>
    <tr><td>Read stories (Bangla + English)</td><td>✅ Works</td></tr>
    <tr><td>Categories, search, language filter</td><td>✅ Works</td></tr>
    <tr><td>Copy &amp; share a story</td><td>✅ Works</td></tr>
    <tr><td>Save on this device</td><td>✅ Works</td></tr>
    <tr><td>Live stories from owner's Supabase</td><td>⏳ After Vercel env key is added</td></tr>
    <tr><td>Login (Google / email)</td><td>🔜 Coming soon — not connected</td></tr>
    <tr><td>Save in your account</td><td>🔜 With login</td></tr>
    <tr><td>Admin panel on website</td><td>🔜 Owner only, after login</td></tr>
    <tr><td>Ads / Premium / payments</td><td>🔜 Planned — not active, no money is taken</td></tr>
  </tbody></table></>;
}

1A Cottage | GitHub Pages + Supabase

1. Create a new Supabase project at https://supabase.com/dashboard. Keep the Data API enabled.
2. Open setup.sql in a text editor. Paste all of it into the project's SQL Editor in a new query and click Run.
3. In Connect, copy your project URL (https://your-project-ref.supabase.co) and publishable key (sb_publishable_...). Put those values in config.js between the quotes. Do not use a secret key, service role key or database password.
4. Upload index.html, config.js, carol.mp3 and voice.mp3 together at the root of your GitHub Pages site. Replace the previous index.html. Keep setup.sql and this guide on your computer.
5. Open your published HTTPS site. Enter a name and pin a test note. Open the board on another device and check for the note. Refresh reads immediately. The newest page also checks every 20 seconds while open.
6. Manage notes in Supabase Table Editor, cottage_1a_notes. A listed name can post once every 10 seconds. Visitors can read and add notes but cannot update or delete them. Names are not authenticated. Anyone with access to the public site can use any listed name. All letters, travel details and messages are public. This version starts with an empty board and does not import old posts.

# 1A Cottage

> A little Christmas home for friends, memories, and heartfelt wishes, wherever life takes us.

## Overview

**1A Cottage** is an interactive Christmas-themed website created for the friends of Class 1A. It brings together nostalgic ASCII artwork, personalized Christmas letters, animated environments, and a shared message board to celebrate friendship during the holiday season.

The project was created with the idea that even when distance separates us, we can still share the warmth, happiness, and spirit of Christmas.

Every gift contains a personal message and an original poem dedicated to someone special.

## Features

### Interactive Christmas Environment

- Animated ASCII Christmas tree with colorful, twinkling lights
- Snow-covered wooden cottage
- Dynamic snowfall, moonlight, and star animations
- Animated fireplace and flickering candles
- Interactive kitten with randomized idle animations
- Ambient Christmas music and sound effects
- Cinematic entrance and door-knocking sequence

### Personalized Christmas Gifts

- Name-based cottage entrance
- 13 individually personalized Christmas gifts
- Heartfelt Christmas letters and original poems
- Interactive gift-opening experience
- Animated Christmas tree zoom

### Shared Message Board

- Write and share Christmas greetings
- Read messages left by other visitors
- Persistent message storage across devices
- Automatic message updates
- No additional account registration required

### Responsive Design

- Desktop and mobile compatibility
- Touch-friendly interactions
- Adaptive ASCII rendering
- Optimized animation performance

## How to Experience the Cottage

1. Open the website.
2. Knock on the cottage door.
3. Enter your name.
4. Explore the Christmas cottage.
5. Click the Christmas tree to discover the gifts.
6. Find and open your personalized present.
7. Visit the message board above the fireplace.
8. Leave a Christmas greeting for everyone.
9. Enjoy the atmosphere and make yourself at home.

## Technology Stack

| Technology | Purpose |
|------------|---------|
| HTML5 | Website structure |
| CSS3 | Styling, transitions, and responsive design |
| JavaScript | Animations and interactive functionality |
| Canvas API | ASCII rendering and visual effects |
| Supabase | Shared message storage |
| PostgreSQL | Database management |
| GitHub Pages | Website hosting |

## Project Structure

| File | Description |
|------|-------------|
| `index.html` | Main website, animations, and interactive features |
| `config.js` | Supabase connection configuration |
| `setup.sql` | Database initialization and access policies |
| `carol.mp3` | Background Christmas music |
| `voice.mp3` | Kitten sound effects |
| `README.md` | Project documentation |

## Installation and Configuration

### 1. Clone the Repository

Clone or download this repository and open the project directory.

### 2. Configure Supabase

Create a project at [Supabase](https://supabase.com/).

Open the SQL Editor and execute the contents of `setup.sql`.

Update `config.js` with your project credentials.

```javascript
window.cottageSettings = {
  url: "YOUR_PROJECT_URL",
  key: "YOUR_PUBLISHABLE_KEY"
};
```

Only use a Supabase publishable key for client-side configuration. Never expose database passwords, secret keys, or service role credentials.

### 3. Deploy to GitHub Pages

1. Upload the project files to your GitHub repository.
2. Navigate to Settings → Pages.
3. Select Deploy from a branch.
4. Choose the main branch and root directory.
5. Save the configuration.

No additional build tools or package installation are required.

## Privacy and Security

The message board uses Supabase Row Level Security (RLS) to manage database permissions.

- Visitors can read and submit messages.
- Visitors cannot modify or delete existing messages.
- Messages are limited to 500 characters.
- A posting cooldown helps reduce repeated submissions.
- Only predefined author names are accepted.

Name-based entry provides a personalized experience but does not authenticate visitors. Messages and website source files are publicly accessible. Visitors are encouraged to avoid sharing sensitive or confidential information.

## Project Purpose

1A Cottage was developed as a personal Christmas gift for friends and classmates.

As we spend the holidays in different places, pursue different opportunities, and begin new chapters in our lives, this little cottage serves as a reminder of the memories we have created together and the friendships we continue to carry with us.

It is a place to return to, leave a message, share a smile, and remember the people who made this year meaningful.

## A Message to 1A

To everyone who became part of this journey,

Thank you for the laughter, the unexpected friendships, the conversations, and the little moments that made ordinary school days worth remembering.

Wherever you are celebrating Christmas this year, I hope you find happiness in the simplest things, comfort in the people around you, and courage to pursue the dreams you hold close to your heart.

May you never forget how far you have come and how much more you are capable of achieving. Take time to rest, enjoy your Christmas break, create beautiful memories, and never forget to smile.

Even if life takes us in different directions, I hope we continue to celebrate one another's achievements and support each other through every new beginning.

Good luck on your journey. I am always rooting for you.

Until we meet again next year.

**Merry Christmas and a Happy New Year, 1A.**

## Author

Developed with care by [Hoshi-hikarin2208](https://github.com/Hoshi-hikarin2208).

---

<div align="center">

**1A Cottage · Christmas 2026**

*Different places, different journeys, one unforgettable chapter.*

Made with love for Class 1A.

</div>

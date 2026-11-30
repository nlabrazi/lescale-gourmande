<a id="readme-top"></a>

<!-- PROJECT SHIELDS -->
[![Contributors][contributors-shield]][contributors-url]
[![Forks][forks-shield]][forks-url]
[![Stargazers][stars-shield]][stars-url]
[![Issues][issues-shield]][issues-url]
[![MIT License][license-shield]][license-url]
[![LinkedIn][linkedin-shield]][linkedin-url]

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
      <ul>
        <li><a href="#description">Description</a></li>
        <li><a href="#planned-features">Planned Features</a></li>
        <li><a href="#built-with">Built With</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#prerequisites">Prerequisites</a></li>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#configuration">Configuration</a></li>
        <li><a href="#usage">Usage</a></li>
        <li><a href="#tests">Tests</a></li>
      </ul>
    </li>
    <li>
      <a href="#contributing">Contributing</a>
      <ul>
        <li><a href="#license">License</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
<a id="about-the-project"></a>
# 🥗 About The Project — L'Escale Gourmande

<p align="center">
  <a href="https://lescale-gourmande.nabster.dev/">
    <img src="assets/image/screenshot.png" alt="L'Escale Gourmande Screenshot" width="100%" />
  </a>
</p>

<a id="description"></a>
### ℹ️ Description

**L'Escale Gourmande** is a modern event-catering showcase website built with **Nuxt 4**, **Vue 3**, **TypeScript**, **Tailwind CSS v4**, and **Nuxt UI v4**. It presents bespoke catering services for private and corporate events (cocktails, buffets, culinary creations) and captures client quote requests with instant Telegram alerts.

- 🍽️ **Responsive showcase & smooth animations**: Hero section, culinary creations gallery (`/creations`), catering services, chef profile, testimonials, and motion transitions powered by `@vueuse/motion/nuxt`, `@nuxt/image`, and Font Awesome icons.
- 📩 **Quote request form & Telegram delivery**: Interactive contact/quote form (`/contact-page`) capturing event type, individual/business status, guest count, specialty theme, and callback preference, forwarded in real time by Nitro (`POST /api/send-quote`) to the **Telegram Bot API** with structured server logging.
- 📜 **Complete legal & informational pages**: Includes About (`/about-page`), Legal Mentions (`/legal-mentions`), Terms of Sale (`/cgv-page`), and Privacy / GDPR (`/rgpd-page`).
- 🧱 **Shared platform layer & CI/CD**: Extends `@nlabrazi/nuxt-layer` (Umami analytics for `lescale-gourmande.nabster.dev` and `GET /api/health`), `@nlabrazi/config-biome`, `@nlabrazi/config-playwright` E2E tests, multi-stage Docker image published to GHCR via Jenkins (`nabster-ci`), and Renovate.

---

<a id="planned-features"></a>
## 🚀 Planned Features

- [x] Responsive Nuxt 4 showcase with motion animations and dedicated legal pages
- [x] Catering services, culinary creations showcase, chef bio, and testimonials
- [x] Smart quote request form with instant Telegram Bot notifications
- [x] Playwright E2E test suite, `@nlabrazi/nuxt-layer` telemetry/health, and GHCR Docker publishing
- [ ] Dynamic catering menu catalog & seasonal highlights
- [ ] News / blog section and back-office administration dashboard

---

<a id="built-with"></a>
### 🏗️ Built With

* [![Nuxt][Nuxt.js]][Nuxt-url]
* [![Vue.js][Vue.js]][Vue-url]
* [![TypeScript][TypeScript.io]][TypeScript-url]
* [![Nuxt UI][NuxtUI.io]][NuxtUI-url]
* [![Tailwind CSS][TailwindCSS.io]][TailwindCSS-url]
* [![Playwright][Playwright.io]][Playwright-url]
* [![Biome][Biome.io]][Biome-url]
* [![Docker][Docker.io]][Docker-url]

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- GETTING STARTED -->
<a id="getting-started"></a>
# ✅ Getting Started

<a id="prerequisites"></a>
### 📋 Prerequisites

- **Node.js 22+** and **npm**
- Optional: **Docker & Docker Compose** (with BuildKit secret access to `~/.npmrc` for `@nlabrazi/*` GitHub Packages)
- A **Telegram Bot token** and **chat ID** to enable quote delivery on `POST /api/send-quote`

<a id="installation"></a>
### 💻 Installation

```bash
# Clone the repository
git clone https://github.com/nlabrazi/lescale-gourmande.git
cd lescale-gourmande

# Install dependencies
npm ci
```

<a id="configuration"></a>
### 🧩 Configuration

Create a local `.env` file (never committed to Git) with the Telegram credentials used by `server/api/send-quote.post.ts`:

```env
ESCALE_TELEGRAM_TOKEN=your-telegram-bot-token
ESCALE_TELEGRAM_CHAT_ID=your-telegram-chat-id
```

Health checks are automatically exposed at `GET /api/health` and privacy-friendly Umami analytics are configured via `@nlabrazi/nuxt-layer`.

<a id="usage"></a>
### ▶️ Usage

```bash
# Start the Nuxt 4 development server (http://localhost:3000)
npm run dev

# Build and preview the production server
npm run build
npm run preview

# Or build and run with Docker Compose (requires ~/.npmrc secret and .env)
docker compose up -d --build
```

<a id="tests"></a>
### 🧪 Tests

```bash
# Lint & format check (Biome) and TypeScript typecheck
npm run check
npm run typecheck

# Run Playwright E2E test suite (navigation, pages, quote form)
npm run test:e2e
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTRIBUTING -->
<a id="contributing"></a>
# 🙌 Contributing

Contributions are welcome! Whether it is fixing a typo, refining responsive styles, or adding E2E test coverage, every contribution helps.

To contribute:
1. 🍴 Fork the repository
2. 🔧 Create a feature branch (`git checkout -b feat/my-feature`)
3. 💬 Commit your changes (`git commit -m "feat: add my feature"`)
4. 🚀 Push your branch (`git push origin feat/my-feature`)
5. 📨 Open a Pull Request

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- LICENSE -->
<a id="license"></a>
### 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for full details.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- CONTACT -->
<a id="contact"></a>
### 📬 Contact

- 💼 [LinkedIn][linkedin-url]
- 🌐 [Portfolio](https://www.nabster.dev/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- MARKDOWN LINKS & IMAGES -->
[contributors-shield]: https://img.shields.io/github/contributors/nlabrazi/lescale-gourmande.svg?style=for-the-badge
[contributors-url]: https://github.com/nlabrazi/lescale-gourmande/graphs/contributors
[forks-shield]: https://img.shields.io/github/forks/nlabrazi/lescale-gourmande.svg?style=for-the-badge
[forks-url]: https://github.com/nlabrazi/lescale-gourmande/network/members
[stars-shield]: https://img.shields.io/github/stars/nlabrazi/lescale-gourmande.svg?style=for-the-badge
[stars-url]: https://github.com/nlabrazi/lescale-gourmande/stargazers
[issues-shield]: https://img.shields.io/github/issues/nlabrazi/lescale-gourmande.svg?style=for-the-badge
[issues-url]: https://github.com/nlabrazi/lescale-gourmande/issues
[license-shield]: https://img.shields.io/badge/license-MIT-green?style=for-the-badge
[license-url]: LICENSE
[linkedin-shield]: https://img.shields.io/badge/-LinkedIn-black.svg?style=for-the-badge&logo=linkedin&colorB=555
[linkedin-url]: https://www.linkedin.com/in/nabil-labrazi/
[Nuxt.js]: https://img.shields.io/badge/Nuxt_4-00DC82?style=for-the-badge&logo=nuxtdotjs&logoColor=white
[Nuxt-url]: https://nuxt.com/
[Vue.js]: https://img.shields.io/badge/Vue_3-4FC08D?style=for-the-badge&logo=vuedotjs&logoColor=white
[Vue-url]: https://vuejs.org/
[TypeScript.io]: https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white
[TypeScript-url]: https://www.typescriptlang.org/
[NuxtUI.io]: https://img.shields.io/badge/Nuxt_UI_v4-00DC82?style=for-the-badge&logo=nuxtdotjs&logoColor=white
[NuxtUI-url]: https://ui.nuxt.com/
[TailwindCSS.io]: https://img.shields.io/badge/Tailwind_CSS_v4-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white
[TailwindCSS-url]: https://tailwindcss.com/
[Playwright.io]: https://img.shields.io/badge/Playwright-2EAD33?style=for-the-badge&logo=playwright&logoColor=white
[Playwright-url]: https://playwright.dev/
[Biome.io]: https://img.shields.io/badge/Biome-60A5FA?style=for-the-badge&logo=biome&logoColor=white
[Biome-url]: https://biomejs.dev/
[Docker.io]: https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white
[Docker-url]: https://www.docker.com/

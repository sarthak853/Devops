<div align="center">

# 🍯 Meadowgold Apiary — Raw Single-Origin Honey

**An editorial, artisanal single-page website built with pure HTML5 and CSS3 — zero JavaScript.**

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-0%25%20Pure%20CSS-D48817?style=for-the-badge)
![Responsive](https://img.shields.io/badge/Responsive-Mobile%20First-526743?style=for-the-badge)

<br />

<img src="images/hero-honey.jpg" alt="Raw golden honey drizzling from a wooden dipper into a glass jar" width="760" />

</div>

---

## ✨ Overview

**Meadowgold Apiary** is a clean, farm-to-table landing page designed for a small-batch raw honey producer. Every interactive feature—including navigation, accordions, and order confirmation feedback—is powered exclusively by semantic HTML and modern CSS.

### Key Highlights

- **100% Pure HTML & CSS** — Zero `<script>` tags, zero external UI frameworks, and zero build steps.
- **CSS-Only Mobile Drawer** — Responsive hamburger menu powered by `#nav-toggle:checked ~ .site-nav`.
- **Native FAQ Accordion** — Accessible `<details>` and `<summary>` disclosures styled with custom `+` / `−` indicators.
- **CSS `:target` Order Confirmation** — Submitting the harvest reservation form reveals `#order-confirmed` natively without JavaScript.
- **Editorial Apothecary Aesthetic** — Warm cream parchment, travertine sand, espresso ink, and golden amber accents paired with `Fraunces` and `Plus Jakarta Sans`.

---

## 🫙 Featured Honey Collection

| Wildflower Meadow Honey | Highland Buckwheat Honey | Acacia Blossom Reserve | Raw Honeycomb Frame |
| :---: | :---: | :---: | :---: |
| <img src="images/wildflower-honey.jpg" alt="Wildflower Meadow Honey jar" width="180" /> | <img src="images/buckwheat-honey.jpg" alt="Highland Buckwheat Honey jar" width="180" /> | <img src="images/acacia-honey.jpg" alt="Acacia Blossom Reserve jar" width="180" /> | <img src="images/raw-honeycomb.jpg" alt="Raw Honeycomb wooden frame" width="180" /> |
| **Summer Meadow • 350g** | **Highland Ridge • 350g** | **Riverbank Groves • 350g** | **Cut-Comb Box • 250g** |
| Apricot, chamomile, sweet clover | Roasted malt, molasses, dark fig | White blossom, vanilla bean, pear | Fresh beeswax, warm butter, nectar |
| **$18** | **$22** | **$20** | **$28** |

---

## 🎨 Design System & Palette

| Token | Hex | Usage |
| :--- | :--- | :--- |
| `--bg-cream` | `#FBF7F0` | Primary page background |
| `--bg-sand` | `#F3EBD9` | Alternating section surfaces & cards |
| `--bg-espresso` | `#231B13` | Header bar, dark bundle card, footer & primary ink |
| `--honey-gold` | `#D48817` | Brand hexagon emblem & accent borders |
| `--honey-deep` | `#A35F06` | Primary CTA buttons, eyebrows & active focus rings |
| `--honey-amber` | `#E6AB3C` | Highlights on dark espresso surfaces |
| `--sage` | `#526743` | Botanical tags & confirmation indicators |

- **Display Font:** `Fraunces` (fallback: `Georgia, serif`)
- **Body Font:** `Plus Jakarta Sans` (fallback: system sans-serif stack)
- **Breakpoints:** `1024px` (tablet grids), `860px` (stacked hero & footer), `720px` (mobile navigation drawer)

---

## 📁 Project Structure

```text
.
├── index.html                 # Semantic single-page markup
├── styles.css                 # Responsive design system & pure CSS interactions
├── README.md                  # Repository documentation
└── images/
    ├── hero-honey.jpg         # Editorial hero photograph
    ├── wildflower-honey.jpg   # Wildflower Meadow Honey product photo
    ├── buckwheat-honey.jpg    # Highland Buckwheat Honey product photo
    ├── acacia-honey.jpg       # Acacia Blossom Reserve product photo
    └── raw-honeycomb.jpg      # Raw Honeycomb Frame product photo
```

---

## 🚀 Getting Started

### Option 1: Open Directly
Clone the repository and open `index.html` in any modern browser:

```bash
git clone https://github.com/sarthak853/Devops.git
cd Devops
```

Double-click `index.html` (or open it with your browser).

### Option 2: Run a Local Static Server

```bash
# Python 3
python -m http.server 8000

# Or Node.js
npx serve .
```

Then visit `http://localhost:8000`.

---

<div align="center">
  <sub>Crafted with pure HTML5 &amp; CSS3 for <strong>Meadowgold Apiary</strong>.</sub>
</div>

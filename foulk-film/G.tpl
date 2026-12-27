<!doctype html>
<html lang="ar" dir="rtl">
<head>
  <meta name="format-detection" content="telephone=no" />
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>{{guideTitle}}</title>
  <style>
    :root {
      --bg: #e4e5e2;
      --card: #dddedc;
      --soft: rgba(17, 17, 17, 0.035);
      --ink: #111111;
      --muted: #666666;
      --teal: #116c51;
      --teal-dark: #1b3b2f;
      --gold: #e5c644;
      --line: rgba(17, 17, 17, 0.16);
    }

    html { scroll-behavior: smooth; background: var(--bg); }

    body {
      margin: 0;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      color: var(--ink);
      background:
        repeating-radial-gradient(circle at 12% 18%, rgba(17, 17, 17, 0.022) 0 0.8px, transparent 0.8px 3.2px),
        repeating-radial-gradient(circle at 82% 74%, rgba(255, 255, 255, 0.28) 0 1px, transparent 1px 5px),
        var(--bg);
      -webkit-font-smoothing: antialiased;
      overflow-x: hidden;
    }

    #ff *, #ff *::before, #ff *::after { box-sizing: border-box; }

    #ff .prog {
      position: sticky;
      top: 0;
      z-index: 60;
      height: 3px;
      width: 0%;
      background: linear-gradient(90deg, var(--teal), var(--gold));
      transition: width 0.14s linear;
    }

    #ff .wrap {
      max-width: 1120px;
      margin: 0 auto;
      padding: 20px 20px 56px;
    }

    /* شريط علوي خفيف */
    #ff .topbar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      margin-bottom: 12px;
    }

    /* عنوان الماستر كلاس بدون بوكس في الأعلى */
    #ff .page-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px 16px;
      flex-wrap: wrap;
      margin: 6px 0 14px;
      padding: 4px 2px 12px;
      border-bottom: 1px solid var(--line);
    }
    #ff .page-head h1 {
      margin: 0;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: clamp(1.05rem, 1.45vw, 1.24rem);
      font-weight: 800;
      line-height: 1.3;
      color: var(--ink);
    }
    #ff .cohort-toggle {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 6px 13px;
      border-radius: 999px;
      border: 1px solid var(--line);
      background: var(--card);
      color: var(--ink);
      font: inherit;
      font-size: 0.78rem;
      font-weight: 700;
      cursor: pointer;
      transition: background-color 0.14s ease, border-color 0.14s ease, transform 0.14s ease;
    }
    #ff .cohort-toggle:hover {
      background: #ffffff;
      border-color: var(--ink);
      transform: translateY(-1px);
    }
    #ff .cohort-dot {
      width: 7px;
      height: 7px;
      border-radius: 999px;
      background: var(--teal);
    }

    #ff .brand {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      text-decoration: none;
      color: var(--ink);
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-weight: 800;
      font-size: 1rem;
    }

    #ff .logo {
      width: 34px;
      height: 34px;
      border-radius: 9px;
      background: var(--card);
      border: 1.5px solid var(--ink);
      color: var(--ink);
      display: grid;
      place-items: center;
      padding: 5px;
    }

    /* شبكة رئيسية: عمود جانبي يمين (هيرو + تفاصيل + تسجيل) وعمود محتوى يسار */
    #ff .layout {
      display: grid;
      grid-template-columns: minmax(300px, 360px) minmax(0, 1fr);
      gap: 22px;
      align-items: start;
    }

    #ff .rail {
      display: flex;
      flex-direction: column;
      gap: 18px;
      position: sticky;
      top: 18px;
    }

    #ff .main {
      display: flex;
      flex-direction: column;
      gap: 18px;
    }

    /* كروت بسيطة وهادئة بإطار رفيع */
    #ff .box {
      background: var(--card);
      border: 1.5px solid var(--ink);
      border-radius: 18px;
      padding: 24px 26px;
      box-shadow: 0 3px 0 rgba(17, 17, 17, 0.08);
    }

    /* كارت الهيرو مع شريط الكلاكيت */
    #ff .hero-card {
      padding: 0;
      overflow: hidden;
    }

    #ff .clapper-stripe {
      height: 10px;
      background: repeating-linear-gradient(
        -55deg,
        var(--ink) 0 10px,
        #ffffff 10px 20px
      );
      border-bottom: 1.5px solid var(--ink);
    }
    #ff .hero-kicker {
      display: block;
      font-size: 0.76rem;
      font-weight: 700;
      color: var(--teal);
      margin-bottom: 4px;
    }

    #ff .hero-body {
      padding: 22px 24px 24px;
    }

    #ff .hero-card h1 {
      margin: 0 0 7px;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: clamp(0.92rem, 1.08vw, 1.02rem);
      font-weight: 800;
      line-height: 1.32;
      color: var(--ink);
    }

    #ff .status-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 4px 12px;
      border-radius: 999px;
      border: 1px solid var(--line);
      background: var(--soft);
      font-size: 0.82rem;
      font-weight: 700;
      color: var(--ink);
    }

    #ff .sec-marker {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      padding: 2px 10px;
      border-radius: 999px;
      border: 1px solid var(--ink);
      background: #ffffff;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.72rem;
      font-weight: 700;
      color: var(--ink);
      margin-bottom: 10px;
    }
    #ff .sec-marker i {
      width: 6px;
      height: 6px;
      border-radius: 999px;
      background: var(--gold);
      display: inline-block;
    }

    #ff h3 {
      margin: 0 0 14px;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 1.18rem;
      font-weight: 800;
      color: var(--ink);
    }

    /* شريط تفاصيل الدورة مع شريط كلاكيت ومؤشر المقاعد */
    #ff .mini-strip {
      background: var(--card);
      border: 1.5px solid var(--ink);
      border-radius: 16px;
      overflow: hidden;
      margin-bottom: 18px;
      box-shadow: 0 3px 0 rgba(17, 17, 17, 0.08);
      font-size: 0.8rem;
    }
    #ff .mini-clapper {
      height: 3px;
      background: linear-gradient(90deg, var(--teal), rgba(28, 91, 72, 0.15));
      border-bottom: 0;
    }
    #ff .mini-body {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px 16px;
      flex-wrap: wrap;
      padding: 15px 18px 17px;
    }
    #ff .mini-items {
      display: flex;
      align-items: center;
      gap: 8px 10px;
      flex-wrap: wrap;
    }
    #ff .mini-item {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      color: var(--muted);
      padding: 3px 8px;
      border-radius: 8px;
      background: var(--soft);
      border: 1px solid var(--line);
    }
    #ff .mini-item b { color: var(--ink); font-weight: 700; }
    #ff .mini-item.is-alert {
      background: rgba(229, 198, 68, 0.24);
      border-color: var(--ink);
      color: var(--ink);
      font-weight: 700;
    }
    #ff .seat-meter {
      display: inline-flex;
      align-items: center;
      gap: 6px;
    }
    #ff .seat-segs {
      display: inline-flex;
      align-items: center;
      gap: 2.5px;
      height: 7px;
    }
    #ff .seat-segs i {
      display: block;
      width: 5.5px;
      height: 5.5px;
      border-radius: 999px;
      background: var(--teal);
    }
    #ff .seat-segs i.taken {
      background: rgba(20, 20, 20, 0.22);
    }
    #ff .mini-tz {
      display: inline-flex;
      align-items: center;
      gap: 6px;
    }
    #ff .mini-tz select {
      appearance: none;
      -webkit-appearance: none;
      padding: 5px 12px 5px 28px;
      border-radius: 8px;
      border: 1px solid var(--line);
      background-color: var(--soft);
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12' fill='none'%3E%3Cpath d='M2.5 4.5L6 8L9.5 4.5' stroke='%23141414' stroke-width='1.5' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: left 10px center;
      color: var(--ink);
      font: inherit;
      font-size: 0.78rem;
    }

    /* العد التنازلي والتسجيل */
    #ff .cd-title {
      font-size: 0.86rem;
      font-weight: 700;
      color: var(--muted);
      margin-bottom: 8px;
    }

    #ff .cd-grid {
      display: grid;
      grid-template-columns: repeat(4, minmax(0, 74px));
      justify-content: center;
      gap: 8px;
      margin: 0 auto 16px;
    }

    #ff .cd-grid > div {
      background: var(--soft);
      border: 1px solid var(--line);
      border-radius: 10px;
      padding: 7px 6px;
      min-height: 54px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 2px;
      text-align: center;
    }

    #ff .cd-grid b { display: block; font-size: 1rem; line-height: 1.2; font-variant-numeric: tabular-nums; color: var(--teal); }
    #ff .cd-grid span { font-size: 0.7rem; line-height: 1.2; color: var(--muted); }

    #ff .seats { display: flex; flex-wrap: wrap; gap: 5px; margin-bottom: 12px; }
    #ff .seats i { display: block; width: 18px; height: 6px; border-radius: 999px; background: var(--teal); }
    #ff .seats i.taken { background: rgba(10, 10, 10, 0.16); }

    #ff .rg { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; margin-bottom: 12px; }
    #ff .rg button {
      padding: 8px;
      border-radius: 10px;
      border: 1px solid var(--line);
      background: var(--soft);
      color: var(--muted);
      font: inherit;
      font-size: 0.8rem;
      font-weight: 600;
      cursor: pointer;
    }
    #ff .rg button[aria-checked="true"] {
      background: var(--gold);
      border-color: var(--ink);
      color: var(--ink);
      font-weight: 700;
    }

    #ff .price-row { display: flex; align-items: baseline; gap: 8px; margin-bottom: 2px; }
    #ff .price-row b { font-size: 1.65rem; font-family: "IBM Plex Sans Arabic", sans-serif; }
    #ff .price-note { margin: 0 0 14px; font-size: 0.82rem; color: var(--muted); text-align: center; }

    #ff .cta {
      width: 100%;
      padding: 12px 16px;
      border-radius: 999px;
      border: 1px solid var(--teal-dark);
      background: var(--teal);
      color: #ffffff;
      font: inherit;
      font-weight: 700;
      font-size: 0.94rem;
      cursor: pointer;
    }
    #ff .cta:hover, #ff .cta:active { background: #1b3b2f; }

    #ff .ask {
      display: block;
      margin-top: 10px;
      text-align: center;
      color: var(--muted);
      font-size: 0.84rem;
      text-decoration: none;
    }
    #ff .ask:hover { color: var(--ink); text-decoration: underline; }

    /* نصوص المحتوى */
    #ff .box p {
      margin: 0 0 12px;
      font-size: 0.96rem;
      line-height: 1.85;
      color: #1f2421;
    }
    #ff .box p:last-child { margin-bottom: 0; }

    /* هل الماستر كلاس مناسب لك؟ */
    #ff .fit-sub {
      margin: -6px 0 16px !important;
      font-size: 0.9rem !important;
      color: var(--muted) !important;
    }

    #ff .fit-q { margin-bottom: 16px; }
    #ff .fit-q:last-of-type { margin-bottom: 0; }
    #ff .fit-q-title {
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.94rem;
      font-weight: 700;
      margin-bottom: 10px;
    }

    #ff .fit-opts { display: flex; flex-wrap: wrap; gap: 8px; }
    #ff .fit-btn {
      padding: 9px 14px;
      border-radius: 10px;
      border: 1px solid var(--line);
      background: var(--soft);
      color: var(--ink);
      font: inherit;
      font-size: 0.86rem;
      cursor: pointer;
      transition: background-color 0.14s ease, border-color 0.14s ease;
    }
    #ff .fit-btn:hover { border-color: var(--ink); }
    #ff .fit-btn[aria-pressed="true"] {
      background: var(--teal);
      border-color: var(--teal-dark);
      color: #ffffff;
      font-weight: 600;
    }

    #ff .fit-reply {
      margin-top: 14px;
      padding: 12px 14px;
      border-radius: 12px;
      background: var(--soft);
      border: 1px solid var(--line);
      font-size: 0.9rem;
      display: none;
    }
    #ff .fit-reply.show { display: block; }

    /* المحاور */
    #ff .axes-list {
      list-style: none;
      margin: 0;
      padding: 0;
      counter-reset: axis;
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 10px;
    }
    #ff .axes-list li {
      counter-increment: axis;
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 11px 13px;
      border-radius: 12px;
      border: 1px solid var(--line);
      background: var(--soft);
      font-size: 0.9rem;
    }
    #ff .axes-list li::before {
      content: counter(axis) ".";
      flex: 0 0 auto;
      color: var(--teal);
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.84rem;
      font-weight: 800;
    }

    /* المحاضر */
    #ff .speaker-card { display: grid; grid-template-columns: minmax(0, 1fr) 132px; gap: 18px; align-items: start; }
    #ff .speaker-badge {
      display: inline-block;
      background: var(--gold);
      color: var(--ink);
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-style: normal;
      font-weight: 800;
      font-size: 1.02rem;
      line-height: 1.35;
      padding: 4px 12px;
      border-radius: 7px;
      margin-bottom: 10px;
    }
    #ff .speaker-site-card {
      margin-top: 14px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      padding: 14px 18px;
      border-radius: 12px;
      border: 1.5px solid var(--teal-dark);
      background: #ffffff;
      text-decoration: none;
      color: var(--ink);
      transition: background-color 0.15s ease, transform 0.15s ease;
    }
    #ff .speaker-site-card:hover {
      background: var(--teal);
      border-color: var(--teal-dark);
      color: #ffffff;
      transform: translateY(-1px);
    }
    #ff .speaker-site-card:hover .speaker-site-title,
    #ff .speaker-site-card:hover .speaker-site-url,
    #ff .speaker-site-card:hover .speaker-site-arrow {
      color: #ffffff;
    }
    #ff .speaker-site-card:active,
    #ff .speaker-site-card:focus-visible {
      background: var(--teal);
      border-color: var(--teal-dark);
      color: #ffffff;
      transform: translateY(0);
    }
    #ff .speaker-site-card:active .speaker-site-title,
    #ff .speaker-site-card:active .speaker-site-url,
    #ff .speaker-site-card:active .speaker-site-arrow,
    #ff .speaker-site-card:focus-visible .speaker-site-title,
    #ff .speaker-site-card:focus-visible .speaker-site-url,
    #ff .speaker-site-card:focus-visible .speaker-site-arrow {
      color: #ffffff;
    }
    #ff .speaker-site-text {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 2px;
      text-align: right;
    }
    #ff .speaker-site-title {
      font-size: 0.96rem;
      font-weight: 700;
      color: var(--ink);
      line-height: 1.35;
    }
    #ff .speaker-site-url {
      font-size: 0.84rem;
      font-weight: 500;
      color: var(--muted);
      direction: ltr;
    }
    #ff .speaker-site-arrow {
      flex: 0 0 auto;
      color: var(--teal-dark);
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }
    #ff .speaker-photo {
      width: 132px;
      height: 158px;
      object-fit: cover;
      border-radius: 14px;
      border: 1px solid var(--line);
      box-shadow: none;
      background: var(--soft);
    }

    /* كاليندر مدمج بدون إحساس صندوق داخل صندوق */
    #ff .cal-box {
      max-width: 520px;
      margin: 0 auto;
      background: transparent;
    }
    #ff .cal-stripe { display: none; }
    #ff .cal-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 0 10px;
      background: transparent;
    }
    #ff .cal-month {
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-weight: 800;
      font-size: 0.96rem;
      color: var(--ink);
    }
    #ff .cal-nav {
      width: 28px;
      height: 28px;
      border-radius: 999px;
      border: 1px solid var(--line);
      background: var(--soft);
      color: var(--ink);
      cursor: pointer;
      font-weight: 700;
      display: grid;
      place-items: center;
    }
    #ff .cal-nav:disabled {
      opacity: 0.35;
      cursor: default;
    }
    #ff .cal-grid {
      display: grid;
      grid-template-columns: repeat(7, 1fr);
      gap: 4px;
      padding: 0 0 10px;
      text-align: center;
    }
    #ff .cal-dow {
      font-size: 0.68rem;
      font-weight: 700;
      color: var(--muted);
      padding-bottom: 6px;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
    #ff .cal-day {
      height: 34px;
      border-radius: 7px;
      font-size: 0.84rem;
      font-weight: 600;
      border: 1.5px solid transparent;
      background: transparent;
      color: var(--ink);
      display: grid;
      place-items: center;
      cursor: default;
    }
    #ff .cal-day.is-session {
      background: var(--teal);
      color: #ffffff;
      font-weight: 700;
      cursor: pointer;
    }
    #ff .cal-day.is-demo {
      background: var(--gold);
      color: var(--ink);
      font-weight: 800;
      cursor: pointer;
    }
    #ff .cal-day.is-deadline {
      background: #141414;
      color: #ffffff;
      border-color: #141414;
      border-radius: 999px;
      font-weight: 800;
      cursor: pointer;
    }
    #ff .cal-day.is-selected {
      border-color: var(--ink);
      box-shadow: 0 0 0 2px var(--gold);
    }
    #ff .cal-legend {
      display: flex;
      flex-wrap: wrap;
      justify-content: flex-end;
      gap: 12px;
      padding: 6px 0 10px;
      font-size: 0.76rem;
      color: var(--muted);
    }
    #ff .cal-legend span {
      display: inline-flex;
      align-items: center;
      gap: 5px;
    }
    #ff .cal-legend .lg-sq {
      width: 9px;
      height: 9px;
      border-radius: 2px;
      display: inline-block;
    }
    #ff .cal-legend .lg-ring {
      width: 9px;
      height: 9px;
      border-radius: 999px;
      border: 1.5px solid var(--ink);
      display: inline-block;
    }
    #ff .cal-active-info {
      padding: 10px 0 0;
      border-top: 1px solid var(--line);
      background: transparent;
      display: flex;
      flex-direction: column;
      gap: 2px;
    }
    #ff .cal-active-info strong {
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.84rem;
      color: var(--ink);
      font-weight: 400;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 4px 5px;
      line-height: 1.65;
    }
    #ff .cal-title-badge {
      display: inline-block;
      background: var(--gold);
      color: var(--ink);
      font-weight: 700;
      padding: 1px 7px;
      border-radius: 5px;
      margin-left: 2px;
      flex: 0 0 auto;
      white-space: nowrap;
    }
    #ff .cal-topics-wrap {
      --topic-gap: 18px;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 2px var(--topic-gap);
      overflow: hidden;
      flex: 1 1 auto;
      min-width: 0;
    }
    #ff .cal-topic-item {
      position: relative;
      max-width: 100%;
      overflow-wrap: anywhere;
      letter-spacing: -0.01em;
    }
    /* Center each dash in the gap. At a line start it falls outside the row. */
    #ff .cal-topic-item + .cal-topic-item::before {
      content: "–";
      position: absolute;
      inset-inline-end: 100%;
      inset-block: 0;
      width: var(--topic-gap);
      display: grid;
      place-items: center;
      color: var(--muted);
      font-size: 0.78rem;
    }
    @media (max-width: 640px) {
      #ff .cal-active-info strong {
        font-size: 0.79rem;
        gap: 3px 4px;
      }
      #ff .cal-topics-wrap {
        --topic-gap: 16px;
      }
    }
    #ff .cal-active-info small {
      font-size: 0.8rem;
      color: var(--muted);
    }

    /* الأسئلة الشائعة */
    #ff .faq details { border-bottom: 1px solid var(--line); padding: 12px 0; }
    #ff .faq details:last-child { border-bottom: 0; }
    #ff .faq summary { cursor: pointer; font-weight: 700; font-size: 0.94rem; list-style: none; }
    #ff .faq p { margin: 7px 0 0; color: var(--muted); font-size: 0.89rem; }

    /* الفوتر */
    #ff .end { background: var(--ink); color: var(--bg); padding: 22px 20px; margin-top: 24px; }
    #ff .end-inner { max-width: 1120px; margin: 0 auto; display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 12px; }
    #ff .soc { display: flex; gap: 8px; }
    #ff .soc a { padding: 6px 12px; border-radius: 999px; border: 1px solid rgba(238,241,236,0.28); color: var(--bg); text-decoration: none; font-size: 0.82rem; }
    #ff .soc a:hover { border-color: var(--gold); color: var(--gold); }
    #ff .tax { color: rgba(238,241,236,0.72); font-size: 0.82rem; }

    @media (max-width: 940px) {
      #ff .layout { grid-template-columns: 1fr; }
      #ff .rail { position: static; }
    }
    @media (max-width: 640px) {
      #ff .axes-list, #ff .speaker-card, #ff .sessions-grid { grid-template-columns: 1fr; }
      #ff .speaker-photo { width: 100%; max-width: 220px; height: auto; aspect-ratio: 4 / 5; }
    }

    /* مطابقة دقيقة لروح وبساطة الصورة */
    #ff .wrap {
      max-width: 820px;
      margin: 0 auto;
      padding: 28px 20px 64px;
    }

    #ff .topbar {
      justify-content: flex-start;
      margin-bottom: 18px;
    }

    #ff .page-head {
      flex-direction: row;
      align-items: center;
      justify-content: space-between;
      text-align: right;
      border-bottom: 1px solid rgba(20, 20, 20, 0.14);
      padding: 12px 18px;
      min-height: 0;
      margin: 28px 0 24px;
      gap: 14px;
      background: rgba(255, 255, 255, 0.72);
      border-radius: 16px;
    }

    #ff .page-head h1 {
      font-size: clamp(1.35rem, 2.4vw, 1.85rem);
      letter-spacing: -0.02em;
      color: #0a0a0a;
    }

    #ff .cohort-toggle {
      background: #f6e39c;
      border: 1px solid rgba(17, 17, 17, 0.14);
      padding: 5px 14px;
      font-size: 0.8rem;
    }

    #ff .mini-strip {
      background: rgba(255, 255, 255, 0.82);
      border: 1px solid rgba(17, 17, 17, 0.14);
      border-radius: 16px;
      box-shadow: none;
      margin-bottom: 24px;
    }

    #ff .mini-clapper {
      display: none;
    }

    #ff .layout {
      display: flex;
      flex-direction: column;
      gap: 28px;
    }

    #ff .rail {
      position: static;
      width: 100%;
    }

    #ff .box {
      background: rgba(255, 255, 255, 0.86);
      border: 1px solid rgba(17, 17, 17, 0.14);
      border-radius: 20px;
      padding: 28px 30px;
      box-shadow: none;
      text-align: right;
    }

    #ff .sec-marker {
      background: #ffffff;
      border: 1px solid rgba(17, 17, 17, 0.16);
      padding: 3px 12px;
      font-size: 0.74rem;
      margin-bottom: 10px;
    }

    #ff h3 {
      font-size: 1.45rem;
      margin-bottom: 14px;
      text-align: right;
    }

    #ff #ffAbout p,
    #ff .speaker-card p {
      text-align: right;
      max-width: 68ch;
      margin: 0 auto 12px;
      color: #262927;
    }

    #ff .cd-grid {
      max-width: 440px;
      margin: 0 auto 16px;
    }

    #ff .seats {
      justify-content: center;
    }

    #ff .rg {
      max-width: 360px;
      margin: 0 auto 14px;
    }

    #ff .price-row {
      justify-content: center;
    }

    #ff .cta {
      max-width: 280px;
      margin: 0 auto;
      display: block;
    }

    #ff .axes-list {
      text-align: right;
      gap: 10px;
    }

    #ff .axes-list li {
      background: #ffffff;
      border: 1px solid rgba(17, 17, 17, 0.12);
    }

    #ff .speaker-card {
      grid-template-columns: minmax(0, 1fr) 128px;
      text-align: right;
    }

    #ff .faq {
      text-align: right;
    }

    #ff .end {
      background: #141414;
      color: #f2f2ef;
      padding: 28px 20px;
      margin-top: 44px;
    }

    #ff .end-inner {
      max-width: 820px;
      flex-direction: column;
      gap: 10px;
      text-align: center;
    }


    /* نويز وتكستشر مطابق للصورة (ورق مطفأ + حبيبات دقيقة جداً) */
    :root {
      --bg: #e7e7e4;
    }
    html, body {
      background-color: #e7e7e4;
    }
    body {
      background-image:
        radial-gradient(circle at 50% 0%, rgba(255, 255, 255, 0.52) 0%, rgba(255, 255, 255, 0) 68%),
        repeating-linear-gradient(
          0deg,
          rgba(17, 17, 17, 0.012) 0px,
          rgba(17, 17, 17, 0.012) 1px,
          transparent 1px,
          transparent 4px
        ),
        repeating-linear-gradient(
          90deg,
          rgba(255, 255, 255, 0.18) 0px,
          rgba(255, 255, 255, 0.18) 1px,
          transparent 1px,
          transparent 5px
        );
    }
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 45;
      opacity: 0.34;
      mix-blend-mode: multiply;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='180' viewBox='0 0 180 180'%3E%3Cfilter id='g'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='1.15' numOctaves='4' stitchTiles='stitch'/%3E%3CfeColorMatrix type='matrix' values='0 0 0 0 0.14  0 0 0 0 0.14  0 0 0 0 0.12  0 0 0 0.22 0'/%3E%3C/filter%3E%3Crect width='180' height='180' filter='url(%23g)'/%3E%3C/svg%3E");
      background-repeat: repeat;
      background-size: 180px 180px;
    }

  
    :root {
      --bg: #e6e6e3;
      --card: #ffffff;
      --soft: #f5f5f3;
      --ink: #141414;
      --muted: #5c5e5a;
      --teal: #116c51;
      --teal-dark: #1b3b2f;
      --gold: #e5c644;
      --line: rgba(20, 20, 20, 0.12);
    }

    html, body {
      background-color: #e6e6e3;
      color: #141414;
    }

    body {
      background-image:
        radial-gradient(ellipse 85% 45% at 50% 0%, rgba(255, 255, 255, 0.55) 0%, rgba(230, 230, 227, 0) 100%),
        linear-gradient(180deg, #ecece9 0%, #e5e5e2 55%, #e2e2df 100%);
    }

    body::before {
      content: "";
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 45;
      opacity: 0.42;
      mix-blend-mode: multiply;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='200' height='200' viewBox='0 0 200 200'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.95' numOctaves='3' stitchTiles='stitch'/%3E%3CfeColorMatrix type='matrix' values='0 0 0 0 0.12  0 0 0 0 0.12  0 0 0 0 0.10  0 0 0 0.14 0'/%3E%3C/filter%3E%3Crect width='200' height='200' filter='url(%23n)'/%3E%3C/svg%3E");
      background-repeat: repeat;
      background-size: 200px 200px;
    }

    #ff .cohort-toggle {
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.16);
      color: #141414;
    }
    #ff .cohort-dot {
      background: #e5c644;
      box-shadow: 0 0 0 0 rgba(229, 198, 68, 0.75);
      animation: ffLiveGoldPulse 2s infinite;
    }
    @keyframes ffLiveGoldPulse {
      0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(229, 198, 68, 0.75); }
      70% { transform: scale(1); box-shadow: 0 0 0 6px rgba(229, 198, 68, 0); }
      100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(229, 198, 68, 0); }
    }

    #ff .mini-strip {
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.12);
      box-shadow: 0 2px 8px rgba(20, 20, 20, 0.04);
    }

    #ff .mini-item {
      background: #f5f5f3;
      border-color: rgba(20, 20, 20, 0.1);
    }

    #ff .mini-item.is-alert {
      background: #f5f5f3;
      border-color: rgba(20, 20, 20, 0.14);
      color: var(--ink);
      font-weight: 600;
    }

    #ff .box {
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.12);
      box-shadow: 0 2px 10px rgba(20, 20, 20, 0.04);
    }

    #ff .axes-list li {
      background: #f7f7f5;
      border: 1px solid rgba(20, 20, 20, 0.1);
    }

    #ff .cd-grid > div {
      background: #f5f5f3;
      border-color: rgba(20, 20, 20, 0.1);
    }

    #ff .rg button {
      background: #f5f5f3;
      border-color: rgba(20, 20, 20, 0.12);
      color: #141414;
    }

    #ff .rg button[aria-checked="true"] {
      background: #e5c644;
      border-color: #141414;
      color: #141414;
    }

    #ff .speaker-badge {
      background: #e5c644;
      color: #141414;
    }

  
    #ff .topbar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      margin-bottom: 18px;
    }
    #ff .home-back {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 13px;
      border-radius: 999px;
      border: 1px solid rgba(20, 20, 20, 0.16);
      background: #ffffff;
      color: #141414;
      text-decoration: none;
      font-size: 0.8rem;
      font-weight: 700;
    }
    #ff .home-back:hover {
      border-color: #141414;
      background: #f5f5f3;
    }

  
    /* مطابقة خلفية ونويز fff2-noise-019-v4.html */
    :root {
      --film-noise-svg: url("data:image/svg+xml,%3Csvg viewBox='0 0 240 240' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='foulkNoise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='1.05' numOctaves='4' stitchTiles='stitch'/%3E%3CfeColorMatrix type='matrix' values='0 0 0 0 0.04  0 0 0 0 0.04  0 0 0 0 0.04  0 0 0 2.5 -0.85'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23foulkNoise)'/%3E%3C/svg%3E");
      --bg: #f8f9f8;
    }
    html {
      background-color: #ffffff;
    }
    body {
      background-color: #ffffff;
      background-image:
        radial-gradient(circle at 50% 10%, rgba(255, 255, 255, 0.96) 0%, rgba(255, 255, 255, 0) 58%),
        radial-gradient(circle at 12% 18%, rgba(17, 108, 81, 0.055) 0%, transparent 44%),
        radial-gradient(circle at 88% 46%, rgba(229, 198, 68, 0.085) 0%, transparent 46%),
        linear-gradient(180deg, #ffffff 0%, #f8f9f8 46%, #edf0ed 82%, #ffffff 100%);
    }
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      z-index: 0;
      pointer-events: none;
      background-image: var(--film-noise-svg);
      background-repeat: repeat;
      background-size: 180px 180px;
      opacity: 0.19;
      mix-blend-mode: multiply;
    }
    #ff {
      position: relative;
      z-index: 10;
    }

  
    #ff .faq-wa {
      margin-top: 26px;
      padding-top: 18px;
      border-top: 1px solid rgba(20, 20, 20, 0.1);
      text-align: center;
    }
    #ff .faq-wa a {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 8px 18px;
      border-radius: 999px;
      border: 1px solid rgba(17, 108, 81, 0.25);
      background: rgba(17, 108, 81, 0.06);
      color: var(--teal);
      font-size: 0.88rem;
      font-weight: 700;
      text-decoration: none;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    #ff .faq-wa a:hover {
      background: rgba(17, 108, 81, 0.12);
      border-color: var(--teal);
    }

  
    #ff .page-head h1.page-title-two-lines {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 4px;
      line-height: 1.3;
      margin: 0;
      padding-right: 0;
      border-right: none;
    }
    #ff .page-head .title-line--sub {
      font-size: clamp(1.04rem, 1.55vw, 1.24rem);
      font-weight: 600;
      color: var(--muted);
      letter-spacing: -0.01em;
    }
    #ff .page-head .title-line--top,
    #ff .page-head .title-line--mid,
    #ff .page-head .title-line--accent {
      font-size: clamp(1.24rem, 2.15vw, 1.66rem);
      font-weight: 700;
      color: #0a0a0a;
      letter-spacing: -0.015em;
    }
    @media (max-width: 640px) {
      #ff .page-head {
        flex-direction: column;
        align-items: flex-start;
        padding: 12px 14px;
      }
    }

  
    #ff .buy-meta {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px 12px;
      flex-wrap: wrap;
      padding-bottom: 14px;
      margin-bottom: 16px;
      border-bottom: 1px solid rgba(20, 20, 20, 0.1);
      font-size: 0.78rem;
    }
    #ff .buy-meta-items {
      display: flex;
      align-items: center;
      gap: 8px;
      flex-wrap: wrap;
    }
    #ff .ext-note {
      margin-top: 10px !important;
      font-size: 0.86rem !important;
      color: var(--muted) !important;
    }
    #ff .ext-note a {
      color: var(--teal);
      font-weight: 700;
      text-decoration: none;
      border-bottom: 1px solid rgba(17, 108, 81, 0.35);
    }
    #ff .ext-note a:hover {
      border-bottom-color: var(--teal);
    }

  
    #ff .reviews-callout {
      margin-top: 18px;
      padding: 18px 20px;
      border-radius: 16px;
      border: 1px solid rgba(20, 20, 20, 0.14);
      background: #f7f7f5;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      flex-wrap: wrap;
    }
    #ff .reviews-callout-text {
      flex: 1 1 320px;
      min-width: 0;
    }
    #ff .reviews-callout strong {
      display: block;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.98rem;
      font-weight: 800;
      color: var(--ink);
      margin-bottom: 5px;
    }
    #ff .reviews-callout p {
      margin: 0 !important;
      font-size: 0.88rem !important;
      line-height: 1.75 !important;
      color: var(--muted) !important;
    }
    #ff .reviews-btn {
      flex: 0 0 auto;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 10px 18px;
      border-radius: 999px;
      border: 1px solid var(--teal-dark);
      background: var(--teal);
      color: #ffffff;
      font-family: "IBM Plex Sans Arabic", sans-serif;
      font-size: 0.84rem;
      font-weight: 700;
      text-decoration: none;
      white-space: nowrap;
      transition: background-color 0.15s ease, transform 0.15s ease;
    }
    #ff .reviews-btn:hover, #ff .reviews-btn:active {
      background: #1b3b2f;
      transform: translateY(-1px);
    }

    #ff .page-head-stack {
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 10px;
    }
    #ff .page-head {
      background: transparent !important;
      border: none !important;
      border-bottom: 1px solid rgba(20, 20, 20, 0.14) !important;
      border-radius: 0 !important;
      padding: 4px 2px 16px !important;
    }
    #ff .cohort-toggle {
      background: transparent !important;
      border: none !important;
      padding: 0 !important;
      font-size: 0.84rem !important;
      color: var(--teal) !important;
      border-radius: 0 !important;
    }
    #ff .cohort-toggle:hover {
      transform: none !important;
      text-decoration: underline;
    }

    html, body, #ff, #ff *, #ff *::before, #ff *::after, #ff button, #ff select, #ff input {
      font-family: "IBM Plex Sans Arabic", sans-serif !important;
    }
    #ff .page-head .title-line--top,
    #ff .page-head .title-line--mid,
    #ff .page-head .title-line--accent {
      font-weight: 700 !important;
    }
    #ff h3, #ff .speaker-badge, #ff .price-row b, #ff .cal-month {
      font-weight: 700 !important;
    }


    #ff .seat-bars {
      display: grid;
      grid-template-columns: repeat(10, minmax(0, 1fr));
      gap: 6px;
      margin: 8px 0 14px;
    }
    #ff .seat-bars i {
      display: block;
      height: 7px;
      border-radius: 999px;
      background: var(--teal);
    }
    #ff .seat-bars i.taken {
      background: rgba(20, 20, 20, 0.16);
    }
    #ff .seat-legend {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      font-size: 0.76rem;
      color: var(--muted);
      margin: -6px 0 14px;
    }
    #ff .seat-legend span {
      display: inline-flex;
      align-items: center;
      gap: 5px;
    }
    #ff .seat-legend .dot-avail {
      width: 12px;
      height: 6px;
      border-radius: 999px;
      background: var(--teal);
      display: inline-block;
    }
    #ff .seat-legend .dot-taken {
      width: 12px;
      height: 6px;
      border-radius: 999px;
      background: rgba(20, 20, 20, 0.18);
      display: inline-block;
    }

  
    /* صفحة المشاركين المسجلين - إضافات متسقة مع نفس الهوية */
    #ff .welcome-box {
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.12);
      border-radius: 20px;
      padding: 24px 28px;
      box-shadow: 0 2px 10px rgba(20, 20, 20, 0.04);
      margin-bottom: 24px;
    }
    #ff .welcome-top {
      display: flex;
      align-items: flex-start;
      justify-content: space-between;
      gap: 14px;
      flex-wrap: wrap;
      margin-bottom: 10px;
    }
    #ff .welcome-badge {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 4px 12px;
      border-radius: 999px;
      background: rgba(17, 108, 81, 0.09);
      border: 1px solid rgba(17, 108, 81, 0.25);
      color: var(--teal);
      font-size: 0.78rem;
      font-weight: 700;
    }
    #ff .welcome-badge i {
      width: 7px;
      height: 7px;
      border-radius: 999px;
      background: var(--teal);
      display: inline-block;
    }
    #ff .quick-links {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      margin-top: 16px;
    }
    #ff .quick-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 7px 14px;
      border-radius: 999px;
      border: 1px solid rgba(20, 20, 20, 0.14);
      background: #f5f5f3;
      color: var(--ink);
      text-decoration: none;
      font-size: 0.82rem;
      font-weight: 700;
      transition: background-color 0.15s ease, border-color 0.15s ease, color 0.15s ease;
    }
    #ff .quick-pill:hover, #ff .quick-pill:active {
      background: #1b3b2f;
      border-color: #1b3b2f;
      color: #ffffff;
    }
    #ff .summary-bar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 10px 14px;
      flex-wrap: wrap;
      padding: 14px 18px;
      border-radius: 16px;
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.12);
      margin-bottom: 24px;
      font-size: 0.82rem;
    }
    #ff .summary-pills {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }
    #ff .summary-pill {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      padding: 4px 10px;
      border-radius: 8px;
      background: #f5f5f3;
      border: 1px solid rgba(20, 20, 20, 0.1);
      color: var(--muted);
    }
    #ff .summary-pill b {
      color: var(--ink);
      font-weight: 700;
    }
    #ff .rules-grid {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 12px;
      margin-top: 8px;
    }
    #ff .rule-card {
      padding: 16px 18px;
      border-radius: 14px;
      background: #f7f7f5;
      border: 1px solid rgba(20, 20, 20, 0.11);
    }
    #ff .rule-card-head {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 6px;
      font-size: 0.94rem;
      font-weight: 700;
      color: var(--ink);
    }
    #ff .rule-num {
      width: 24px;
      height: 24px;
      border-radius: 7px;
      background: rgba(17, 108, 81, 0.12);
      border: 1px solid rgba(17, 108, 81, 0.35);
      color: var(--teal-dark);
      font-size: 0.76rem;
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      flex: 0 0 auto;
    }
    #ff .rule-card p {
      margin: 0 !important;
      font-size: 0.88rem !important;
      line-height: 1.75 !important;
      color: #323633 !important;
    }
    #ff .schedule-list {
      display: flex;
      flex-direction: column;
      gap: 10px;
      margin-top: 8px;
    }
    #ff .day-row {
      display: grid;
      grid-template-columns: 156px minmax(0, 1fr);
      gap: 12px 16px;
      align-items: center;
      padding: 15px 18px;
      border-radius: 14px;
      background: #f7f7f5;
      border: 1px solid rgba(20, 20, 20, 0.11);
      cursor: pointer;
      transition: border-color 0.15s ease, background-color 0.15s ease;
    }
    #ff .day-row:hover {
      border-color: rgba(17, 108, 81, 0.45);
      background: #ffffff;
    }
    #ff .day-row.is-active {
      border-color: var(--teal);
      background: rgba(17, 108, 81, 0.04);
    }
    #ff .day-meta strong {
      display: block;
      font-size: 0.94rem;
      font-weight: 700;
      color: var(--ink);
    }
    #ff .day-meta span {
      display: block;
      font-size: 0.79rem;
      color: var(--teal);
      font-weight: 600;
      margin-top: 2px;
    }
    #ff .day-topics {
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
    }
    #ff .topic-chip {
      display: inline-flex;
      align-items: center;
      padding: 4px 10px;
      border-radius: 999px;
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.12);
      font-size: 0.82rem;
      color: #1f2421;
    }
    #ff .day-btn {
      padding: 6px 12px;
      border-radius: 999px;
      border: 1px solid rgba(20, 20, 20, 0.14);
      background: #ffffff;
      color: var(--ink);
      font: inherit;
      font-size: 0.76rem;
      font-weight: 700;
      cursor: pointer;
      white-space: nowrap;
    }
    #ff .day-row.is-active .day-btn {
      background: var(--teal);
      border-color: var(--teal-dark);
      color: #ffffff;
    }
    #ff .cert-note {
      margin-top: 14px;
      padding: 16px 18px;
      border-radius: 14px;
      background: rgba(244, 214, 101, 0.18);
      border: 1px solid rgba(20, 20, 20, 0.14);
    }
    #ff .cert-note strong {
      display: block;
      font-size: 0.92rem;
      color: var(--ink);
      margin-bottom: 4px;
    }
    #ff .cert-note p {
      margin: 0 !important;
      font-size: 0.87rem !important;
      color: #262927 !important;
    }
    #ff .copy-toast {
      margin-top: 10px;
      font-size: 0.82rem;
      color: var(--teal);
      font-weight: 700;
      min-height: 1.2em;
    }
    #ff .extra-session-card {
      margin-top: 12px;
      padding: 18px 20px;
      border-radius: 14px;
      background: rgba(244, 214, 101, 0.22);
      border: 1px solid rgba(20, 20, 20, 0.22);
      display: flex;
      flex-direction: column;
      align-items: flex-start;
      gap: 8px;
    }
    #ff .extra-session-card .day-meta strong {
      font-size: 1.08rem;
      font-weight: 800;
      color: var(--ink);
    }
    #ff .extra-session-card .day-meta span {
      font-size: 0.88rem;
      font-weight: 700;
      color: var(--teal);
      margin-top: 4px;
    }
    #ff .extra-session-card .day-meta span {
      color: var(--ink);
    }
    #ff .extra-badge {
      display: inline-flex;
      align-items: center;
      padding: 3px 9px;
      border-radius: 999px;
      background: rgba(17, 108, 81, 0.14);
      border: 1px solid rgba(17, 108, 81, 0.35);
      color: var(--teal-dark);
      font-size: 0.74rem;
      font-weight: 700;
      margin-right: 6px;
    }
    @media (max-width: 700px) {
      #ff .extra-session-card { grid-template-columns: 1fr; }
    }
    @media (max-width: 700px) {
      #ff .rules-grid { grid-template-columns: 1fr; }
      #ff .day-row { grid-template-columns: 1fr; }
      #ff .day-btn { justify-self: start; }
    }
</style>

<meta name="robots" content="noindex,nofollow"></head>
<body>
  <div id="ff" dir="rtl" lang="ar">
    <div class="prog" id="ffProg"></div>

    <div class="wrap ff-guide">
      <div class="topbar" role="navigation" aria-label="التنقل الرئيسي">
        <a class="brand" href="{{home}}" data-home-link="true" aria-label="فُلك فيلم">
          <span class="logo" aria-hidden="true">
            {{brand_image}}
          </span>
        </a>
        <a class="home-back" href="{{home}}" data-home-link="true">{{M1}}</a>
      </div>

      <div class="page-head">
        <div class="page-head-stack">
          <h1 class="page-title-two-lines">
            <span class="title-line title-line--top">{{Gnew1}}</span>
            <span class="title-line title-line--sub">{{courseName}}</span>
          </h1>
          <button type="button" class="cohort-toggle" id="ffCohortBtn" aria-expanded="false" title="الانتقال إلى الجدول والمواعيد">
            <span class="cohort-dot" aria-hidden="true"></span>
            <span id="ffCohortLabel">{{Gnew2}} <b id="ffCohortNum">19</b></span>
          </button>
        </div>
      </div>

      <div class="summary-bar" aria-label="ملخص المواعيد">
        <div class="summary-pills">
          <span class="summary-pill">{{Gnew3}} <b id="ffDaysSummary">{{Gnew4}}</b></span>
          <span class="summary-pill">{{Gnew5}} <b>{{Gnew6}}</b></span>
          <span class="summary-pill">{{Gnew7}} <b>{{Gnew8}}</b></span>
        </div>
        <div class="mini-tz">
          <label id="ffTzLabel" for="ffTzSelect" style="position:absolute;width:1px;height:1px;overflow:hidden">{{M5}}</label>
          <select id="ffTzSelect" aria-label="تغيير التوقيت">
            <option value="Africa/Cairo">{{Gnew9}}</option>
            <option value="local">{{M7}}</option>
          </select>
        </div>
      </div>

      <main class="main">
        <section class="box" id="ffRules">
          <h3>{{Gnew10}}</h3>
          <div class="rules-grid">
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">1</span><span>{{Gnew11}}</span></div>
              <p>{{Gnew12}}</p>
            </div>
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">2</span><span>{{Gnew13}}</span></div>
              <p>{{Gnew14}}</p>
            </div>
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">3</span><span>{{Gnew15}}</span></div>
              <p>{{Gnew16}}</p>
            </div>
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">4</span><span>{{Gnew17}}</span></div>
              <p>{{Gnew18}}</p>
            </div>
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">5</span><span>{{Gnew19}}</span></div>
              <p>{{Gnew20}}</p>
            </div>
            <div class="rule-card">
              <div class="rule-card-head"><span class="rule-num">6</span><span>{{Gnew21}}</span></div>
              <p>{{Gnew22}} <strong>{{Gnew23}}</strong> {{Gnew24}}</p>
            </div>
          </div>
        </section>

        <section class="box" id="ffSchedule">
          <h3>{{Gnew25}}</h3>
          
          <div class="schedule-list" id="ffScheduleList"></div>
          <div class="extra-session-card" id="ffExtraSession">
            <div class="day-meta">
              <strong>{{extraTitle}}</strong>
              <span>{{Gnew26}}</span>
            </div>
          </div>
          <div class="cal-box" id="ffCalS" style="margin-top:22px;padding-top:18px;border-top:1px solid rgba(20,20,20,0.12);">
            <div class="cal-stripe" aria-hidden="true"></div>
            <div class="cal-head">
              <button type="button" class="cal-nav" id="ffCalPrev" aria-label="الشهر السابق"><svg viewBox="0 0 20 20" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M7 4l6 6-6 6"/></svg></button>
              <span class="cal-month" id="ffCalMonth">نوفمبر 2026</span>
              <button type="button" class="cal-nav" id="ffCalNext" aria-label="الشهر التالي"><svg viewBox="0 0 20 20" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M13 4l-6 6 6 6"/></svg></button>
            </div>
            <div class="cal-grid" id="ffCalGrid"></div>
            <div class="cal-legend">
              <span>{{M22}} <i class="lg-sq" style="background:#e5c644;border:1px solid #141414"></i></span>
              <span>{{M23}} <i class="lg-sq" style="background:#116c51"></i></span>
            </div>
            <div class="cal-active-info" id="ffCalInfo">
              <strong>
                <span class="cal-title-badge">{{Gnew27}}</span>
                <span class="cal-topics-wrap">
                  <span class="cal-topic-item">{{Gnew28}}</span>
                  <span class="cal-topic-item">{{Gnew29}}</span>
                  <span class="cal-topic-item">{{Gnew30}}</span>
                  <span class="cal-topic-item">{{Gnew31}}</span>
                </span>
              </strong>
              <small>الجمعة، 15 يناير 2027 · 7:00 م – 10:00 م بتوقيت مصر</small>
            </div>
            <div class="faq-wa">
              <a href="{{wa}}" target="_blank" rel="noopener">{{M28}}</a>
            </div>
          </div>
        </section>


      </main>
    </div>

    {{site_footer}}
  </div>

  <script>
    (() => {
      const cfg={{cfg}};
cfg.cohortNumber=cfg.cohort;
function describe(slot){
 const date=new Date(slot.start);
 const fmt=options=>date.toLocaleDateString('ar-EG-u-nu-latn',{timeZone:'Africa/Cairo',...options});
 slot.dow=fmt({weekday:'long'});
 slot.dateLabel=fmt({day:'numeric',month:'long',year:'numeric'});
}
cfg.extraSession=cfg.show;
const slots=[...cfg.sessions,cfg.show];
slots.forEach(describe);
cfg.months=[...new Set(slots.map(s=>s.date.slice(0,7)))].sort().map(key=>{
 const date=new Date(key+'-01T12:00:00Z'),year=date.getUTCFullYear(),month=date.getUTCMonth();
 return {key,year,month,title:date.toLocaleDateString('ar-EG-u-nu-latn',{month:'long',year:'numeric',timeZone:'Africa/Cairo'}),days:new Date(Date.UTC(year,month+1,0)).getUTCDate()}
});
document.querySelector('#ffExtraSession span').textContent=cfg.show.dow+'، '+cfg.show.dateLabel;


      let selectedDate = cfg.sessions[0].date;
      let monthIdx = 0;
      let tzMode = "Africa/Cairo";
      const root = document.getElementById("ff");
      const prog = document.getElementById("ffProg");

      window.addEventListener("scroll", () => {
        const h = document.documentElement.scrollHeight - window.innerHeight;
        prog.style.width = h > 0 ? `${Math.min(100, (window.scrollY / h) * 100)}%` : "0%";
      }, { passive: true });

      function formatTimeRange(){
 const slot=slots.find(s=>s.date===selectedDate)||slots[0];
 const local=tzMode==='local',timeZone=local?Intl.DateTimeFormat().resolvedOptions().timeZone:'Africa/Cairo';
 const fmt=t=>new Date(t).toLocaleTimeString('ar-EG-u-nu-latn',{timeZone,hour:'numeric',minute:'2-digit',hour12:true});
 return {range:fmt(slot.start)+' – '+fmt(slot.end),tzLabel:local?timeZone:'بتوقيت مصر'};
}


      const scheduleEl = document.getElementById("ffScheduleList");
      const extraEl = document.getElementById("ffExtraSession");
      function renderSchedule() {
        scheduleEl.innerHTML = cfg.sessions.map(s => {
          const active = s.date === selectedDate;
          return `
            <div class="day-row ${active ? "is-active" : ""}" data-date="${s.date}" role="button" tabindex="0" aria-pressed="${active}">
              <div class="day-meta">
                <strong>${s.title}</strong>
                <span>${s.dow}، ${s.dateLabel}</span>
              </div>
              <div class="day-topics">
                ${s.topics.map(tp => `<span class="topic-chip">${tp}</span>`).join("")}
              </div>
            </div>
          `;
        }).join("");

        scheduleEl.querySelectorAll(".day-row").forEach(row => {
          const pick = () => {
            selectedDate = row.dataset.date;
            monthIdx = cfg.months.findIndex(m=>selectedDate.startsWith(m.key));
            renderSchedule();
            renderCalendar();
          };
          row.addEventListener("click", pick);
          row.addEventListener("keydown", (e) => {
            if (e.key === "Enter" || e.key === " ") {
              e.preventDefault();
              pick();
            }
          });
        });

        if (extraEl && cfg.extraSession) {
          const isExtra = selectedDate === cfg.extraSession.date;
          extraEl.style.borderColor = isExtra ? "var(--ink)" : "rgba(20, 20, 20, 0.22)";
          extraEl.style.borderStyle = isExtra ? "solid" : "dashed";
          extraEl.style.cursor = "pointer";
          extraEl.onclick = () => {
            selectedDate = cfg.extraSession.date;
            monthIdx = cfg.months.findIndex(m=>selectedDate.startsWith(m.key));
            renderSchedule();
            renderCalendar();
          };
        }
      }

      const dows = ["السبت", "الأحد", "الإثنين", "الثلاثاء", "الأربعاء", "الخميس", "الجمعة"];
      function renderCalendar() {
        const t = formatTimeRange();
        const m = cfg.months[monthIdx] || cfg.months[0];
        document.getElementById("ffCalMonth").textContent = m.title;
        document.getElementById("ffCalPrev").disabled = monthIdx === 0;
        document.getElementById("ffCalNext").disabled = monthIdx === cfg.months.length - 1;

        const firstDow = new Date(m.year, m.month, 1).getDay(); // 0=Sun..6=Sat
        const offset = (firstDow + 1) % 7; // Sat..Fri

        let html = dows.map((d,i)=>'<div class="cal-dow" aria-label="'+d+'"><span>'+d+'</span><b aria-hidden="true">'+'سحنثرخج'[i]+'</b></div>').join("");
        for (let i = 0; i < offset; i++) html += `<div></div>`;
        for (let day = 1; day <= m.days; day++) {
          const iso = `${m.year}-${String(m.month + 1).padStart(2, "0")}-${String(day).padStart(2, "0")}`;
          const session = cfg.sessions.find(s => s.date === iso);
          const isExtra = cfg.extraSession && cfg.extraSession.date === iso;
          const isSelected = iso === selectedDate;
          const cls = [
            "cal-day",
            session ? "is-session" : "",
            isExtra ? "is-demo" : "",
            isSelected ? "is-selected" : ""
          ].filter(Boolean).join(" ");
          const dowName = dows[(offset + day - 1) % 7];
          const clickable = session || isExtra ? "data-clickable='1'" : "disabled";
          html += `<button type="button" class="${cls}" data-date="${iso}" ${clickable} title="${dowName} ${day} ${m.title}">${day}</button>`;
        }
        const grid = document.getElementById("ffCalGrid");
        grid.innerHTML = html;
        grid.querySelectorAll(".cal-day[data-clickable='1']").forEach(btn => {
          btn.addEventListener("click", () => {
            selectedDate = btn.dataset.date;
            renderSchedule();
            renderCalendar();
          });
        });

        const activeSession = cfg.sessions.find(s => s.date === selectedDate);
        const active = activeSession || (cfg.extraSession && cfg.extraSession.date === selectedDate ? cfg.extraSession : cfg.sessions[0]);
        const topicSpans = active.topics
          .map(tp => `<span class="cal-topic-item">${tp}</span>`)
          .join("");
        document.getElementById("ffCalInfo").innerHTML = `
          <strong><span class="cal-title-badge">${active.title}:</span><span class="cal-topics-wrap">${topicSpans}</span></strong>
          <small>${active.dow}، ${active.dateLabel} · ${t.range} ${t.tzLabel}</small>
        `;
      }

      document.getElementById("ffCalPrev").addEventListener("click", () => {
        if (monthIdx > 0) { monthIdx--; renderCalendar(); }
      });
      document.getElementById("ffCalNext").addEventListener("click", () => {
        if (monthIdx < cfg.months.length - 1) { monthIdx++; renderCalendar(); }
      });

      const tzSelect = document.getElementById("ffTzSelect");
      const tzLabel = document.getElementById("ffTzLabel");
      tzSelect.addEventListener("change", () => {
        tzMode = tzSelect.value;
        tzLabel.textContent = tzMode === "local" ? "المواعيد حسب توقيت الجهاز" : "المواعيد بتوقيت مصر";
        renderSchedule();
        renderCalendar();
      });

      const cohortBtn = document.getElementById("ffCohortBtn");
      cohortBtn.addEventListener("click", () => {
        const expanded = cohortBtn.getAttribute("aria-expanded") === "true";
        cohortBtn.setAttribute("aria-expanded", String(!expanded));
        document.getElementById("ffSchedule").scrollIntoView({ behavior: matchMedia("(prefers-reduced-motion: reduce)").matches ? "instant" : "smooth", block: "start" });
      });



      root.querySelectorAll('[data-home-link="true"]').forEach(link => {
        link.addEventListener("click", (e) => {
          if (window.location.protocol === "file:") {
            e.preventDefault();
            if (window.history.length > 1) window.history.back();
          }
        });
      });

      const cohortNumEl = document.getElementById("ffCohortNum");
      if (cohortNumEl && cfg.cohortNumber) cohortNumEl.textContent = cfg.cohortNumber;
      renderSchedule();
      renderCalendar();
    })();
  </script>
</body>
</html>

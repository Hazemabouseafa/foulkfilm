<!doctype html>
<html lang="ar" dir="rtl">
<head>
  <meta name="format-detection" content="telephone=no" />
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>{{mtitle}}</title>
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
      background: #ffffff;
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
      background-color: #ffffff;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12' fill='none'%3E%3Cpath d='M2.5 4.5L6 8L9.5 4.5' stroke='%23141414' stroke-width='1.5' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: left 10px center;
      color: var(--ink);
      font: inherit;
      font-size: 0.78rem;
    }

    /* العد التنازلي والتسجيل */
    #ff .seat-cap-note {
      font-size: 0.76rem;
      color: var(--muted);
      margin: -6px 0 14px;
      text-align: right;
    }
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
      background: #ffffff;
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
      background: #ffffff;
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
      background: #ffffff;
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
      width: 34px;
      height: 34px;
      border-radius: 50%;
      justify-self: center;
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
      font-size: 0.88rem;
      color: var(--ink);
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
      background: #ffffff;
      border-color: rgba(20, 20, 20, 0.1);
    }

    #ff .mini-item.is-alert {
      background: #ffffff;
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
      background: #ffffff;
      border: 1px solid rgba(20, 20, 20, 0.1);
    }

    #ff .cd-grid > div {
      background: #ffffff;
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
      display: flex;
      width: fit-content;
      margin-right: auto;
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
      margin-top: 16px;
      padding-top: 14px;
      border-top: 1px solid rgba(20, 20, 20, 0.1);
      text-align: center;
    }
    #ff .faq-wa a {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 8px 18px;
      border-radius: 999px;
      border: 1px solid rgba(24, 86, 67, 0.25);
      background: rgba(24, 86, 67, 0.06);
      color: var(--teal);
      font-size: 0.88rem;
      font-weight: 700;
      text-decoration: none;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    #ff .faq-wa a:hover {
      background: rgba(24, 86, 67, 0.12);
      border-color: var(--teal);
    }

  
    #ff .page-head h1 {
      display: flex;
      flex-wrap: wrap;
      align-items: baseline;
      gap: 0 7px;
      line-height: 1.3;
      margin: 0;
      padding-right: 0;
      border-right: none;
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
      border-bottom: 1px solid rgba(24, 86, 67, 0.35);
    }
    #ff .ext-note a:hover {
      border-bottom-color: var(--teal);
    }

  
    #ff .reviews-callout {
      margin-top: 18px;
      padding: 18px 20px;
      border-radius: 16px;
      border: 1px solid rgba(20, 20, 20, 0.14);
      background: #ffffff;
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


    /* نافذة التسجيل من خطوتين */
    #ff .ff-modal-backdrop {
      position: fixed;
      inset: 0;
      z-index: 120;
      background: rgba(17, 17, 17, 0.56);
      backdrop-filter: blur(3px);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 18px;
    }
    #ff .ff-modal-backdrop.is-open {
      display: flex;
    }
    #ff .ff-modal {
      width: 100%;
      max-width: 500px;
      background: var(--card);
      border: 1px solid rgba(20, 20, 20, 0.14);
      border-radius: 20px;
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.22);
      overflow: hidden;
      color: var(--ink);
      animation: ffModalIn 0.18s ease-out;
    }
    @keyframes ffModalIn {
      from { opacity: 0; transform: translateY(10px) scale(0.985); }
      to { opacity: 1; transform: translateY(0) scale(1); }
    }
    #ff .ff-modal-head {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      padding: 18px 22px 14px;
      border-bottom: 1px solid var(--line);
    }
    #ff .ff-modal-title-wrap {
      display: flex;
      flex-direction: column;
      gap: 2px;
    }
    #ff .ff-modal-step-tag {
      font-size: 0.74rem;
      font-weight: 700;
      color: var(--teal);
    }
    #ff .ff-modal-head h4 {
      margin: 0;
      font-size: 1.16rem;
      font-weight: 700;
      color: var(--ink);
    }
    #ff .ff-modal-close {
      width: 34px;
      height: 34px;
      border-radius: 999px;
      border: 1px solid rgba(20, 20, 20, 0.22);
      background: #ffffff;
      color: var(--ink);
      font-size: 1.1rem;
      line-height: 1;
      display: grid;
      place-items: center;
      cursor: pointer;
      transition: background-color 0.14s ease, border-color 0.14s ease;
    }
    #ff .ff-modal-close:hover {
      background: var(--soft);
      border-color: var(--ink);
    }
    #ff .ff-modal-body {
      padding: 20px 22px 22px;
    }
    #ff .ff-step {
      display: none;
    }
    #ff .ff-step.is-active {
      display: block;
    }
    #ff .ff-tier-list {
      display: flex;
      flex-direction: column;
      gap: 10px;
      margin-bottom: 16px;
    }
    #ff .ff-tier-btn {
      width: 100%;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      padding: 14px 16px;
      border-radius: 12px;
      border: 1.5px solid rgba(20, 20, 20, 0.16);
      background: #ffffff;
      color: var(--ink);
      text-align: right;
      cursor: pointer;
      transition: background-color 0.15s ease, border-color 0.15s ease, color 0.15s ease;
    }
    #ff .ff-tier-btn:hover {
      border-color: var(--teal);
    }
    #ff .ff-tier-btn[aria-checked="true"] {
      background: var(--teal);
      border-color: var(--teal-dark);
      color: #ffffff;
    }
    #ff .ff-tier-meta strong {
      display: block;
      font-size: 0.96rem;
      font-weight: 700;
      margin-bottom: 2px;
    }
    #ff .ff-tier-meta span {
      display: block;
      font-size: 0.8rem;
      opacity: 0.8;
    }
    #ff .ff-tier-price {
      font-size: 1.08rem;
      font-weight: 700;
      white-space: nowrap;
      font-variant-numeric: tabular-nums;
    }
    #ff .ff-terms-box {
      background: #ffffff;
      border: 1px solid var(--line);
      border-radius: 12px;
      padding: 12px 14px;
      margin-bottom: 14px;
    }
    #ff .ff-terms-title {
      font-size: 0.82rem;
      font-weight: 700;
      color: var(--ink);
      margin-bottom: 6px;
    }
    #ff .ff-terms-list {
      margin: 0;
      padding: 0 16px 0 0;
      font-size: 0.82rem;
      line-height: 1.65;
      color: #2c2f2d;
    }
    #ff .ff-terms-list li {
      margin-bottom: 2px;
    }
    #ff .ff-ack {
      display: flex;
      align-items: flex-start;
      gap: 9px;
      font-size: 0.84rem;
      font-weight: 600;
      color: var(--ink);
      cursor: pointer;
      margin-bottom: 16px;
      user-select: none;
    }
    #ff .ff-ack input {
      margin-top: 3px;
      width: 16px;
      height: 16px;
      accent-color: var(--teal);
      cursor: pointer;
    }
    #ff .ff-summary-table {
      border: 1px solid var(--line);
      border-radius: 12px;
      overflow: hidden;
      margin-bottom: 16px;
      background: #ffffff;
    }
    #ff .ff-summary-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      padding: 11px 14px;
      border-bottom: 1px solid var(--line);
      font-size: 0.88rem;
    }
    #ff .ff-summary-row:last-child {
      border-bottom: 0;
    }
    #ff .ff-summary-row span {
      color: var(--muted);
    }
    #ff .ff-summary-row strong {
      color: var(--ink);
      font-weight: 700;
      text-align: left;
    }
    #ff .ff-modal-actions {
      display: flex;
      align-items: center;
      gap: 10px;
    }
    #ff .ff-btn-primary {
      flex: 1 1 auto;
      padding: 11px 18px;
      border-radius: 999px;
      border: 1px solid var(--teal-dark);
      background: var(--teal);
      color: #ffffff;
      font-size: 0.92rem;
      font-weight: 700;
      cursor: pointer;
      text-align: center;
      text-decoration: none;
      transition: background-color 0.14s ease, opacity 0.14s ease;
    }
    #ff .ff-btn-primary:hover:not(:disabled), #ff .ff-btn-primary:active:not(:disabled) {
      background: #1b3b2f;
    }
    #ff .ff-btn-primary:disabled {
      opacity: 0.42;
      cursor: not-allowed;
    }
    #ff .ff-btn-ghost {
      flex: 0 0 auto;
      padding: 11px 18px;
      border-radius: 999px;
      border: 1px solid rgba(20, 20, 20, 0.24);
      background: #ffffff;
      color: var(--ink);
      font-size: 0.88rem;
      font-weight: 700;
      cursor: pointer;
    }
    #ff .ff-btn-ghost:hover {
      background: var(--soft);
      border-color: var(--ink);
    }
    #ff .ff-modal-foot {
      margin-top: 12px;
      text-align: center;
      font-size: 0.78rem;
      color: var(--muted);
    }
    #ff .ff-modal-foot a {
      color: var(--teal);
      font-weight: 700;
      text-decoration: none;
    }
    #ff .ff-modal-foot a:hover {
      text-decoration: underline;
    }

  </style>

</head>
<body>
  <div id="ff" dir="rtl" lang="ar">
    <div class="wrap">
      {{classHeader}}
      <div class="page-head">
        <div class="page-head-stack">
          <h1><span class="title-line title-line--top">{{M2}}</span><span class="title-line title-line--mid">{{M3}}</span><span class="title-line title-line--accent">{{M4}}</span></h1>
          <button type="button" class="cohort-toggle" id="ffCohortBtn" aria-expanded="false" title="الانتقال إلى قسم التسجيل">
            <span class="cohort-dot" aria-hidden="true"></span>
            <span>{{cohortLabel}}</span>
          </button>
        </div>
      </div>

      <div class="layout">
        <aside class="rail">
          <section class="box" id="ffBuy" aria-label="التسجيل">
            <div class="buy-meta" aria-label="تفاصيل الدورة">
              <div class="buy-meta-items">
                <span class="mini-item is-alert">{{lastLabel}}</span>
                <span class="mini-item is-alert seat-meter">
                  <span id="ffSeatN">{{Mnew1}}</span>
                  
                </span>
              </div>
              <div class="mini-tz">
                <label id="ffTzLabel" for="ffTzSelect" style="position:absolute;width:1px;height:1px;overflow:hidden">{{M5}}</label>
                <select id="ffTzSelect" aria-label="تغيير التوقيت">
                  <option value="Africa/Cairo">{{M6}}</option>
                  <option value="local" title="{{M7}}">توقيتك</option>
                </select>
              </div>
            </div>
            <div class="cd-title">{{M8}}</div>
            <div class="cd-grid" aria-live="off">
              <div><b id="ffCdD">0</b><span>{{M9}}</span></div>
              <div><b id="ffCdH">0</b><span>{{M10}}</span></div>
              <div><b id="ffCdM">0</b><span>{{M11}}</span></div>
              <div><b id="ffCdS">0</b><span>{{M12}}</span></div>
            </div>
            <div class="rg" role="radiogroup" aria-label="بلد الإقامة">
              <button type="button" role="radio" aria-checked="true" data-r="eg">{{M13}}</button>
              <button type="button" role="radio" aria-checked="false" data-r="intl">{{M14}}</button>
            </div>
            <div class="price-row"><b id="ffPrice">{{eg}}</b></div>
            <p class="price-note" id="ffPriceNote">{{egNote}}</p>
            <button type="button" class="cta" id="ffBook">{{book}}</button>
          </section>
        </aside>

        <main class="main">
          <section class="box" id="ffAbout">
            <h3>{{M15}}</h3>
            <p>{{M16}}</p>
          </section>

          <section class="box" id="ffAxS">
            <h3>{{M17}}</h3>
            <ol class="axes-list">{{axes}}</ol>
          </section>

          <section class="box">
            <h3>{{M18}}</h3>
            <div class="speaker-card">
              <div>
                <img class="speaker-photo" loading="eager" width="156" height="195" src="{{photo}}data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='300' height='360' viewBox='0 0 300 360'%3E%3Crect width='300' height='360' fill='%23f5f6f4'/%3E%3Ccircle cx='150' cy='135' r='56' fill='%23145c4b' opacity='0.18'/%3E%3Cpath d='M65 320c10-62 46-95 85-95s75 33 85 95' fill='%23145c4b' opacity='0.22'/%3E%3Ctext x='150' y='342' text-anchor='middle' font-family='sans-serif' font-size='16' fill='%230a0a0a'%3EAli Hegazy%3C/text%3E%3C/svg%3E{{endphoto}}" alt="علي حجازي" />
                <div class="speaker-badge">{{teacher}}</div>
                <p>{{M19}}</p>
                <a class="speaker-site-card" href="{{website}}" target="_blank" rel="noopener noreferrer">
                  <span class="speaker-site-text">
                    <span class="speaker-site-title">{{Mnew2}}</span>
                    <span class="speaker-site-url">{{Mnew3}}</span>
                  </span>
                  <span class="speaker-site-arrow" aria-hidden="true">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                      <line x1="7" y1="17" x2="17" y2="7"></line>
                      <polyline points="7 7 17 7 17 17"></polyline>
                    </svg>
                  </span>
                </a>
              </div>
            </div>
          </section>

          <section class="box" id="ffCalS">
            <div class="schedule-heading">
              <h3>{{M20}}</h3>
              <div class="schedule-view" role="group" aria-label="طريقة عرض المواعيد">
                <button type="button" aria-pressed="true" aria-controls="ffMonthView">تقويم</button>
                <button type="button" aria-pressed="false" aria-controls="ffListView">قائمة</button>
              </div>
            </div>
            <div class="schedule-tools">
              <span id="ffScheduleCount"></span>
              <select id="ffScheduleZone" aria-label="توقيت المحاضرات">
                <option value="Africa/Cairo">{{M6}}</option>
                <option value="local">{{M7}}</option>
              </select>
            </div>
            <button type="button" id="ffProject" class="cal-extra-banner">
              <span class="project-date"><b></b><span></span></span>
              <span><strong>{{projectLabel}}</strong><small></small></span>
            </button>
            <div class="cal-box" id="ffMonthView">
              <div class="cal-head">
                <button type="button" class="cal-nav" id="ffCalPrev" aria-label="الشهر السابق"><svg viewBox="0 0 20 20" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M7 4l6 6-6 6"/></svg></button>
                <span class="cal-month" id="ffCalMonth" aria-live="polite"></span>
                <button type="button" class="cal-nav" id="ffCalNext" aria-label="الشهر التالي"><svg viewBox="0 0 20 20" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M13 4l-6 6 6 6"/></svg></button>
              </div>
              <div class="cal-grid" id="ffCalGrid"></div>
              <div class="cal-legend">
                <span>{{M21}} <i class="lg-sq" style="background:#141414;border-radius:999px"></i></span>
                <span>{{M22}} <i class="lg-sq" style="background:#e5c644"></i></span>
                <span>{{M23}} <i class="lg-sq" style="background:#116c51"></i></span>
              </div>
              <div class="cal-active-info" id="ffCalInfo" aria-live="polite"></div>
            </div>
            <div id="ffListView" hidden></div>
          </section>

          <section class="box faq">
            <h3>{{M24}}</h3>
            {{faq}}
            <div class="reviews-callout" aria-label="تجارب المشاركين السابقين">
              <div class="reviews-callout-text">
                <strong>{{M25}}</strong>
                <p>{{M26}}</p>
              </div>
              <a class="reviews-btn" href="{{home}}#testimonials" data-home-link="true">{{M27}}</a>
            </div>
            <div class="faq-wa">
              <a href="{{wa}}" target="_blank" rel="noopener">{{M28}}</a>
            </div>
          </section>
        </main>
      </div>
    </div>

    <div class="ff-reading"><div class="ff-dock" id="ffDock" inert aria-hidden="true"><div class="ff-dock-content"><strong>{{courseName}}</strong><button type="button" id="ffDockBook">{{book}}</button></div></div></div>
    {{site_footer}}

    <!-- نافذة التسجيل (خطوتان) -->
    <div class="ff-modal-backdrop" id="ffRegBackdrop" aria-hidden="true">
      <div class="ff-modal" role="dialog" aria-modal="true" aria-labelledby="ffModalTitle">
        <div class="ff-modal-head">
          <div class="ff-modal-title-wrap">
            <h4 id="ffModalTitle">{{Mnew5}}</h4>
          </div>
          <button type="button" class="ff-modal-close" id="ffModalClose" aria-label="إغلاق"><svg width="18" height="18" viewBox="0 0 20 20" aria-hidden="true" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" fill="none"><path d="M4 4l12 12M16 4L4 16"/></svg></button>
        </div>

        <div class="ff-modal-body">
          <div class="ff-tier-list" role="radiogroup" aria-label="طريقة التسجيل داخل النافذة">
            <button type="button" class="ff-tier-btn" role="radio" aria-checked="true" data-modal-r="eg">
              <div class="ff-tier-meta">
                <strong>{{M13}}</strong>
                <span>{{Mnew6}}</span>
              </div>
              <span class="ff-tier-price">{{eg}}</span>
            </button>
            <button type="button" class="ff-tier-btn" role="radio" aria-checked="false" data-modal-r="intl">
              <div class="ff-tier-meta">
                <strong>{{M14}}</strong>
                <span>{{Mnew7}}</span>
              </div>
              <span class="ff-tier-price">{{usd}}</span>
            </button>
          </div>

          <div class="ff-terms-box">
            <div class="ff-terms-title">{{Mnew8}}</div>
            <ul class="ff-terms-list">
              <li>{{Mnew9}}</li>
              <li>{{Mnew10}}</li>
              <li>{{Mnew11}}</li>
              <li>{{Mnew12}}</li>
            </ul>
          </div>

          <label class="ff-ack" for="ffAckCheck">
            <input type="checkbox" id="ffAckCheck" />
            <span>{{Mnew13}}</span>
          </label>

          <div class="ff-modal-actions">
            <button type="button" class="ff-btn-primary" id="ffGoForm" disabled>{{Mnew14}}</button>
          </div>

          <div class="ff-modal-foot">
            <span id="ffSumSeats">{{Mnew15}}</span> {{Mnew16}} <a href="{{wa}}" target="_blank" rel="noopener">{{Mnew17}}</a>
          </div>
        </div>
      </div>
    </div>

  </div>

  <script>
    (() => {
      const cfg = {{cfg}};let region="eg";
      const root = document.getElementById("ff");
      const dockBook=document.getElementById("ffDockBook");
      let returnTo;
      const avail = Math.max(0, cfg.totalSeats - cfg.takenSeats);
      

      const rgBtns = root.querySelectorAll(".rg button");
      function setRegion(r) {
        region = r;
        rgBtns.forEach(b => b.setAttribute("aria-checked", String(b.dataset.r === r)));
        document.getElementById("ffPrice").textContent = cfg.prices[r].value;
        document.getElementById("ffPriceNote").textContent = cfg.prices[r].note;
      }
      rgBtns.forEach(b => b.addEventListener("click", () => setRegion(b.dataset.r)));
      setRegion("eg");

      const cohortBtn = document.getElementById("ffCohortBtn");
      const buyBox = document.getElementById("ffBuy");
      cohortBtn.addEventListener("click", () => {
        const expanded = cohortBtn.getAttribute("aria-expanded") === "true";
        cohortBtn.setAttribute("aria-expanded", String(!expanded));
        buyBox.scrollIntoView({ behavior: matchMedia("(prefers-reduced-motion: reduce)").matches ? "instant" : "smooth", block: "center" });
        buyBox.style.boxShadow = "0 0 0 2px var(--teal)";
        setTimeout(() => { buyBox.style.boxShadow = ""; }, 900);
      });


      // --- نافذة التسجيل (صفحة واحدة) ---
      const backdrop = document.getElementById("ffRegBackdrop");
      const modalClose = document.getElementById("ffModalClose");
      const ackCheck = document.getElementById("ffAckCheck");
      const goFormBtn = document.getElementById("ffGoForm");
      const modalTierBtns = backdrop.querySelectorAll(".ff-tier-btn");
      const bookBtn = document.getElementById("ffBook");

      function syncModalTiers() {
        modalTierBtns.forEach(btn => {
          btn.setAttribute("aria-checked", String(btn.dataset.modalR === region));
        });
      }

      function syncModalState() {
        syncModalTiers();
        const isEg = region === "eg";
        goFormBtn.textContent = isEg
          ? "الانتقال لاستمارة مصر"
          : "الانتقال لاستمارة جميع الدول";
        goFormBtn.disabled = !ackCheck.checked;
        
      }

      function openRegModal(event) {
        returnTo=event?.currentTarget||bookBtn;
        if(!cfg.open || (cfg.auto && Date.now()>=Date.parse(cfg.deadline))){location.href=cfg.home+"#courses";return;}
        syncModalState();
        backdrop.classList.add("is-open");
        backdrop.setAttribute("aria-hidden", "false");
        document.body.style.overflow = "hidden";
        backdrop.querySelector(".ff-modal-body").scrollTop=0;
        for(const child of root.children)if(child!==backdrop)child.inert=true;
        modalClose.focus({preventScroll:true});
      }

      function closeRegModal() {
        backdrop.classList.remove("is-open");
        backdrop.setAttribute("aria-hidden", "true");
        document.body.style.overflow = "";
        for(const child of root.children)child.inert=false;
        (returnTo || bookBtn).focus({preventScroll:true});
      }

      bookBtn.addEventListener("click", openRegModal);
      dockBook.addEventListener("click", openRegModal);
      modalClose.addEventListener("click", closeRegModal);
      backdrop.addEventListener("click", (e) => {
        if (e.target === backdrop) closeRegModal();
      });
      document.addEventListener("keydown", (e) => {
        if (e.key === "Tab" && backdrop.classList.contains("is-open")) {
          const controls=backdrop.querySelectorAll("button:not(:disabled),input:not(:disabled),a[href]");
          const first=controls[0],last=controls[controls.length-1];
          if(e.shiftKey && document.activeElement===first){e.preventDefault();last.focus()}
          else if(!e.shiftKey && document.activeElement===last){e.preventDefault();first.focus()}
        }
        if (e.key === "Escape" && backdrop.classList.contains("is-open")) closeRegModal();
      });

      modalTierBtns.forEach(btn => {
        btn.addEventListener("click", () => {
          setRegion(btn.dataset.modalR);
          syncModalState();
        });
      });

      ackCheck.addEventListener("change", syncModalState);

      goFormBtn.addEventListener("click", () => {
        if (!ackCheck.checked) return;
        if(!cfg.open || (cfg.auto && Date.now()>=Date.parse(cfg.deadline))){location.href=cfg.home+"#courses";return;}const base = cfg.prices[region].url;
        const target = base
          ? `${base}${base.includes("?") ? "&" : "?"}cohort=${cfg.cohort}&region=${region}`
          : `${cfg.whatsapp}?text=${encodeURIComponent(`مرحبًا، أرغب في التسجيل في الدورة ${cfg.cohort} (${cfg.prices[region].value})`)}`;
        window.open(target, "_blank", "noopener");
      });


      function initSchedule(){
        const byId=id=>document.getElementById(id)
        const grid=byId('ffCalGrid'),prev=byId('ffCalPrev'),next=byId('ffCalNext')
        const project=byId('ffProject'),info=byId('ffCalInfo'),list=byId('ffListView')
        const tabs=root.querySelectorAll('.schedule-view button')
        const zones=[byId('ffTzSelect'),byId('ffScheduleZone')]
        const sessions=cfg.sessions.map(s=>({...s,kind:'session',title:'المحاضرة '+s.num}))
        const demo={...cfg.show,kind:'demo',title:cfg.projectLabel}
        const deadline={start:cfg.deadline,kind:'deadline',title:root.querySelector('.cal-legend span').textContent.trim()}
        const events=[...sessions,demo,deadline].sort((a,b)=>Date.parse(a.start)-Date.parse(b.start))
        let selected=sessions[0]||demo,months,dayKey,fullDate,time,monthName
        const n=sessions.length
        byId('ffScheduleCount').textContent=(n===1?'محاضرة واحدة':n===2?'محاضرتان':n+(n<=10?' محاضرات':' محاضرة'))+' + يوم عرض المشاريع'
        function changeZone(mode){
          const zone=mode==='local'?Intl.DateTimeFormat().resolvedOptions().timeZone:'Africa/Cairo'
          zones.forEach(s=>s.value=mode)
          const localOption=zones[0].options[1]
          localOption.textContent=matchMedia('(max-width:767px)').matches?'توقيتك':localOption.title
          const format=options=>new Intl.DateTimeFormat('ar-EG-u-nu-latn',{timeZone:zone,...options})
          const iso=new Intl.DateTimeFormat('en-CA',{timeZone:zone,year:'numeric',month:'2-digit',day:'2-digit'})
          dayKey=t=>{
            const fields=Object.fromEntries(iso.formatToParts(new Date(t)).map(x=>[x.type,x.value]))
            return [fields.year,fields.month,fields.day].join('-')
          }
          fullDate=format({weekday:'long',day:'numeric',month:'long',year:'numeric'})
          time=format({hour:'numeric',minute:'2-digit',hour12:true})
          monthName=format({month:'long',year:'numeric'})
          events.forEach(e=>{e.day=dayKey(e.start);e.month=e.day.slice(0,7)})
          months=[...new Set(events.map(e=>e.month))]
          const stamp=new Date(demo.start)
          project.querySelector('b').textContent=stamp.toLocaleString('en-US',{timeZone:zone,day:'numeric'})
          project.querySelector('.project-date span').textContent=format({month:'long'}).format(stamp)
          const range=document.createElement('span')
          range.textContent=hours(demo)
          project.querySelector('small').replaceChildren(fullDate.format(stamp),range)
          byId('ffTzLabel').textContent=mode==='local'?'توقيت جهازك '+zone:'توقيت مصر'
          render()
        }
        function hours(e){
          let text=time.format(new Date(e.start))
          if(e.end){
            text+=' – '+time.format(new Date(e.end))
            if(dayKey(e.end)!==e.day)text+=' (اليوم التالي)'
          }
          return text
        }
        function details(container,e){
          const title=document.createElement('strong'),date=document.createElement('span'),clock=document.createElement('small')
          title.textContent=e.title
          date.textContent=fullDate.format(new Date(e.start))
          clock.textContent=hours(e)
          container.replaceChildren(title,date,clock)
        }
        function render(){
          const month=selected.month,index=months.indexOf(month)
          const date=new Date(month+'-01T12:00:00Z')
          byId('ffCalMonth').textContent=monthName.format(new Date(selected.start))
          prev.disabled=index===0;next.disabled=index===months.length-1
          const count=new Date(Date.UTC(date.getUTCFullYear(),date.getUTCMonth()+1,0)).getUTCDate()
          grid.replaceChildren()
          for(const label of ['السبت','الأحد','الإثنين','الثلاثاء','الأربعاء','الخميس','الجمعة']){
            const el=document.createElement('div');el.className='cal-dow';el.textContent=label;grid.append(el)
          }
          const offset=(date.getUTCDay()+1)%7
          for(let i=1;i<=count;i++){
            const day=month+'-'+String(i).padStart(2,'0')
            const matches=events.filter(e=>e.day===day)
            const event=matches.find(e=>e===selected)||matches.find(e=>e.kind!=='deadline')||matches[0]
            const cell=document.createElement(event?'button':'span')
            cell.className='cal-day';cell.textContent=i
            if(i===1)cell.style.gridColumnStart=offset+1
            if(event){
              cell.type='button';cell.classList.add('is-'+event.kind)
              cell.setAttribute('aria-label',fullDate.format(new Date(event.start))+'، '+matches.map(e=>e.title).join('، '))
              cell.setAttribute('aria-pressed',String(selected===event))
              cell.classList.toggle('is-selected',selected===event)
              cell.onclick=()=>{
                selected=event;render()
                grid.querySelector('[aria-pressed=true]').focus({preventScroll:true})
              }
            }
            grid.append(cell)
          }
          info.replaceChildren()
          for(const event of events.filter(e=>e.day===selected.day)){
            const row=document.createElement('div');details(row,event);info.append(row)
          }
          list.replaceChildren()
          for(const event of events){
            const row=document.createElement('button')
            row.type='button';row.className='schedule-row is-'+event.kind
            details(row,event)
            row.onclick=()=>openDay(event)
            list.append(row)
          }
        }
        function view(asList){
          byId('ffMonthView').hidden=asList;list.hidden=!asList
          tabs.forEach((tab,i)=>tab.setAttribute('aria-pressed',String(i===Number(asList))))
        }
        function openDay(event){
          selected=event;view(false);render()
          const cell=grid.querySelector('[aria-pressed=true]')
          cell.focus({preventScroll:true})
          if(info.getBoundingClientRect().bottom>innerHeight-80||cell.getBoundingClientRect().top<0)
            byId('ffMonthView').scrollIntoView({block:'center'})
        }
        function shift(delta){
          const month=months[months.indexOf(selected.month)+delta]
          const choices=events.filter(e=>e.month===month)
          if(!choices.length)return
          selected=choices.find(e=>e.kind!=='deadline')||choices[0]
          render()
        }
        tabs.forEach((tab,i)=>tab.onclick=()=>view(i===1))
        project.onclick=()=>openDay(demo)
        prev.onclick=()=>shift(-1);next.onclick=()=>shift(1)
        zones.forEach(s=>s.onchange=()=>changeZone(s.value))
        changeZone(zones[0].value)
        matchMedia('(max-width:767px)').addEventListener('change',()=>changeZone(zones[0].value))
      }
      initSchedule()

      const dl = new Date(cfg.deadline).getTime();
      function tick() {
        const diff = Math.max(0, dl - Date.now());
        document.getElementById("ffCdD").textContent = Math.floor(diff / 86400000);
        document.getElementById("ffCdH").textContent = Math.floor((diff % 86400000) / 3600000);
        document.getElementById("ffCdM").textContent = Math.floor((diff % 3600000) / 60000);
        document.getElementById("ffCdS").textContent = Math.floor((diff % 60000) / 1000);
      }
      tick();
      setInterval(tick, 1000);

      root.querySelectorAll('[data-home-link="true"]').forEach(link => {
        link.addEventListener("click", (e) => {
          if (window.location.protocol === "file:") {
            e.preventDefault();
            if (window.history.length > 1) window.history.back();
          }
        });
      });

    })();
  </script>
</body>
</html>

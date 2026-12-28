<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta name="format-detection" content="telephone=no" />
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>{{htitle}}</title>
  
  <style>
    #emailHelp:not(:empty){margin-top:.5rem;overflow-wrap:anywhere}
    #emailHelp:empty{display:none}
    :root {
      --film-noise-svg: url("data:image/svg+xml,%3Csvg viewBox='0 0 240 240' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='foulkNoise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='1.05' numOctaves='4' stitchTiles='stitch'/%3E%3CfeColorMatrix type='matrix' values='0 0 0 0 0.04  0 0 0 0 0.04  0 0 0 0 0.04  0 0 0 2.5 -0.85'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23foulkNoise)'/%3E%3C/svg%3E");
    }

    html {
      scroll-behavior: smooth;
      background-color: #ffffff;
    }

    body {
      font-family: 'IBM Plex Sans Arabic', sans-serif;
      color: #0a0a0a;
      overflow-x: hidden;
      -webkit-font-smoothing: antialiased;
      position: relative;
      isolation: isolate;
      background-color: #ffffff;
      background-image:
        radial-gradient(circle at 50% 10%, rgba(255, 255, 255, 0.96) 0%, rgba(255, 255, 255, 0) 58%),
        radial-gradient(circle at 12% 18%, rgba(17, 108, 81, 0.055) 0%, transparent 44%),
        radial-gradient(circle at 88% 46%, rgba(229, 198, 68, 0.085) 0%, transparent 46%),
        linear-gradient(180deg, #ffffff 0%, #f8f9f8 46%, #edf0ed 82%, #ffffff 100%);
    }

    /* طبقة النويز فوق الخلفية وتحت كل النصوص والعناصر */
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

    header, main, footer {
      position: relative;
      z-index: 10;
    }

    

    .accent-word {
      font-family: 'IBM Plex Sans Arabic', sans-serif;
      font-weight: 800;
      display: inline-block;
      color: #116c51;
    }

    .clapper-line {
      height: 10px;
      background: repeating-linear-gradient(
        -55deg,
        #0a0a0a 0px,
        #0a0a0a 14px,
        #e5c644 14px,
        #e5c644 26px
      );
      border-bottom: 1.5px solid #0a0a0a;
    }

    .acc-chevron { transition: transform 0.25s ease; }
    [aria-expanded="true"] .acc-chevron { transform: rotate(180deg); }

    .chapter-divider {
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
      max-width: 64rem;
      margin: 0 auto;
      padding: 0 1.25rem;
    }
    .chapter-divider::before,
    .chapter-divider::after {
      content: "";
      flex: 1;
      height: 1px;
      background: linear-gradient(to left, transparent, rgba(10, 10, 10, 0.22));
    }
    .chapter-divider::after {
      background: linear-gradient(to right, transparent, rgba(10, 10, 10, 0.22));
    }
    
    

    @keyframes softPulse {
      0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(35, 140, 115, 0.65); }
      70% { transform: scale(1); box-shadow: 0 0 0 6px rgba(35, 140, 115, 0); }
      100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(35, 140, 115, 0); }
    }
    .status-dot { animation: softPulse 2s infinite; }

    @keyframes goldPulse {
      0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(229, 198, 68, 0.75); }
      70% { transform: scale(1); box-shadow: 0 0 0 6px rgba(229, 198, 68, 0); }
      100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(229, 198, 68, 0); }
    }
    .status-dot-gold {
      background-color: #e5c644;
      border: 1px solid rgba(10, 10, 10, 0.25);
      animation: goldPulse 2s infinite;
    }

    .no-scrollbar::-webkit-scrollbar { display: none; }
    .no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }

    .globe-frame {
      position: relative;
      width: 248px;
      height: 248px;
      border-radius: 9999px;
      background:
        radial-gradient(circle at 30% 24%, rgba(229, 198, 68, 0.22), transparent 55%),
        radial-gradient(circle at 74% 78%, rgba(17, 108, 81, 0.14), transparent 64%),
        #ffffff;
      border: 2px solid #0a0a0a;
      box-shadow: 6px 6px 0px #0a0a0a;
      overflow: hidden;
    }
    .hero-title,
    .hero-title span,
    .hero-title .accent-word {
      font-family: 'IBM Plex Sans Arabic', sans-serif !important;
      font-weight: 700 !important;
    }
    .hero-line {
      display: block;
      line-height: 1.05;
    }
    html, body, header, main, footer, h1, h2, h3, h4, p, a, button, span, div, blockquote,
    .font-sans, .font-display, .font-serifAccent, .accent-word {
      font-family: 'IBM Plex Sans Arabic', sans-serif !important;
    }
    h1 .accent-word {
      font-weight: 700 !important;
    }
  </style>
<style>*, ::before, ::after{--tw-border-spacing-x:0;--tw-border-spacing-y:0;--tw-translate-x:0;--tw-translate-y:0;--tw-rotate:0;--tw-skew-x:0;--tw-skew-y:0;--tw-scale-x:1;--tw-scale-y:1;--tw-pan-x: ;--tw-pan-y: ;--tw-pinch-zoom: ;--tw-scroll-snap-strictness:proximity;--tw-gradient-from-position: ;--tw-gradient-via-position: ;--tw-gradient-to-position: ;--tw-ordinal: ;--tw-slashed-zero: ;--tw-numeric-figure: ;--tw-numeric-spacing: ;--tw-numeric-fraction: ;--tw-ring-inset: ;--tw-ring-offset-width:0px;--tw-ring-offset-color:#fff;--tw-ring-color:rgb(59 130 246 / 0.5);--tw-ring-offset-shadow:0 0 #0000;--tw-ring-shadow:0 0 #0000;--tw-shadow:0 0 #0000;--tw-shadow-colored:0 0 #0000;--tw-blur: ;--tw-brightness: ;--tw-contrast: ;--tw-grayscale: ;--tw-hue-rotate: ;--tw-invert: ;--tw-saturate: ;--tw-sepia: ;--tw-drop-shadow: ;--tw-backdrop-blur: ;--tw-backdrop-brightness: ;--tw-backdrop-contrast: ;--tw-backdrop-grayscale: ;--tw-backdrop-hue-rotate: ;--tw-backdrop-invert: ;--tw-backdrop-opacity: ;--tw-backdrop-saturate: ;--tw-backdrop-sepia: ;--tw-contain-size: ;--tw-contain-layout: ;--tw-contain-paint: ;--tw-contain-style: }::backdrop{--tw-border-spacing-x:0;--tw-border-spacing-y:0;--tw-translate-x:0;--tw-translate-y:0;--tw-rotate:0;--tw-skew-x:0;--tw-skew-y:0;--tw-scale-x:1;--tw-scale-y:1;--tw-pan-x: ;--tw-pan-y: ;--tw-pinch-zoom: ;--tw-scroll-snap-strictness:proximity;--tw-gradient-from-position: ;--tw-gradient-via-position: ;--tw-gradient-to-position: ;--tw-ordinal: ;--tw-slashed-zero: ;--tw-numeric-figure: ;--tw-numeric-spacing: ;--tw-numeric-fraction: ;--tw-ring-inset: ;--tw-ring-offset-width:0px;--tw-ring-offset-color:#fff;--tw-ring-color:rgb(59 130 246 / 0.5);--tw-ring-offset-shadow:0 0 #0000;--tw-ring-shadow:0 0 #0000;--tw-shadow:0 0 #0000;--tw-shadow-colored:0 0 #0000;--tw-blur: ;--tw-brightness: ;--tw-contrast: ;--tw-grayscale: ;--tw-hue-rotate: ;--tw-invert: ;--tw-saturate: ;--tw-sepia: ;--tw-drop-shadow: ;--tw-backdrop-blur: ;--tw-backdrop-brightness: ;--tw-backdrop-contrast: ;--tw-backdrop-grayscale: ;--tw-backdrop-hue-rotate: ;--tw-backdrop-invert: ;--tw-backdrop-opacity: ;--tw-backdrop-saturate: ;--tw-backdrop-sepia: ;--tw-contain-size: ;--tw-contain-layout: ;--tw-contain-paint: ;--tw-contain-style: }/* ! tailwindcss v3.4.17 | MIT License | https://tailwindcss.com */*,::after,::before{box-sizing:border-box;border-width:0;border-style:solid;border-color:#e5e7eb}::after,::before{--tw-content:''}:host,html{line-height:1.5;-webkit-text-size-adjust:100%;-moz-tab-size:4;tab-size:4;font-family:"IBM Plex Sans Arabic", sans-serif;font-feature-settings:normal;font-variation-settings:normal;-webkit-tap-highlight-color:transparent}body{margin:0;line-height:inherit}hr{height:0;color:inherit;border-top-width:1px}abbr:where([title]){-webkit-text-decoration:underline dotted;text-decoration:underline dotted}h1,h2,h3,h4,h5,h6{font-size:inherit;font-weight:inherit}a{color:inherit;text-decoration:inherit}b,strong{font-weight:bolder}code,kbd,pre,samp{font-family:ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;font-feature-settings:normal;font-variation-settings:normal;font-size:1em}small{font-size:80%}sub,sup{font-size:75%;line-height:0;position:relative;vertical-align:baseline}sub{bottom:-.25em}sup{top:-.5em}table{text-indent:0;border-color:inherit;border-collapse:collapse}button,input,optgroup,select,textarea{font-family:inherit;font-feature-settings:inherit;font-variation-settings:inherit;font-size:100%;font-weight:inherit;line-height:inherit;letter-spacing:inherit;color:inherit;margin:0;padding:0}button,select{text-transform:none}button,input:where([type=button]),input:where([type=reset]),input:where([type=submit]){-webkit-appearance:button;background-color:transparent;background-image:none}:-moz-focusring{outline:auto}:-moz-ui-invalid{box-shadow:none}progress{vertical-align:baseline}::-webkit-inner-spin-button,::-webkit-outer-spin-button{height:auto}[type=search]{-webkit-appearance:textfield;outline-offset:-2px}::-webkit-search-decoration{-webkit-appearance:none}::-webkit-file-upload-button{-webkit-appearance:button;font:inherit}summary{display:list-item}blockquote,dd,dl,figure,h1,h2,h3,h4,h5,h6,hr,p,pre{margin:0}fieldset{margin:0;padding:0}legend{padding:0}menu,ol,ul{list-style:none;margin:0;padding:0}dialog{padding:0}textarea{resize:vertical}input::placeholder,textarea::placeholder{opacity:1;color:#9ca3af}[role=button],button{cursor:pointer}:disabled{cursor:default}audio,canvas,embed,iframe,img,object,svg,video{display:block;vertical-align:middle}img,video{max-width:100%;height:auto}[hidden]:where(:not([hidden=until-found])){display:none}.pointer-events-none{pointer-events:none}.pointer-events-auto{pointer-events:auto}.fixed{position:fixed}.relative{position:relative}.inset-x-0{left:0px;right:0px}.top-0{top:0px}.z-10{z-index:10}.z-40{z-index:40}.mx-auto{margin-left:auto;margin-right:auto}.mb-1{margin-bottom:0.25rem}.mb-10{margin-bottom:2.5rem}.mb-12{margin-bottom:3rem}.mb-2{margin-bottom:0.5rem}.mb-3{margin-bottom:0.75rem}.mb-4{margin-bottom:1rem}.mb-5{margin-bottom:1.25rem}.mb-6{margin-bottom:1.5rem}.mb-7{margin-bottom:1.75rem}.mb-8{margin-bottom:2rem}.mr-2{margin-right:0.5rem}.mt-0\.5{margin-top:0.125rem}.mt-1\.5{margin-top:0.375rem}.mt-3{margin-top:0.75rem}.mt-6{margin-top:1.5rem}.mt-auto{margin-top:auto}.block{display:block}.inline-block{display:inline-block}.flex{display:flex}.inline-flex{display:inline-flex}.grid{display:grid}.hidden{display:none}.h-1\.5{height:0.375rem}.h-10{height:2.5rem}.h-12{height:3rem}.h-2{height:0.5rem}.h-2\.5{height:0.625rem}.h-4{height:1rem}.h-5{height:1.25rem}.h-full{height:100%}.min-h-screen{min-height:100vh}.w-10{width:2.5rem}.w-12{width:3rem}.w-2{width:0.5rem}.w-2\.5{width:0.625rem}.w-4{width:1rem}.w-5{width:1.25rem}.w-full{width:100%}.min-w-\[54px\]{min-width:54px}.max-w-2xl{max-width:42rem}.max-w-3xl{max-width:48rem}.max-w-4xl{max-width:56rem}.max-w-5xl{max-width:64rem}.max-w-\[540px\]{max-width:540px}.max-w-md{max-width:28rem}.flex-1{flex:1 1 0%}.shrink-0{flex-shrink:0}.translate-y-4{--tw-translate-y:1rem;transform:translate(var(--tw-translate-x), var(--tw-translate-y)) rotate(var(--tw-rotate)) skewX(var(--tw-skew-x)) skewY(var(--tw-skew-y)) scaleX(var(--tw-scale-x)) scaleY(var(--tw-scale-y))}.cursor-pointer{cursor:pointer}.select-none{-webkit-user-select:none;user-select:none}.grid-cols-1{grid-template-columns:repeat(1, minmax(0, 1fr))}.grid-cols-2{grid-template-columns:repeat(2, minmax(0, 1fr))}.flex-col{flex-direction:column}.flex-wrap{flex-wrap:wrap}.items-center{align-items:center}.items-baseline{align-items:baseline}.justify-start{justify-content:flex-start}.justify-center{justify-content:center}.justify-between{justify-content:space-between}.gap-1\.5{gap:0.375rem}.gap-2{gap:0.5rem}.gap-3{gap:0.75rem}.gap-3\.5{gap:0.875rem}.gap-4{gap:1rem}.gap-8{gap:2rem}.space-y-2 > :not([hidden]) ~ :not([hidden]){--tw-space-y-reverse:0;margin-top:calc(0.5rem * calc(1 - var(--tw-space-y-reverse)));margin-bottom:calc(0.5rem * var(--tw-space-y-reverse))}.space-y-4 > :not([hidden]) ~ :not([hidden]){--tw-space-y-reverse:0;margin-top:calc(1rem * calc(1 - var(--tw-space-y-reverse)));margin-bottom:calc(1rem * var(--tw-space-y-reverse))}.overflow-hidden{overflow:hidden}.overflow-x-auto{overflow-x:auto}.whitespace-nowrap{white-space:nowrap}.rounded-2xl{border-radius:1rem}.rounded-3xl{border-radius:1.5rem}.rounded-full{border-radius:9999px}.rounded-xl{border-radius:0.75rem}.border{border-width:1px}.border-2{border-width:2px}.border-b{border-bottom-width:1px}.border-t{border-top-width:1px}.border-cream\/10{border-color:rgb(241 243 238 / 0.1)}.border-cream\/30{border-color:rgb(241 243 238 / 0.3)}.border-goldBrand{--tw-border-opacity:1;border-color:rgb(229 198 68 / var(--tw-border-opacity, 1))}.border-ink{--tw-border-opacity:1;border-color:rgb(10 10 10 / var(--tw-border-opacity, 1))}.border-ink\/10{border-color:rgb(10 10 10 / 0.1)}.border-ink\/15{border-color:rgb(10 10 10 / 0.15)}.border-ink\/20{border-color:rgb(10 10 10 / 0.2)}.border-ink\/25{border-color:rgb(10 10 10 / 0.25)}.bg-goldBrand{--tw-bg-opacity:1;background-color:rgb(229 198 68 / var(--tw-bg-opacity, 1))}.bg-goldBrand\/25{background-color:rgb(229 198 68 / 0.25)}.bg-ink{--tw-bg-opacity:1;background-color:rgb(10 10 10 / var(--tw-bg-opacity, 1))}.bg-neutral-100{--tw-bg-opacity:1;background-color:rgb(245 245 245 / var(--tw-bg-opacity, 1))}.bg-neutral-200{--tw-bg-opacity:1;background-color:rgb(229 229 229 / var(--tw-bg-opacity, 1))}.bg-neutral-50{--tw-bg-opacity:1;background-color:rgb(250 250 250 / var(--tw-bg-opacity, 1))}.bg-neutral-50\/70{background-color:rgb(250 250 250 / 0.7)}.bg-surface{--tw-bg-opacity:1;background-color:rgb(255 255 255 / var(--tw-bg-opacity, 1))}.bg-tealBrand{--tw-bg-opacity:1;background-color:rgb(17 108 81 / var(--tw-bg-opacity, 1))}.bg-tealBrand\/10{background-color:rgb(17 108 81 / 0.1)}.bg-tealLight{--tw-bg-opacity:1;background-color:rgb(35 140 115 / var(--tw-bg-opacity, 1))}.bg-transparent{background-color:transparent}.p-1\.5{padding:0.375rem}.p-4{padding:1rem}.p-5{padding:1.25rem}.p-6{padding:1.5rem}.px-2\.5{padding-left:0.625rem;padding-right:0.625rem}.px-3{padding-left:0.75rem;padding-right:0.75rem}.px-3\.5{padding-left:0.875rem;padding-right:0.875rem}.px-4{padding-left:1rem;padding-right:1rem}.px-5{padding-left:1.25rem;padding-right:1.25rem}.px-6{padding-left:1.5rem;padding-right:1.5rem}.px-7{padding-left:1.75rem;padding-right:1.75rem}.px-8{padding-left:2rem;padding-right:2rem}.py-1{padding-top:0.25rem;padding-bottom:0.25rem}.py-1\.5{padding-top:0.375rem;padding-bottom:0.375rem}.py-12{padding-top:3rem;padding-bottom:3rem}.py-16{padding-top:4rem;padding-bottom:4rem}.py-2{padding-top:0.5rem;padding-bottom:0.5rem}.py-2\.5{padding-top:0.625rem;padding-bottom:0.625rem}.py-20{padding-top:5rem;padding-bottom:5rem}.py-3{padding-top:0.75rem;padding-bottom:0.75rem}.py-3\.5{padding-top:0.875rem;padding-bottom:0.875rem}.py-4{padding-top:1rem;padding-bottom:1rem}.py-6{padding-top:1.5rem;padding-bottom:1.5rem}.pb-16{padding-bottom:4rem}.pb-2{padding-bottom:0.5rem}.pl-2{padding-left:0.5rem}.pr-3{padding-right:0.75rem}.pt-1{padding-top:0.25rem}.pt-28{padding-top:7rem}.pt-3{padding-top:0.75rem}.pt-4{padding-top:1rem}.pt-5{padding-top:1.25rem}.text-left{text-align:left}.text-center{text-align:center}.text-right{text-align:right}.font-display{font-family:"IBM Plex Sans Arabic", sans-serif}.font-serifAccent{font-family:"IBM Plex Sans Arabic", sans-serif}.text-2xl{font-size:1.5rem;line-height:2rem}.text-3xl{font-size:1.875rem;line-height:2.25rem}.text-5xl{font-size:3rem;line-height:1}.text-\[0\.76em\]{font-size:0.76em}.text-\[15px\]{font-size:15px}.text-\[54px\]{font-size:54px}.text-base{font-size:1rem;line-height:1.5rem}.text-sm{font-size:0.875rem;line-height:1.25rem}.text-xl{font-size:1.25rem;line-height:1.75rem}.text-xs{font-size:0.75rem;line-height:1rem}.font-bold{font-weight:700}.font-medium{font-weight:500}.font-normal{font-weight:400}.font-semibold{font-weight:600}.tabular-nums{--tw-numeric-spacing:tabular-nums;font-variant-numeric:var(--tw-ordinal) var(--tw-slashed-zero) var(--tw-numeric-figure) var(--tw-numeric-spacing) var(--tw-numeric-fraction)}.leading-\[1\.05\]{line-height:1.05}.leading-none{line-height:1}.leading-relaxed{line-height:1.625}.leading-snug{line-height:1.375}.leading-tight{line-height:1.25}.tracking-\[-0\.025em\]{letter-spacing:-0.025em}.tracking-tight{letter-spacing:-0.025em}.text-cream{--tw-text-opacity:1;color:rgb(241 243 238 / var(--tw-text-opacity, 1))}.text-cream\/70{color:rgb(241 243 238 / 0.7)}.text-cream\/90{color:rgb(241 243 238 / 0.9)}.text-goldBrand{--tw-text-opacity:1;color:rgb(229 198 68 / var(--tw-text-opacity, 1))}.text-ink{--tw-text-opacity:1;color:rgb(10 10 10 / var(--tw-text-opacity, 1))}.text-ink\/90{color:rgb(10 10 10 / 0.9)}.text-muted{--tw-text-opacity:1;color:rgb(77 82 78 / var(--tw-text-opacity, 1))}.text-red-600{--tw-text-opacity:1;color:rgb(220 38 38 / var(--tw-text-opacity, 1))}.text-tealBrand{--tw-text-opacity:1;color:rgb(17 108 81 / var(--tw-text-opacity, 1))}.text-tealDark{--tw-text-opacity:1;color:rgb(27 59 47 / var(--tw-text-opacity, 1))}.text-white{--tw-text-opacity:1;color:rgb(255 255 255 / var(--tw-text-opacity, 1))}.accent-tealBrand{accent-color:#116c51}.shadow-\[0_10px_24px_rgba\(10\2c 10\2c 10\2c 0\.08\)\]{--tw-shadow:0 10px 24px rgba(10,10,10,0.08);--tw-shadow-colored:0 10px 24px var(--tw-shadow-color);box-shadow:var(--tw-ring-offset-shadow, 0 0 #0000), var(--tw-ring-shadow, 0 0 #0000), var(--tw-shadow)}.shadow-\[0_4px_16px_rgba\(10\2c 10\2c 10\2c 0\.05\)\]{--tw-shadow:0 4px 16px rgba(10,10,10,0.05);--tw-shadow-colored:0 4px 16px var(--tw-shadow-color);box-shadow:var(--tw-ring-offset-shadow, 0 0 #0000), var(--tw-ring-shadow, 0 0 #0000), var(--tw-shadow)}.shadow-\[0_6px_18px_rgba\(10\2c 10\2c 10\2c 0\.14\)\]{--tw-shadow:0 6px 18px rgba(10,10,10,0.14);--tw-shadow-colored:0 6px 18px var(--tw-shadow-color);box-shadow:var(--tw-ring-offset-shadow, 0 0 #0000), var(--tw-ring-shadow, 0 0 #0000), var(--tw-shadow)}.shadow-\[6px_6px_0px_\#0a0a0a\]{--tw-shadow:6px 6px 0px #0a0a0a;--tw-shadow-colored:6px 6px 0px var(--tw-shadow-color);box-shadow:var(--tw-ring-offset-shadow, 0 0 #0000), var(--tw-ring-shadow, 0 0 #0000), var(--tw-shadow)}.outline-none{outline:2px solid transparent;outline-offset:2px}.transition{transition-property:color, background-color, border-color, fill, stroke, opacity, box-shadow, transform, filter, -webkit-text-decoration-color, -webkit-backdrop-filter;transition-property:color, background-color, border-color, text-decoration-color, fill, stroke, opacity, box-shadow, transform, filter, backdrop-filter;transition-property:color, background-color, border-color, text-decoration-color, fill, stroke, opacity, box-shadow, transform, filter, backdrop-filter, -webkit-text-decoration-color, -webkit-backdrop-filter;transition-timing-function:cubic-bezier(0.4, 0, 0.2, 1);transition-duration:150ms}.transition-all{transition-property:all;transition-timing-function:cubic-bezier(0.4, 0, 0.2, 1);transition-duration:150ms}.transition-opacity{transition-property:opacity;transition-timing-function:cubic-bezier(0.4, 0, 0.2, 1);transition-duration:150ms}.transition-transform{transition-property:transform;transition-timing-function:cubic-bezier(0.4, 0, 0.2, 1);transition-duration:150ms}.duration-200{transition-duration:200ms}.duration-300{transition-duration:300ms}.hover\:-translate-y-0\.5:hover{--tw-translate-y:-0.125rem;transform:translate(var(--tw-translate-x), var(--tw-translate-y)) rotate(var(--tw-rotate)) skewX(var(--tw-skew-x)) skewY(var(--tw-skew-y)) scaleX(var(--tw-scale-x)) scaleY(var(--tw-scale-y))}.hover\:border-goldBrand:hover{--tw-border-opacity:1;border-color:rgb(229 198 68 / var(--tw-border-opacity, 1))}.hover\:border-ink:hover{--tw-border-opacity:1;border-color:rgb(10 10 10 / var(--tw-border-opacity, 1))}.hover\:bg-\[\#1b3b2f\]:hover{--tw-bg-opacity:1;background-color:rgb(27 59 47 / var(--tw-bg-opacity, 1))}.hover\:bg-neutral-100:hover{--tw-bg-opacity:1;background-color:rgb(245 245 245 / var(--tw-bg-opacity, 1))}.hover\:bg-neutral-50:hover{--tw-bg-opacity:1;background-color:rgb(250 250 250 / var(--tw-bg-opacity, 1))}.hover\:text-goldBrand:hover{--tw-text-opacity:1;color:rgb(229 198 68 / var(--tw-text-opacity, 1))}.hover\:underline:hover{-webkit-text-decoration-line:underline;text-decoration-line:underline}.focus\:border-tealBrand:focus{--tw-border-opacity:1;border-color:rgb(17 108 81 / var(--tw-border-opacity, 1))}.active\:bg-\[\#1b3b2f\]:active{--tw-bg-opacity:1;background-color:rgb(27 59 47 / var(--tw-bg-opacity, 1))}.disabled\:opacity-60:disabled{opacity:0.6}.group:hover .group-hover\:scale-105{--tw-scale-x:1.05;--tw-scale-y:1.05;transform:translate(var(--tw-translate-x), var(--tw-translate-y)) rotate(var(--tw-rotate)) skewX(var(--tw-skew-x)) skewY(var(--tw-skew-y)) scaleX(var(--tw-scale-x)) scaleY(var(--tw-scale-y))}@media (min-width: 640px){.sm\:mb-1\.5{margin-bottom:0.375rem}.sm\:mb-3{margin-bottom:0.75rem}.sm\:mt-2\.5{margin-top:0.625rem}.sm\:w-auto{width:auto}.sm\:translate-y-6{--tw-translate-y:1.5rem;transform:translate(var(--tw-translate-x), var(--tw-translate-y)) rotate(var(--tw-rotate)) skewX(var(--tw-skew-x)) skewY(var(--tw-skew-y)) scaleX(var(--tw-scale-x)) scaleY(var(--tw-scale-y))}.sm\:grid-cols-3{grid-template-columns:repeat(3, minmax(0, 1fr))}.sm\:flex-row{flex-direction:row}.sm\:items-center{align-items:center}.sm\:justify-start{justify-content:flex-start}.sm\:gap-2\.5{gap:0.625rem}.sm\:gap-5{gap:1.25rem}.sm\:p-10{padding:2.5rem}.sm\:p-7{padding:1.75rem}.sm\:p-8{padding:2rem}.sm\:px-7{padding-left:1.75rem;padding-right:1.75rem}.sm\:px-8{padding-left:2rem;padding-right:2rem}.sm\:py-20{padding-top:5rem;padding-bottom:5rem}.sm\:py-24{padding-top:6rem;padding-bottom:6rem}.sm\:py-5{padding-top:1.25rem;padding-bottom:1.25rem}.sm\:text-2xl{font-size:1.5rem;line-height:2rem}.sm\:text-3xl{font-size:1.875rem;line-height:2.25rem}.sm\:text-4xl{font-size:2.25rem;line-height:2.5rem}.sm\:text-\[13px\]{font-size:13px}.sm\:text-\[18px\]{font-size:18px}.sm\:text-\[80px\]{font-size:80px}.sm\:text-base{font-size:1rem;line-height:1.5rem}.sm\:text-sm{font-size:0.875rem;line-height:1.25rem}.sm\:text-xl{font-size:1.25rem;line-height:1.75rem}}@media (min-width: 768px){.md\:grid-cols-4{grid-template-columns:repeat(4, minmax(0, 1fr))}.md\:text-\[102px\]{font-size:102px}}@media (min-width: 1024px){.lg\:col-span-5{grid-column:span 5 / span 5}.lg\:col-span-7{grid-column:span 7 / span 7}.lg\:grid-cols-12{grid-template-columns:repeat(12, minmax(0, 1fr))}}</style></head>
<body>

  <header class="ff-mast absolute top-0 inset-x-0 z-40 px-5 sm:px-8 py-4 sm:py-5 flex items-center justify-start pointer-events-none">
    <a href="{{home}}" class="pointer-events-auto inline-flex items-center group" aria-label="فُلك فيلم — الرئيسية">
      <span class="ff-wordmark">{{brand_image}}
      </span>
    </a>
  </header>

  <main id="top">
    <section class="relative min-h-screen w-full flex flex-col items-center justify-center px-5 pt-28 pb-16 overflow-hidden">
      <div class="relative z-10 max-w-3xl w-full mx-auto text-center flex flex-col items-center">
        <h1 class="hero-title font-display text-[54px] sm:text-[80px] md:text-[102px] tracking-[-0.025em] leading-[1.05] text-ink mb-8">
          <span class="hero-line font-bold text-[0.76em] translate-y-4 sm:translate-y-6 mb-2 sm:mb-3">{{B6}}</span>
          <span class="hero-line font-bold mb-1 sm:mb-1.5">{{B7}}</span>
          <span class="hero-line mt-1.5 sm:mt-2.5">
            <span class="accent-word">{{B8}}</span>
          </span>
        </h1>

        <p class="text-[15px] sm:text-[18px] text-muted leading-relaxed max-w-[540px] mx-auto mb-10 font-normal">
          {{B9}}
        </p>

        <div class="flex flex-col sm:flex-row items-center justify-center gap-3.5 w-full sm:w-auto">
          <a
            href="#courses"
            class="w-full sm:w-auto inline-flex items-center justify-center bg-tealBrand hover:bg-[#1b3b2f] active:bg-[#1b3b2f] text-white text-[15px] font-semibold px-8 py-4 rounded-full shadow-[0_12px_28px_rgba(17, 108, 81, 0.25)] transition-all hover:-translate-y-0.5"
          >
            {{B10}}
          </a>

          <a
            href="#stats"
            class="w-full sm:w-auto inline-flex items-center justify-center sm:justify-start gap-3 bg-surface hover:bg-neutral-50 border border-ink/20 text-ink px-5 py-2.5 pr-3 rounded-full shadow-[0_10px_24px_rgba(10,10,10,0.08)] transition-all hover:-translate-y-0.5"
          >
            <span class="w-10 h-10 rounded-full bg-goldBrand/25 border border-goldBrand flex items-center justify-center text-ink shrink-0" aria-hidden="true">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3 13.125C3 12.504 3.504 12 4.125 12h2.25c.621 0 1.125.504 1.125 1.125v6.75C7.5 20.496 6.996 21 6.375 21h-2.25A1.125 1.125 0 013 19.875v-6.75zM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V8.625zM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25C20.496 3 21 3.504 21 4.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V4.125z"></path>
              </svg>
            </span>
            <span class="flex flex-col text-right leading-tight pl-2">
              <span class="text-sm font-bold text-ink">{{B11}}</span>
              <span class="inline-flex items-center gap-1.5 text-xs text-muted mt-0.5">
                <span class="status-dot-gold w-2 h-2 rounded-full inline-block"></span>
                <span>{{B12}}</span>
              </span>
            </span>
          </a>
        </div>
      </div>
    </section>

    <div class="chapter-divider py-2" aria-hidden="true">
      
    </div>

    <section id="courses" data-has-courses="{{open}}" class="w-full px-5 py-20 sm:py-24">
      <div class="max-w-5xl mx-auto">
        <div class="text-center max-w-2xl mx-auto mb-12">
          <span class="inline-block text-xs font-bold text-ink bg-goldBrand px-3.5 py-1 rounded-full mb-3">
            {{B13}}
          </span>
          <h2 class="text-2xl sm:text-4xl font-bold tracking-tight text-ink mb-3">
            {{B14}}
          </h2>
          <p id="coursesSubtitle" class="text-sm sm:text-base text-muted leading-relaxed">
            {{none}}
          </p>
        </div>

        <div id="coursesAvailableBox" class="max-w-2xl mx-auto hidden">
          {{cards}}<article class="bg-surface border-2 border-ink rounded-2xl overflow-hidden shadow-[6px_6px_0px_#0a0a0a] flex flex-col">
            <div class="clapper-line"></div>
            <div class="p-6 sm:p-8 flex-1 flex flex-col">
              <div class="flex flex-wrap items-center justify-between gap-2 mb-4">
                <div class="inline-flex items-center gap-2">
                  <span class="inline-block text-xs font-bold px-3 py-1 rounded-full bg-goldBrand text-ink">
                    {{cohort}}
                  </span>
                  <span class="inline-flex items-center gap-1.5 text-xs font-semibold text-tealBrand bg-tealBrand/10 px-2.5 py-1 rounded-full">
                    <span class="status-dot w-2 h-2 rounded-full bg-tealLight"></span>
                    {{B15}}
                  </span>
                </div>
                <span class="text-xs font-semibold text-muted">{{B16}}</span>
              </div>

              <h3 class="text-xl sm:text-2xl font-bold text-ink leading-snug mb-3">
                {{courseName}}
              </h3>

              <div class="ff-course-facts bg-surface border border-ink/15 rounded-xl p-4 mb-5 space-y-2 text-sm">
                <div class="flex items-center justify-between gap-3 border-b border-ink/10 pb-2">
                  <span class="text-muted font-medium">{{B18}}</span>
                  <span class="font-bold text-ink">{{B19}}</span>
                </div>
                <div class="flex items-center justify-between gap-3 border-b border-ink/10 pb-2">
                  <span class="text-muted font-medium">{{B20}}</span>
                  <span class="font-bold text-ink">{{B21}}</span>
                </div>
                <div class="flex items-center justify-between gap-3">
                  <span class="text-muted font-medium">{{B22}}</span>
                  <span class="font-bold text-ink">{{time}}</span>
                </div>
              </div>

              <div class="mt-auto pt-4 border-t border-ink/15 flex flex-wrap items-center justify-between gap-4">
                <div>
                  <span class="block text-xs text-muted font-medium">{{B23}}</span>
                  <div class="flex items-baseline gap-2">
                    <span class="text-xl font-bold text-ink">{{eg}}</span>
                    <span class="text-xl font-bold text-ink">/</span>
                    <span class="text-xl font-bold text-ink" dir="ltr">{{usd}}</span>
                  </div>
                </div>
                <a
                  href="{{detail}}"
                  class="inline-flex items-center justify-center bg-tealBrand hover:bg-[#1b3b2f] active:bg-[#1b3b2f] text-white text-sm font-bold px-6 py-3 rounded-full transition shadow-[0_6px_16px_rgba(17, 108, 81, 0.22)]"
                >
                  {{B24}}
                </a>
              </div>
            </div>
          </article>{{endcards}}
        </div>

        <div id="waitlistCard" class="max-w-2xl mx-auto">
          <article class="bg-surface border-2 border-ink rounded-2xl overflow-hidden shadow-[6px_6px_0px_#0a0a0a]">
            <div class="clapper-line"></div>

            <button
              id="waitlistToggle"
              type="button"
              aria-expanded="false"
              aria-controls="waitlistPanel"
              class="w-full p-6 sm:p-7 flex items-center justify-between gap-4 text-right hover:bg-neutral-50 transition cursor-pointer"
            >
              <div>
                <h3 class="text-xl sm:text-2xl font-bold text-ink leading-snug">{{B25}}</h3>
                <p class="text-sm text-muted mt-0.5">{{B26}}</p>
              </div>
              <span class="w-10 h-10 rounded-full border-2 border-ink bg-neutral-50 flex items-center justify-center shrink-0" aria-hidden="true">
                <svg class="acc-chevron w-5 h-5 text-ink" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
                </svg>
              </span>
            </button>

            <div id="waitlistPanel" hidden class="border-t border-ink/15 px-6 sm:px-7 py-6 bg-surface">
              <form id="waitlistForm" class="space-y-4" novalidate>
                <div class="bg-surface border border-ink/15 rounded-xl p-4">
                  <label for="wlName" class="block text-sm font-bold text-ink mb-2">
                    {{B27}} <span class="text-red-600">*</span>
                  </label>
                  <input
                    id="wlName" name="name" type="text" required placeholder="{{ph68}}"
                    class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink outline-none transition"
                  />
                </div>

                <div class="bg-surface border border-ink/15 rounded-xl p-4">
                  <label for="wlEmail" class="block text-sm font-bold text-ink mb-2">
                    {{B28}} <span class="text-red-600">*</span>
                  </label>
                  <input
                    id="wlEmail" name="email" type="email" autocomplete="email" autocapitalize="none" spellcheck="false" maxlength="240" aria-describedby="emailHelp emailError" required dir="ltr" placeholder="{{ph69}}"
                    class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink text-left outline-none transition"
                  />
                  <p id="emailHelp" dir="auto" class="text-sm text-muted">{{emailHelp}}</p>
                  <p id="emailError" role="alert" class="text-sm text-red-700"></p>
                  <div id="emailCheck" hidden class="text-sm mt-2">
                    هل تقصد <button type="button" id="emailFix" dir="ltr" class="underline text-tealDark"></button>؟
                    <button type="button" id="emailKeep" class="underline">العنوان صحيح</button>
                  </div>
                </div>

                <div class="bg-surface border border-ink/15 rounded-xl p-4">
                  <label for="wlWhatsapp" class="block text-sm font-bold text-ink mb-2">
                    {{B29}} <span class="text-red-600">*</span>
                  </label>
                  <input
                    id="wlWhatsapp" name="whatsapp" type="tel" required dir="ltr" placeholder="{{ph70}}"
                    class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink text-left outline-none transition"
                  />
                </div>

                <div class="bg-surface border border-ink/15 rounded-xl p-4">
                  <label id="countryLabel" for="countryToggle" class="block text-sm font-bold text-ink mb-2">
                    {{B30}} <span class="text-red-600" aria-hidden="true">*</span>
                  </label>
                  <button type="button" id="countryToggle" aria-expanded="false" aria-controls="countryPanel"
                    aria-labelledby="countryLabel countryValue" class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink flex items-center justify-between cursor-pointer">
                    <span id="countryValue">
                      <span id="wlCountryHint" class="text-muted">{{countryHint}}</span>
                      <span id="selectedCountryBadge"></span>
                    </span>
                    <svg class="acc-chevron w-4 h-4 text-muted" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24" aria-hidden="true">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7" />
                    </svg>
                  </button>

                  <div id="countryPanel" hidden class="pt-4 bg-surface">
                    <div id="countryList" role="radiogroup" aria-labelledby="countryLabel" aria-required="true" data-other-label="{{countryOther}}" class="grid grid-cols-2 sm:grid-cols-3 gap-2 text-sm"></div>
                    <div id="otherCountryWrap" class="mt-3 hidden">
                      <input
                        id="wlOtherCountry" name="country_other" type="text" placeholder="{{ph71}}"
                        class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink outline-none"
                      />
                    </div>
                  </div>
                </div>

                <div class="bg-surface border border-ink/15 rounded-xl p-4">
                  <label for="wlCity" class="block text-sm font-bold text-ink mb-2">
                    {{cityLabel}} <span class="text-red-600" aria-hidden="true">*</span>
                  </label>
                  <input id="wlCity" name="city" type="text" required maxlength="100" autocomplete="address-level2" placeholder="{{cityPlaceholder}}"
                    class="w-full border-b border-ink/25 focus:border-tealBrand bg-transparent py-1.5 text-sm text-ink" />
                </div>
                <div class="pt-1 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                  <button
                    id="wlSubmit" type="submit"
                    class="inline-flex items-center justify-center bg-tealBrand hover:bg-[#1b3b2f] active:bg-[#1b3b2f] disabled:opacity-60 text-white text-sm font-bold px-7 py-3.5 rounded-full transition cursor-pointer"
                  >
                    {{B31}}
                  </button>
                  <span class="text-xs text-muted">{{B32}}</span>
                </div>

                <p id="waitlistMsg" role="status" aria-live="polite" class="text-sm font-semibold hidden"></p>
              </form>
            </div>
          </article>
        </div>
      </div>
    </section>

    <div class="chapter-divider py-2" aria-hidden="true">
      
    </div>

    <section id="stats" class="w-full py-16 sm:py-20 px-5">
      <div class="max-w-5xl mx-auto">
        <div class="text-center mb-10">
          <span class="inline-block text-xs font-bold text-ink bg-goldBrand px-3.5 py-1 rounded-full mb-3">{{B33}}</span>
          <h2 class="text-2xl sm:text-3xl font-bold text-ink">{{B34}}</h2>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 sm:gap-5 max-w-4xl mx-auto mb-10 text-center">
          <div class="bg-surface border border-ink/15 rounded-2xl p-5 shadow-[0_4px_16px_rgba(10,10,10,0.05)]">
            <span class="block text-3xl sm:text-4xl font-bold text-ink mb-1">{{B37}}</span>
            <span class="text-xs sm:text-sm font-medium text-muted">{{B38}}</span>
          </div>
          <div class="bg-surface border border-ink/15 rounded-2xl p-5 shadow-[0_4px_16px_rgba(10,10,10,0.05)]">
            <span class="block text-3xl sm:text-4xl font-bold text-ink mb-1">{{B39}}</span>
            <span class="text-xs sm:text-sm font-medium text-muted">{{B40}}</span>
          </div>
          <div class="bg-surface border border-ink/15 rounded-2xl p-5 shadow-[0_4px_16px_rgba(10,10,10,0.05)]">
            <span class="block text-3xl sm:text-4xl font-bold text-ink mb-1">{{B35}}</span>
            <span class="text-xs sm:text-sm font-medium text-muted">{{B36}}</span>
          </div>
          <div class="bg-surface border border-ink/15 rounded-2xl p-5 shadow-[0_4px_16px_rgba(10,10,10,0.05)]">
            <span class="block text-3xl sm:text-4xl font-bold text-ink mb-1">{{B41}}</span>
            <span class="text-xs sm:text-sm font-medium text-muted">{{B42}}</span>
          </div>
        </div>

        <div class="max-w-4xl mx-auto bg-surface border-2 border-ink rounded-3xl p-6 sm:p-8 shadow-[6px_6px_0px_#0a0a0a]">
          <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div class="lg:col-span-5 flex flex-col items-center justify-center gap-4">
              <div class="globe-frame flex items-center justify-center" aria-hidden="true">
                <svg viewBox="0 0 240 240" class="w-full h-full" xmlns="http://www.w3.org/2000/svg">
                  <defs>
                    <clipPath id="globeClip">
                      <circle cx="120" cy="120" r="106" />
                    </clipPath>
                    <radialGradient id="globeShade" cx="35%" cy="28%" r="72%">
                      <stop offset="0%" stop-color="#ffffff" stop-opacity="0.72" />
                      <stop offset="65%" stop-color="#F1F3EE" stop-opacity="0.35" />
                      <stop offset="100%" stop-color="#116c51" stop-opacity="0.18" />
                    </radialGradient>
                  </defs>
                  <circle cx="120" cy="120" r="106" fill="url(#globeShade)" stroke="#0e4236" stroke-width="1.5" stroke-opacity="0.35" />
                  <g clip-path="url(#globeClip)">
                    <ellipse cx="120" cy="58" rx="84" ry="16" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.18" />
                    <ellipse cx="120" cy="88" rx="101" ry="20" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.2" />
                    <line x1="14" y1="120" x2="226" y2="120" stroke="#116c51" stroke-width="1.2" stroke-opacity="0.26" stroke-dasharray="4 4" />
                    <ellipse cx="120" cy="152" rx="101" ry="20" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.2" />
                    <ellipse cx="120" cy="182" rx="84" ry="16" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.18" />
                    <ellipse cx="120" cy="120" rx="38" ry="106" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.18" />
                    <ellipse cx="120" cy="120" rx="74" ry="106" fill="none" stroke="#0e4236" stroke-width="1" stroke-opacity="0.18" />
                    <line x1="120" y1="14" x2="120" y2="226" stroke="#0e4236" stroke-width="1" stroke-opacity="0.18" />
                    <path d="M26 78 C38 66, 62 66, 72 80 C80 92, 68 112, 54 128 C44 138, 30 132, 26 116 Z" fill="#116c51" fill-opacity="0.18" stroke="#116c51" stroke-width="1" stroke-opacity="0.32" />
                    <path d="M90 74 C106 64, 134 66, 146 82 C156 96, 144 114, 132 126 C126 144, 118 160, 106 154 C96 148, 98 130, 92 114 C82 104, 80 86, 90 74 Z" fill="#116c51" fill-opacity="0.18" stroke="#116c51" stroke-width="1" stroke-opacity="0.32" />
                    <path d="M138 68 C156 58, 184 64, 196 84 C204 102, 190 124, 170 134 C156 140, 140 128, 140 108 C140 94, 132 78, 138 68 Z" fill="#116c51" fill-opacity="0.18" stroke="#116c51" stroke-width="1" stroke-opacity="0.32" />
                    <path d="M168 148 C182 142, 200 148, 202 162 C202 174, 186 182, 172 176 C160 170, 158 154, 168 148 Z" fill="#116c51" fill-opacity="0.18" stroke="#116c51" stroke-width="1" stroke-opacity="0.32" />
                    <circle cx="54" cy="96" r="4.5" fill="#116c51" stroke="#F1F3EE" stroke-width="1.4" />
                    <circle cx="116" cy="98" r="4.5" fill="#116c51" stroke="#F1F3EE" stroke-width="1.4" />
                    <circle cx="128" cy="80" r="4.5" fill="#116c51" stroke="#F1F3EE" stroke-width="1.4" />
                    <circle cx="164" cy="92" r="4.5" fill="#116c51" stroke="#F1F3EE" stroke-width="1.4" />
                    <circle cx="182" cy="162" r="4.5" fill="#116c51" stroke="#F1F3EE" stroke-width="1.4" />
                    <g font-family="IBM Plex Sans Arabic, sans-serif" font-weight="700" text-anchor="middle" style="paint-order: stroke; stroke: #F1F3EE; stroke-width: 3.5px; stroke-linejoin: round;">
                      <text x="54" y="114" font-size="9.5" fill="#0e4236">{{B43}}</text>
                      <text x="128" y="69" font-size="10" fill="#0e4236">{{B44}}</text>
                      <text x="115" y="118" font-size="10.5" fill="#0e4236">{{B45}}</text>
                      <text x="172" y="111" font-size="10.5" fill="#0e4236">{{B46}}</text>
                      <text x="166" y="179" font-size="9.5" fill="#0e4236">{{B47}}</text>
                    </g>
                  </g>
                </svg>
              </div>
            </div>

            <div class="lg:col-span-7 text-right">
              <div class="mb-5">
                <div class="inline-flex items-center gap-2 text-xs sm:text-sm font-semibold text-tealDark mb-2">
                  <span class="w-2.5 h-2.5 rounded-full bg-goldBrand inline-block"></span>
                  <span>{{B48}}</span>
                </div>
                <h3 class="text-xl sm:text-2xl font-bold text-ink mb-2">{{B49}}</h3>
                <p class="text-sm sm:text-base text-muted leading-relaxed">
                  {{B50}}
                </p>
              </div>

              <div class="flex flex-wrap gap-2" aria-label="الدول العربية الـ13 المشاركة">
                {{worldTags}}<span class="px-3.5 py-1.5 rounded-full bg-neutral-100 border border-ink/15 text-xs sm:text-sm font-medium text-ink">{{countryName}}</span>{{endWorldTags}}
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <div class="chapter-divider py-2" aria-hidden="true">
      
    </div>

    <section id="testimonials" class="w-full px-5 py-20 sm:py-24">
      <div class="max-w-4xl mx-auto">
        <div class="text-center mb-10">
          <span class="inline-block text-xs font-bold text-ink bg-goldBrand px-3.5 py-1 rounded-full mb-3">{{B64}}</span>
          <h2 class="text-2xl sm:text-4xl font-bold text-ink">{{B65}}</h2>
        </div>

        <article class="bg-surface border-2 border-ink rounded-2xl p-6 sm:p-10 shadow-[6px_6px_0px_#0a0a0a]">
          <div class="font-serifAccent text-5xl leading-none text-goldBrand select-none mb-3" aria-hidden="true">”</div>
          <blockquote id="testiQuote" class="text-base sm:text-xl text-ink leading-relaxed font-medium mb-6 transition-opacity duration-200">
            الماستر كلاس أكثر من رائع؛ يمنحك تغطية واسعة عن جميع مراحل إنتاج الوثائقي، ويزيل العراقيل اللي ممكن تواجهك في بداية انطلاقك، وأهم حاجة إنه يمنحك حلول بديلة عشان يسهل عليك إنك تبدأ في إطلاق فيلمك. كل الشكر لمستر علي حجازي.
          </blockquote>

          <div class="pt-5 border-t border-ink/15 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div>
              <div id="testiAuthor" class="font-bold text-ink text-base">محمد خالد – مصر</div>
              <div id="testiCourse" class="text-xs sm:text-sm text-muted mt-0.5">ماستر كلاس صناعة الأفلام الوثائقية · الدورة 18</div>
            </div>

            <div class="flex items-center gap-3">
              <button id="testiPrev" type="button" class="w-10 h-10 rounded-full border border-ink/25 hover:border-ink hover:bg-neutral-100 flex items-center justify-center transition cursor-pointer" aria-label="التقييم السابق">→</button>
              <span id="testiCounter" class="text-xs sm:text-sm font-bold text-ink tabular-nums min-w-[54px] text-center">1 / 6</span>
              <button id="testiNext" type="button" class="w-10 h-10 rounded-full border border-ink/25 hover:border-ink hover:bg-neutral-100 flex items-center justify-center transition cursor-pointer" aria-label="التقييم التالي">←</button>
            </div>
          </div>

          <div class="mt-6 h-1.5 w-full bg-neutral-200 rounded-full overflow-hidden">
            <div id="testiProgress" class="h-full bg-tealBrand rounded-full transition-all duration-300" style="width: 16.66%"></div>
          </div>
        </article>
      </div>
    </section>
  </main>

  {{site_footer}}

  <script>
    (function () {
      const WAITLIST_ENDPOINT = {{endpoint}};

      const coursesSection = document.getElementById('courses');
      const coursesBox = document.getElementById('coursesAvailableBox');
      const waitlistCard = document.getElementById('waitlistCard');
      const coursesSubtitle = document.getElementById('coursesSubtitle');

      function setCoursesAvailability(hasCourses) {
        const available = Boolean(hasCourses);
        if (coursesSection) coursesSection.dataset.hasCourses = String(available);
        if (coursesBox) coursesBox.classList.toggle('hidden', !available);
        if (waitlistCard) waitlistCard.classList.toggle('hidden', available);
        if (coursesSubtitle) {
          coursesSubtitle.textContent = {{subtitle}};
        }
      }

      window.FoulkCourses = { setAvailability: setCoursesAvailability };

      const initialFlag =
        typeof window.FOULK_HAS_OPEN_COURSES === 'boolean'
          ? window.FOULK_HAS_OPEN_COURSES
          : coursesSection?.dataset.hasCourses === 'true';
      setCoursesAvailability(initialFlag);

      const COUNTRIES = {{countries}};

      const countryList = document.getElementById('countryList');
      const otherWrap = document.getElementById('otherCountryWrap');
      const otherInput = document.getElementById('wlOtherCountry');
      const countryToggle = document.getElementById('countryToggle');
      const countryPanel = document.getElementById('countryPanel');
      const countryBadge = document.getElementById('selectedCountryBadge');

      const otherLabel = countryList.dataset.otherLabel || 'أخرى';
      if (countryList) {
        COUNTRIES.forEach((name) => {
          const lbl = document.createElement('label');
          lbl.className = 'flex items-center gap-2 cursor-pointer py-1';
          lbl.innerHTML = '<input type="radio" name="country" required class="accent-tealBrand" /><span></span>';lbl.firstElementChild.value=name;lbl.lastElementChild.textContent=name;
          countryList.appendChild(lbl);
        });

        const otherLbl = document.createElement('label');
        otherLbl.className = 'flex items-center gap-2 cursor-pointer py-1';
        otherLbl.innerHTML = `<input type="radio" name="country" value="أخرى" required class="accent-tealBrand" /><span></span>`;
        otherLbl.lastElementChild.textContent = otherLabel;
        countryList.appendChild(otherLbl);

        countryList.addEventListener('change', (e) => {
          const val = e.target.value;
          const isOther = val === 'أخرى';
          otherWrap.classList.toggle('hidden', !isOther);
          otherInput.required = isOther;
          countryBadge.textContent = isOther ? otherInput.value.trim() || otherLabel : val;
          if (!isOther) {
            countryToggle.setAttribute('aria-expanded', 'false');
            countryPanel.hidden = true;
            countryToggle.focus({preventScroll:true});
          } else otherInput.focus();
        });
      }

      if (countryToggle && countryPanel) {
        countryToggle.addEventListener('click', () => {
          const open = countryToggle.getAttribute('aria-expanded') === 'true';
          countryToggle.setAttribute('aria-expanded', String(!open));
          countryPanel.hidden = open;
        });
      }

      if (otherInput) {
        otherInput.addEventListener('input', () => {
          const v = otherInput.value.trim();
          countryBadge.textContent = v || otherLabel;
        });
      }

      const waitlistToggle = document.getElementById('waitlistToggle');
      const waitlistPanel = document.getElementById('waitlistPanel');
      if (waitlistToggle && waitlistPanel) {
        waitlistToggle.addEventListener('click', () => {
          const expanded = waitlistToggle.getAttribute('aria-expanded') === 'true';
          waitlistToggle.setAttribute('aria-expanded', String(!expanded));
          waitlistPanel.hidden = expanded;
        });
      }

      const waitlistForm = document.getElementById('waitlistForm');
      const waitlistMsg = document.getElementById('waitlistMsg');
      const waitlistSubmit = document.getElementById('wlSubmit');

      if (waitlistForm) {
        const mail = document.getElementById('wlEmail');
        const error = document.getElementById('emailError');
        const check = document.getElementById('emailCheck');
        const fix = document.getElementById('emailFix');
        let confirmed = '';
        function mailError(message) {
          error.textContent = message;
          check.hidden = true;
          if (message) mail.setAttribute('aria-invalid','true');
          else mail.removeAttribute('aria-invalid');
        }
        function validateMail() {
          const value = mail.value.trim();
          const [user,domain=''] = value.split('@');
          let message = '';
          if (!value) message = 'اكتب بريدك الإلكتروني لاستكمال الطلب.';
          else if (mail.validity.typeMismatch || !/\.[a-z]{2,63}$/i.test(domain) ||
                   user.length > 64 || /^\.|\.$|\.\./.test(user)) {
            message = 'راجع البريد الإلكتروني. اكتب الاسم ثم علامة @ ثم النطاق كاملًا، من غير مسافات.';
          }
          mailError(message);
          if (message) return false;
          const corrections = { 'gmial.com':'gmail.com', 'gamil.com':'gmail.com', 'gmail.con':'gmail.com',
            'gmail.cm':'gmail.com', 'hotmail.con':'hotmail.com', 'yahoo.con':'yahoo.com', 'outlook.con':'outlook.com' };
          const suggested = corrections[domain.toLowerCase()];
          if (suggested && confirmed !== value) {
            fix.textContent = user + '@' + suggested;
            check.hidden = false;
            return false;
          }
          return true;
        }
        mail.addEventListener('input', () => { confirmed = ''; mailError(''); });
        mail.addEventListener('blur', () => { if (mail.value) validateMail(); });
        fix.addEventListener('click', () => { mail.value = fix.textContent; check.hidden = true; mail.focus(); });
        document.getElementById('emailKeep').addEventListener('click', () => {
          confirmed = mail.value.trim();
          check.hidden = true;
          mail.focus();
        });
        waitlistForm.addEventListener('reset', () => { confirmed = ''; mailError(''); });
        const residence = document.getElementById('wlCity');
        residence.addEventListener('input', () => {
          if (residence.hasAttribute('aria-invalid')) {
            residence.removeAttribute('aria-invalid');
            waitlistMsg.textContent = '';
          }
        });
        waitlistForm.addEventListener('submit', async (e) => {
          e.preventDefault();
          const fd = new FormData(waitlistForm);
          const name = (fd.get('name') || '').toString().trim();
          const email = (fd.get('email') || '').toString().trim();
          const whatsapp = (fd.get('whatsapp') || '').toString().trim();
          const countryChoice = (fd.get('country') || '').toString().trim();
          const country = countryChoice === 'أخرى'
            ? (fd.get('country_other') || '').toString().trim()
            : countryChoice;

          waitlistMsg.textContent = '';
          if (!validateMail()) {
            (check.hidden ? mail : fix).focus();
            return;
          }
          if (!name || !whatsapp || !country) {
            waitlistMsg.textContent = {{msg1}};
            waitlistMsg.className = 'text-sm font-semibold text-red-700 pt-1';
            return;
          }

          const city = residence.value.trim();
          if (!city) {
            waitlistMsg.textContent = 'اكتب ' + residence.labels[0].firstChild.textContent.trim() + ' لاستكمال الطلب.';
            waitlistMsg.className = 'text-sm font-semibold text-red-700 pt-1';
            residence.setAttribute('aria-invalid','true');
            residence.focus();
            return;
          }
          waitlistSubmit.disabled = true;
          const payload = { name, email, whatsapp, country, city, source: 'homepage-waitlist' };

          if (!WAITLIST_ENDPOINT) {
            waitlistMsg.textContent = 'تم التحقق من البيانات؛ أضف WAITLIST_ENDPOINT لحفظها تلقائيًا.';
            waitlistMsg.className = 'text-sm font-semibold text-tealDark pt-1';
            waitlistForm.reset();
            countryBadge.textContent = '';
            otherWrap.classList.add('hidden');
            otherInput.required = false;
            countryToggle.setAttribute('aria-expanded','false');
            countryPanel.hidden = true;
            waitlistSubmit.disabled = false;
            return;
          }

          try {
            const res = await fetch(WAITLIST_ENDPOINT, {
              method: 'POST',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify(payload)
            });
            if (!res.ok) {
              const body = await res.json().catch(() => null);
              if (body?.code === 'invalid_email') {
                mailError(body.message);
                mail.focus();
                return;
              }
              throw new Error('failed');
            }
            waitlistMsg.textContent = {{msg2}};
            waitlistMsg.className = 'text-sm font-semibold text-tealDark pt-1';
            waitlistForm.reset();
            countryBadge.textContent = '';
            otherWrap.classList.add('hidden');
            otherInput.required = false;
            countryToggle.setAttribute('aria-expanded','false');
            countryPanel.hidden = true;
          } catch (_) {
            waitlistMsg.textContent = {{msg3}};
            waitlistMsg.className = 'text-sm font-semibold text-red-700 pt-1';
          } finally {
            waitlistSubmit.disabled = false;
          }
        });
      }

      {{review_script}}
    })();
  </script>
</body>
</html>

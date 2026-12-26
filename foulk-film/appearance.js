(()=>{
 const {theme,options,preview}=window.ffStyle
 const style=document.createElement('style')
 document.head.append(style)
 const top=document.querySelector('#top')
 const hero=top?.querySelector('section')
 hero?.classList.add('ff-opening')
 const world=document.querySelector('.globe-frame')?.closest('.max-w-4xl')
 world?.classList.add('ff-world-panel')
 const sections={hero:'.ff-opening',courses:'#courses',stats:'#stats',world:'.ff-world-panel',testimonials:'#testimonials',about:'#ffAbout',topics:'#ffAxS',teacher:'#ff .main > section:has(.speaker-card)',calendar:'#ffCalS',faq:'#ff .faq',footer:'.ff-footer'}
 const program=document.querySelector('#ff .main:has(#ffAbout)')
 const homeOrder=['hero','courses','stats','world','testimonials']
 const original=world?.parentElement
 const standalone=document.createElement('section')
 standalone.className='ff-world-alone px-5 py-16'
 const defaults=new Map(Array.from(document.querySelectorAll('img.ff-brand-image'),i=>[i,i.src]))
 const controls='#top a[href="#courses"],#courses article a:not(.ff-teacher-link),#ff .cta,#ff #ffDockBook,#ff .ff-btn-primary,#wlSubmit,#ff .reviews-btn'
 const cards='#courses article,#testimonials article,#ff .box,#ff .ff-modal,#stats .grid > div:not(:has(.globe-frame))'
 const slug=s=>String(s).replace(/["\\\n\r]/g,'')
 const url=s=>'url("'+slug(s)+'")'
 function render(d){
  let css=''
  const rule=(sel,decl)=>{css+=sel+'{'+decl+'!important}'}
  const set=(key,sel,prop,unit='')=>{if(d[key]!=null&&d[key]!=='')rule(sel,prop+':'+d[key]+unit)}
  const fonts={plex:'"IBM Plex Sans Arabic",sans-serif',system:'system-ui,sans-serif',tahoma:'Tahoma,sans-serif',arial:'Arial,sans-serif'}
  if(d.fontFile&&d.font==='custom'){
   css+='@font-face{font-family:FFCustom;font-display:swap;src:'+url(d.fontFile)+'}'
   fonts.custom='FFCustom,sans-serif'
  }
  if(fonts[d.font])rule('html body,html body *:not(svg),html body #ff *','font-family:'+fonts[d.font])
  const text='#top p,#top article p,#ff .box p,#ff .rule-card p,#ff .page-head p'
  set('weight',text,'font-weight');set('leading',text,'line-height');set('tracking',text,'letter-spacing','px')
  set('primary','#top .hero-title .accent-word,#top .text-teal,#ff .cohort-toggle,#ff .cd-grid b','color')
  set('primary','#top .hero-title .accent-word','-webkit-text-stroke-color')
  set('primary',controls+',#ff .cal-day.is-session','background')
  set('second','#top .bg-goldBrand,#top .status-dot-gold,#ff .speaker-badge,#ff .rg [aria-pressed=true]','background')
  set('text',text+',#top :is(h1,h2,h3),#ff :is(h1,h2,h3),#top .hero-title .hero-line:first-child','color')
  set('links','body a:not(.cta),#ff a:not(.cta)','color')
  if(d.base||d.gradient||d.image){
   let bg=d.gradient?'linear-gradient('+(d.base||'#fafaf8')+','+d.gradient+')':d.base||'#fafaf8'
   rule('html body','background:'+(d.image?url(d.image)+' center/cover fixed,':'')+bg)
   rule('html body #ff','background:transparent')
  }
  if(d.grain!=null)rule('html body::before','opacity:'+d.grain/100)
  for(const [el,src] of defaults){
   const dark=!!el.closest('.ff-footer'),next=(dark?d.darkLogo:d.lightLogo)||src
   if(next!==el.src)el.src=next
  }
  if(d.darkLogo)rule('.ff-footer .ff-foot-brand','filter:none')
  set('place','body .ff-mast','justify-content')
  set('button',controls,'background');set('btnText',controls,'color')
  set('hover',':is('+controls+'):hover','background')
  set('btnRadius',controls,'border-radius','px')
  if(d.btnBorder)rule(controls,'border:1px solid '+d.btnBorder)
  set('surface',cards,'background');set('radius',cards,'border-radius','px');set('stroke',cards,'border-color')
  if(d.shadow!=null)rule(cards,'box-shadow:'+d.shadow+'px '+d.shadow+'px 0 '+(d.stroke||'#111'))
  set('icons','.ff-footer .ff-social a','color')
  for(const prop of ['width','height']){
   set('footLogo','.ff-footer .ff-foot-brand',prop,'px')
   set('iconSize','.ff-footer .ff-social svg',prop,'px')
  }
  set('footText','.ff-footer,.ff-footer .ff-contact a,.ff-footer .ff-contact small','color')
  if(d.footOrder){
   const items={social:['social','foot-brand','contact'],reverse:['contact','social','foot-brand'],brand:['foot-brand','social','contact']}
   items[d.footOrder].forEach((id,i)=>rule('.ff-footer .ff-'+id,'order:'+i))
  }
  for(const p of ['d','m']){
   css+='@media ('+(p==='d'?'min-width:768px':'max-width:767px')+'){'
   set(p+'Body',text,'font-size','px');set(p+'Head','#top h2,#ff h3,#ff .page-head h1','font-size','px')
   set(p+'Hero','#top .hero-title','font-size','px')
   for(const prop of ['width','height'])set(p+'Logo','.ff-mast .ff-wordmark,#ff .brand .logo',prop,'px')
   set(p+'Button',controls,'min-height','px');set(p+'Space','#top > section','padding-block','px')
   set(p+'Card','#courses .clapper-line + div,#testimonials article,#ff .box','padding','px')
   css+='}'
  }
  for(const [k,sel] of Object.entries(sections)){
   if(d['hide_'+k])rule(sel,'display:none')
   set('bg_'+k,sel,'background');set('pad_'+k,sel,'padding-block','px')
  }
  if(d.hide_courses)rule('a[href="#courses"]','display:none')
  if(d.hide_stats)rule('a[href="#stats"]','display:none')
  if(d.hide_testimonials)rule('#ff .reviews-btn','display:none')
  if(program&&d.programOrder){
   for(const key of d.programOrder){
    const section=document.querySelector(sections[key])
    if(section&&section.parentElement===program)program.append(section)
   }
  }
  if(top){
   const dividers=top.querySelectorAll('.chapter-divider')
   const keys=d.order||homeOrder
   const split=world&&!d.hide_world&&(d.hide_stats||keys.indexOf('world')!==keys.indexOf('stats')+1)
   if(split){
    standalone.append(world);top.append(standalone)
   }else if(world&&standalone.isConnected){
    original.append(world);standalone.remove()
   }
   const order=keys.filter(k=>!d['hide_'+k]&&(k!=='world'||split))
   if(keys.join()!==homeOrder.join()||order.length!==4||split){
    rule('main#top','display:flex');rule('main#top','flex-direction:column')
    order.forEach((k,i)=>rule(k==='world'?'.ff-world-alone':sections[k],'order:'+i*2))
    dividers.forEach((el,i)=>{el.style.order=i*2+1;el.hidden=i>=order.length-1})
    rule('#top .chapter-divider[hidden]','display:none')
    if(order[0]!=='hero')rule('main#top','padding-top:var(--nav-height)')
   }else dividers.forEach(el=>{el.style.order='';el.hidden=false})
  }
  for(const k of options)rule({clock:'#ffBuy .cd-grid,#ffBuy .cd-title',dock:'#ff .ff-reading',faq:'#ff .faq'}[k],'display:none')
  if(d.motion==='off')css+='body *,body *::before,body *::after{animation:none!important;transition:none!important;scroll-behavior:auto!important}'
  style.textContent=css
  window.ffStyle.theme=d
 }
 render(theme)
 if(preview){
  addEventListener('message',e=>{
   if(e.origin!==location.origin||e.source!==parent||!e.data?.ffPreview)return
   render(e.data.ffPreview)
   if(e.data.sample&&hero&&!matchMedia('(prefers-reduced-motion:reduce)').matches){
    const d=e.data.ffPreview
    if(d.motion!=='off')hero.animate([{opacity:.4,transform:d.motion==='fade'?'none':d.motion==='zoom'?'scale(.96)':'translateY('+(d.strength??12)+'px)'},{opacity:1,transform:'none'}],{duration:+d.speed||420})
   }
  })
  document.addEventListener('click',e=>{if(e.target.closest('a:not([href^="#"]),#ffGoForm,#wlSubmit')){e.preventDefault();e.stopImmediatePropagation()}},true)
  document.addEventListener('submit',e=>{e.preventDefault();e.stopImmediatePropagation()},true)
 }
})()

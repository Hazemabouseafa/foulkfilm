(() => {
 const dock=document.getElementById('ffDock')
 if(dock){
  const bar=dock.parentNode,book=document.getElementById('ffBook')
  function toggle(visible){
   bar.classList.toggle('is-visible',visible)
   dock.toggleAttribute('inert',!visible)
   dock.setAttribute('aria-hidden',String(!visible))
  }
  if(window.IntersectionObserver){
   new IntersectionObserver(([entry])=>toggle(entry.boundingClientRect.bottom<=0)).observe(book)
  }else{
   const update=()=>toggle(book.getBoundingClientRect().bottom<=0)
   update()
   window.addEventListener('scroll',update,{passive:true})
  }
 }
 const reduce=matchMedia('(prefers-reduced-motion: reduce)')
 const settings=()=>window.ffStyle?.theme||{}
 const hero=document.querySelector('#top > section:first-child > div:first-child')
 const targets=[...document.querySelectorAll('#courses article,#stats > div > .text-center:not(.grid),#testimonials article,#ff .main > section')]
 const active=new WeakMap()
 function enter(el,intro=false){
  if(!el||!el.animate)return
  active.get(el)?.cancel()
  const d=settings(),effect=intro?d.heroMotion:d.motion
  if(reduce.matches||d.motion==='off'||effect==='still')return
  const n=Number(d.strength??(intro?10:12))
  const transforms={fade:'none',down:'translateY(-'+n+'px)',left:'translateX(-'+n+'px)',right:'translateX('+n+'px)',zoom:'scale('+(1-n/300)+')',out:'scale('+(1+n/300)+')'}
  const curves={soft:'cubic-bezier(.22,.75,.22,1)',smooth:'ease-in-out',linear:'linear',spring:'cubic-bezier(.24,1.42,.5,1)'}
  const frames=effect==='wipe'?[{clipPath:'inset(0 0 0 100%)'},{clipPath:'inset(0)'}]:
   [{opacity:intro||effect==='fade'?0:.68,transform:transforms[effect]||'translateY('+n+'px)'},{opacity:1,transform:'none'}]
  active.set(el,el.animate(frames,{duration:+d.speed||(intro?550:420),easing:curves[d.ease]||(intro?'ease-out':curves.soft)}))
 }
 enter(hero,true)
 if(window.ffStyle?.preview){
  let sample
  window.addEventListener('ff-replay',({detail})=>{
   active.get(sample)?.cancel()
   const visible=el=>{const r=el.getBoundingClientRect();return r.height&&r.top<innerHeight&&r.bottom>0}
   const intro=detail==='heroMotion'
   sample=intro&&hero&&visible(hero)?hero:targets.find(visible)||hero||document.querySelector('#ff .main')
   enter(sample,intro)
  })
 }
 if(settings().motion==='off'&&!window.ffStyle?.preview)return
 if(window.IntersectionObserver && Element.prototype.animate){
  const observer=new IntersectionObserver(entries=>{
   for(const {target,isIntersecting,boundingClientRect} of entries){
    if(!isIntersecting)continue
    observer.unobserve(target)
    if(boundingClientRect.top>innerHeight*.62)enter(target)
   }
  })
  targets.forEach(el=>observer.observe(el))
 }
 if(settings().motion==='off')return
 if(!window.gsap||!document.getElementById('stats'))return
 gsap.matchMedia().add('(prefers-reduced-motion: no-preference)',()=>{
  const reset=countStats()
  const frame=document.querySelector('.globe-frame')
  const stop=frame&&spinGlobe(frame)
  return ()=>{reset?.();stop?.()}
 })

 function countStats(){
  const grid=document.querySelector('#stats > div > .grid')
  if(!grid||!window.IntersectionObserver)return
  const digits='٠١٢٣٤٥٦٧٨٩'
  const counters=[]
  for(const card of grid.children){
   const node=card.firstElementChild
   const value=node.textContent
   const match=value.match(/[0-9٠-٩]+(?:[,٬][0-9٠-٩]{3})*/)
   if(!match)continue
   const target=Number(match[0].replace(/[,٬]/g,'').replace(/[٠-٩]/g,d=>digits.indexOf(d)))
   if(!Number.isSafeInteger(target)||!target)continue
   const fmt=new Intl.NumberFormat(/[٠-٩]/.test(match[0])?'ar-EG':'en-US',{useGrouping:/[,٬]/.test(match[0])})
   const label=n=>value.replace(match[0],fmt.format(n))
   const text=document.createTextNode(label(0))
   node.setAttribute('aria-label',value)
   node.replaceChildren(text)
   counters.push({card,node,text,value,target,label,last:0})
  }
  if(!counters.length)return
  // A single clock for the row. Never format or replace unchanged digits.
  const clock={progress:0}
  const tween=gsap.to(clock,{paused:true,progress:1,duration:1.35,ease:'sine.inOut',
   onUpdate(){
    for(const c of counters){
     const n=Math.round(clock.progress*c.target)
     if(c.last===n)continue
     c.last=n
     c.text.data=n===c.target?c.value:c.label(n)
    }
   }
  })
  const view=new IntersectionObserver(entries=>{
   if(!entries.some(entry=>entry.isIntersecting))return
   view.disconnect()
   tween.play()
  },{rootMargin:'0px 0px -5% 0px'})
  view.observe(grid)
  return ()=>{
   view.disconnect();tween.kill()
   for(const c of counters){c.node.textContent=c.value;c.node.removeAttribute('aria-label')}
  }
 }

 function spinGlobe(frame){
  const surface=frame.querySelector('g[clip-path]')
  if(!surface||!window.IntersectionObserver)return
  const markers=[...surface.querySelectorAll('circle')]
  const labels=[...surface.querySelectorAll('text')]
  const land=[...surface.querySelectorAll('path')]
  const meridians=[...surface.querySelectorAll('ellipse[cy="120"],line[x1="120"]')]
  // Only pan across the five marked regions. Keep the original SVG outlines intact.
  const centers=[54,116,128,164,182]
  const ordered=[0,2,1,3,4,3,1,2]
  const limit=10
  const bound=gsap.utils.clamp(-limit,limit)
  const events=new AbortController()
  const opts={signal:events.signal}
  const offsets=new Map()
  function add(node,x,depth=1){
   if(!node)return
   offsets.set(node,depth*Math.sqrt(Math.max(.1,1-((x-120)/106)**2)))
  }
  land.forEach(path=>{
   const box=path.getBBox()
   add(path,box.x+box.width/2)
  })
  markers.forEach((point,i)=>{
   add(point,centers[i])
   add(labels[i],centers[i],i===0?.36:1)
  })
  meridians.forEach((node,i)=>add(node,120,[.94,.7,1][i]))
  const state={x:0}
  let lastX=null,drag=null,visible=false,returning=null
  function draw(){
   const x=bound(state.x)
   if(lastX!==null&&Math.abs(lastX-x)<.025)return
   lastX=x
   for(const [part,depth] of offsets)part.setAttribute('transform','translate('+(x*depth).toFixed(2)+' 0)')
  }
  const timeline=gsap.timeline({paused:true,repeat:-1})
  ordered.forEach((index,i)=>{
   const position=i*2.4
   timeline.to(state,{x:bound((120-centers[index])*.16),duration:2.4,ease:'sine.inOut',onUpdate:draw},position)
   timeline.to(markers[index],{attr:{r:6.5},fill:'#c49b13',duration:.65,ease:'sine.inOut',repeat:1,yoyo:true},position+.68)
  })
  const update=()=>timeline.paused(!visible||document.hidden||!!drag||!!returning)
  const observer=new IntersectionObserver(entries=>{
   visible=entries[entries.length-1].isIntersecting
   update()
  })
  observer.observe(frame)
  document.addEventListener('visibilitychange',update,opts)
  frame.addEventListener('pointerdown',e=>{
   if(!e.isPrimary||e.button!==0)return
   const origin=returning?.origin??state.x
   returning?.tween.kill()
   returning=null
   drag={id:e.pointerId,start:e.clientX,x:state.x,origin}
   frame.setPointerCapture(e.pointerId)
   update()
  },opts)
  frame.addEventListener('pointermove',e=>{
   if(e.pointerId!==drag?.id)return
   state.x=bound(drag.x+(e.clientX-drag.start)*.19)
   draw()
  },opts)
  frame.addEventListener('lostpointercapture',e=>{
   if(e.pointerId!==drag?.id)return
   const x=drag.origin
   drag=null
   returning={origin:x,tween:gsap.to(state,{x,duration:.55,ease:'power2.out',onUpdate:draw,onComplete:()=>{returning=null;update()}})}
  },opts)
  return ()=>{
   observer.disconnect();events.abort();timeline.kill();gsap.killTweensOf(state)
   offsets.forEach((_,part)=>part.removeAttribute('transform'))
  }
 }
})()

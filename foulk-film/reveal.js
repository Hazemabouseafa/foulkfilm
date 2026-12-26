(() => {
 const mast=document.querySelector('.ff-mast')
 if(mast){
  let previous=0
  const fadeLogo=()=>{
   const y=Math.max(0,Math.min(scrollY,document.documentElement.scrollHeight-innerHeight))
   if(y>24&&Math.abs(y-previous)<10)return
   mast.classList.toggle('is-faded',y>24&&y>previous)
   previous=y
  }
  fadeLogo()
  window.addEventListener('scroll',fadeLogo,{passive:true})
 }
 const dock=document.getElementById('ffDock')
 if(dock){
  const bar=dock.parentNode,book=document.getElementById('ffBook'),line=document.getElementById('ffProg')
  let pending=false,shown=false
  function update(){
   pending=false
   const range=document.documentElement.scrollHeight-innerHeight
   const pct=range>0?Math.min(1,Math.max(0,scrollY/range)):0
   const visible=book.getBoundingClientRect().bottom<=4
   line.style.transform='scaleX('+pct+')'
   if(shown===visible)return
   shown=visible
   bar.classList.toggle('is-visible',visible)
   dock.toggleAttribute('inert',!visible)
   dock.setAttribute('aria-hidden',String(!visible))
  }
  const refresh=()=>{if(!pending){pending=true;requestAnimationFrame(update)}}
  update()
  for(const type of ['scroll','resize','pageshow','load'])window.addEventListener(type,refresh,{passive:true})
  if(window.ResizeObserver)new ResizeObserver(refresh).observe(document.body)
 }
 if(!window.gsap||!window.ScrollTrigger)return
 gsap.registerPlugin(ScrollTrigger)
 const mm=gsap.matchMedia()
 mm.add('(prefers-reduced-motion: no-preference)',()=>{
  const items=gsap.utils.toArray('#courses > div > .text-center, #courses article, #stats > div > .text-center, #stats > div > .grid > div, #stats > div > div:has(.globe-frame), #testimonials > div > .text-center, #testimonials article, #ff .main > section')
  items.forEach(item=>{
   const rect=item.getBoundingClientRect()
   if(!rect.height||rect.top<innerHeight*.92)return
   const stagger=item.matches('#stats .grid > div')?Array.from(item.parentNode.children).indexOf(item)*.065:0
   gsap.from(item,{y:32,opacity:.12,duration:.7,delay:stagger,ease:'power3.out',clearProps:'opacity,transform',
    scrollTrigger:{trigger:item,start:'top 97%',once:true}})
  })
  const counters=[]
  const digits='٠١٢٣٤٥٦٧٨٩'
  document.querySelectorAll('#stats > div > .grid > div > span:first-child').forEach((node,i)=>{
   const value=node.textContent
   const match=value.match(/[0-9٠-٩]+(?:[,٬][0-9٠-٩]{3})*/)
   if(!match)return
   const target=Number(match[0].replace(/[,٬]/g,'').replace(/[٠-٩]/g,d=>digits.indexOf(d)))
   const fmt=new Intl.NumberFormat(/[٠-٩]/.test(match[0])?'ar-EG':'en-US',{useGrouping:/[,٬]/.test(match[0])})
   const state={count:0}
   node.setAttribute('aria-label',value)
   const render=()=>node.textContent=value.replace(match[0],fmt.format(Math.floor(state.count)))
   render()
   const tween=gsap.to(state,{count:target,duration:1.55,delay:i*.09,ease:'power2.out',
    onUpdate:render,onComplete:()=>{node.textContent=value},
    scrollTrigger:{trigger:node.parentNode,start:'top 91%',once:true}})
   counters.push(()=>{tween.kill();node.textContent=value;node.removeAttribute('aria-label')})
  })
  const frame=document.querySelector('.globe-frame')
  const stop=frame&&spinGlobe(frame)
  return ()=>{counters.forEach(reset=>reset());stop?.()}
 })
 // Recalculate triggers after the webfont settles and after expandable panels change height.
 let timer
 const refresh=()=>{clearTimeout(timer);timer=setTimeout(()=>ScrollTrigger.refresh(),120)}
 document.fonts?.ready.then(refresh)
 document.addEventListener('toggle',refresh,true)
 document.getElementById('waitlistToggle')?.addEventListener('click',refresh)
 document.getElementById('countryToggle')?.addEventListener('click',refresh)

 function spinGlobe(frame){
  const group=frame.querySelector('g[clip-path]')
  if(!group)return
  const original=group.cloneNode(true)
  const radius=106,mid=120,pi=Math.PI
  const sin=Math.sin,cos=Math.cos
  const points=[...group.querySelectorAll('circle')]
  const labels=[...group.querySelectorAll('text')]
  // Rotate the existing SVG on a sphere. Longitude compresses toward each limb.
  const sphere=(x,y)=>{
   const parallel=Math.sqrt(Math.max(0,radius*radius-(y-mid)**2))
   return {lon:Math.asin(Math.max(-1,Math.min(1,(x-mid)/parallel))),y,r:parallel}
  }
  const land=[...group.querySelectorAll('path')].map(path=>{
   const length=path.getTotalLength()
   const vertices=Array.from({length:56},(_,i)=>{
    const {x,y}=path.getPointAtLength(i*length/56)
    return sphere(x,y)
   })
   return {path,vertices}
  })
  const markers=points.map((dot,i)=>{
   const x=+dot.getAttribute('cx'),y=+dot.getAttribute('cy'),label=labels[i]
   return {dot,label,offset:+label.getAttribute('x')-x,...sphere(x,y)}
  })
  const meridians=[...group.querySelectorAll('ellipse[cy="120"],line[x1="120"]')].map((line,i)=>{
   const replacement=document.createElementNS('http://www.w3.org/2000/svg','ellipse')
   for(const [attr,value] of Object.entries({cx:120,cy:120,ry:106,fill:'none',stroke:'#0e4236','stroke-opacity':.18}))replacement.setAttribute(attr,value)
   line.replaceWith(replacement)
   return {line:replacement,lon:i*pi/3}
  })
  const state={turn:0,scroll:0},speed=.145
  let last=0,drag=null,velocity=0
  const events=new AbortController()
  frame.addEventListener('pointerdown',e=>{
   if(!e.isPrimary||e.button!==0)return
   frame.setPointerCapture(e.pointerId)
   velocity=0
   drag={id:e.pointerId,x:e.clientX,t:e.timeStamp}
  },{signal:events.signal})
  frame.addEventListener('pointermove',e=>{
   if(drag?.id!==e.pointerId)return
   const change=(e.clientX-drag.x)*.011
   state.turn+=change
   velocity=gsap.utils.clamp(-4,4,change*1000/Math.max(12,e.timeStamp-drag.t))
   drag.x=e.clientX;drag.t=e.timeStamp
  },{signal:events.signal})
  frame.addEventListener('lostpointercapture',e=>{
   if(e.pointerId!==drag?.id)return
   if(e.timeStamp-drag.t>90)velocity=0
   drag=null
  },{signal:events.signal})
  function draw(time,delta){
   if(time-last<1/32)return
   const dt=Math.min(.05,time-last)
   if(!drag){
    state.turn+=dt*(speed+velocity)
    velocity*=Math.exp(-4*dt)
   }
   last=time
   const angle=state.turn+state.scroll
   meridians.forEach(({line,lon})=>line.setAttribute('rx',Math.abs(radius*sin(lon+angle)).toFixed(2)))
   // The far hemisphere stays faintly visible through the translucent globe.
   for(const {path,vertices} of land){
    let depth=0,d='M'
    for(const p of vertices){
     depth+=cos(p.lon+angle)
     d+=(mid+p.r*sin(p.lon+angle)).toFixed(1)+' '+p.y.toFixed(1)+' '
    }
    path.setAttribute('d',d+'Z')
    path.style.opacity=String(.28+.72*Math.max(0,depth/vertices.length))
   }
   for(const p of markers){
    const lon=p.lon+angle,x=mid+p.r*sin(lon),z=cos(lon)
    p.dot.setAttribute('cx',x.toFixed(2))
    p.dot.style.opacity=String(.2+.8*Math.abs(z))
    p.label.setAttribute('x',(x+p.offset*z).toFixed(2))
    p.label.style.opacity=String(Math.min(1,Math.max(0,(z-.38)*3.6)))
   }
  }
  let active=false
  function play(on){
   if(active===on)return
   active=on
   if(on){last=gsap.ticker.time;gsap.ticker.add(draw)}
   else gsap.ticker.remove(draw)
  }
  gsap.fromTo(state,{scroll:-.65},{scroll:.65,ease:'none',scrollTrigger:{
   trigger:frame,start:'top bottom',end:'bottom top',scrub:.65
  }})
  const visibility=new IntersectionObserver(entries=>play(entries[entries.length-1].isIntersecting))
  visibility.observe(frame)
  return ()=>{events.abort();visibility.disconnect();play(false);group.replaceWith(original)}
 }
})()

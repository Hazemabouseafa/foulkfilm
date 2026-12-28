(()=>{
 const root=document.querySelector('.wrap.ff')
 if(!root)return
 const q=s=>root.querySelector(s),all=s=>[...root.querySelectorAll(s)]
 const menu=q('.ff-menu-toggle')
 menu.onclick=()=>menu.setAttribute('aria-expanded',String(menu.getAttribute('aria-expanded')!=='true'))
 const active=q('.ff-tabs .on')
 if(active)active.parentElement.scrollLeft=active.offsetLeft-active.parentElement.offsetLeft-active.parentElement.clientWidth+active.clientWidth
 if(window.wp?.media)for(const input of all('.ff-palette input[type=url]:not([data-key=fontFile]),input[data-image-url]')){
  const pick=document.createElement('button')
  pick.type='button';pick.className='button';pick.textContent='اختيار صورة'
  const actions=input.parentNode.querySelector('.ff-actions')
  if(input.hasAttribute('data-image-url')&&actions)actions.prepend(pick)
  else input.after(pick)
  pick.onclick=e=>{
   e.preventDefault()
   const media=wp.media({title:'اختيار صورة',library:{type:'image'},multiple:false})
   media.on('select',()=>{
    input.value=media.state().get('selection').first().get('url')
    input.dispatchEvent(new Event('input',{bubbles:true}))
   })
   media.open()
  }
 }
 const shared=q('input[name=share_image]')
 const homeImage=q('input[name="seo[home][image]"]')
 for(const input of all('[data-image-url]')){
  const box=input.closest('.ff-image-setting'),img=box.querySelector('img')
  const clear=box.querySelector('[data-clear-image]'),error=box.querySelector('[role=status]')
  img.onload=()=>{error.hidden=true}
  img.onerror=()=>{error.hidden=false}
  function updateImage(){
   const value=input.value.trim()
   const fallback=box.classList.contains('ff-image-page')?(shared.value.trim()||homeImage?.value.trim()||q('.ff-image-social img').dataset.defaultSrc):img.dataset.defaultSrc
   const src=value||fallback
   clear.disabled=!value
   if(!/^https?:\/\//i.test(src)){error.hidden=false;return}
   if(img.getAttribute('src')!==src)img.src=src
   else if(img.complete)error.hidden=!!img.naturalWidth
  }
  clear.onclick=()=>{input.value='';input.dispatchEvent(new Event('input',{bubbles:true}))}
  input.addEventListener('input',updateImage)
  if(box.classList.contains('ff-image-page')){
   shared.addEventListener('input',updateImage)
   if(input!==homeImage)homeImage?.addEventListener('input',updateImage)
  }
  updateImage()
 }
 for(const slider of all('.ff-review-sizes input[type=range]')){
  const box=slider.parentElement
  slider.addEventListener('input',()=>{
   box.querySelector('output').textContent=slider.value+' بكسل'
   box.querySelector('p').style.fontSize=slider.value+'px'
  })
 }
 let dirty=false
 for(const form of all('form[data-dirty]')){
  for(const type of ['change','input'])form.addEventListener(type,()=>dirty=true)
  form.addEventListener('submit',()=>dirty=false)
 }
 addEventListener('beforeunload',e=>{if(dirty){e.preventDefault();e.returnValue=''}})
 root.addEventListener('click',e=>{
  if(e.target.closest('.ff-add,.ff-remove,.fc-mark,.fc-options button'))dirty=true
  const el=e.target.closest('[data-confirm]')
  if(el&&!confirm(el.dataset.confirm))e.preventDefault()
 })
 const jump=q('[data-jump]')
 if(jump)jump.onchange=()=>location.assign(jump.value)
 const days=q('[name=days]')
 if(days){
  const dates=q('[data-dates]')
  days.onchange=()=>{dates.hidden=days.value!=='custom';for(const field of dates.children)field.required=!dates.hidden}
  days.onchange()
 }
 q('[data-series]')?.addEventListener('change',e=>{
  for(const chart of all('[data-chart]'))chart.hidden=chart.dataset.chart!==e.target.value
 })
 if(typeof Intl.DisplayNames==='function'){
  const names=new Intl.DisplayNames(['ar'],{type:'region'})
  for(const cell of all('[data-location] bdi')){
   cell.textContent=cell.textContent.replace(/^[A-Z]{2}(?= · |$)/,code=>names.of(code)||code)
  }
 }
 for(const bar of all('.bars button')){
  const show=()=>bar.closest('[data-chart]').querySelector('output').textContent=bar.title
  for(const event of ['focus','pointerenter','click'])bar.addEventListener(event,show)
 }
 const find=q('#ff-find'),state=q('#ff-state')
 if(find){
  function filter(){
   let count=0
   for(const item of all('.ff-person')){
    item.hidden=!!((state.value&&state.value!==item.dataset.state)||!item.textContent.toLowerCase().includes(find.value.trim().toLowerCase()))
    if(!item.hidden)count++
   }
   q('#ff-count').textContent=count?'عدد الطلبات · '+count:'لا توجد طلبات مطابقة.'
  }
  find.oninput=state.onchange=filter;filter()
 }
 const panel=q('.ff-preview'),dialog=q('.ff-dialog'),frame=q('iframe'),page=q('[data-page]'),form=q('.ff-palette')
 if(!panel)return
 let width=innerWidth<850?390:1280
 function scale(){
  const host=frame.parentNode
  const factor=Math.min(1,host.clientWidth/width)
  if(!factor)return
  frame.style.width=width+'px';frame.style.height=host.clientHeight/factor+'px'
  frame.style.transform='scale('+factor+')'
  frame.style.left=(host.clientWidth-width*factor)/2+'px'
  for(const btn of all('[data-width]'))btn.setAttribute('aria-pressed',String(+btn.dataset.width===width))
 }
 new ResizeObserver(scale).observe(frame.parentNode)
 for(const btn of all('[data-width]'))btn.onclick=()=>{width=+btn.dataset.width;scale()}
 const inputs=all('[data-key]')
 const orders=all('.ff-order')
 let sampleKey='heroMotion'
 const replay=q('[data-replay]')
 if(replay)replay.onclick=()=>update(sampleKey)
 function update(sample=false){
  if(!form||!frame.contentWindow)return
  const theme={}
  for(const order of orders)theme[order.dataset.order]=[...order.querySelectorAll('input')].map(i=>i.value)
  for(const input of inputs){
   if(input.hasAttribute('data-auto')||input.type==='checkbox'&&!input.checked||!input.value)continue
   theme[input.dataset.key]=input.value
  }
  frame.contentWindow.postMessage({ffPreview:theme,sample},location.origin)
 }
 frame.onload=()=>{scale();update()}
 page.onchange=()=>frame.src=page.value
 q('[data-preview]').onclick=()=>{
  if(dialog){dialog.showModal();if(!frame.src)page.onchange()}
  else panel.scrollIntoView({block:'center'})
  scale()
 }
 if(dialog){q('[data-close]').onclick=()=>dialog.close();return}
 page.onchange()
 function reset(input){
  if(input.type==='checkbox')input.checked=false
  else if(input.dataset.default!==undefined){
   input.value=input.dataset.default;input.setAttribute('data-auto','')
   input.nextElementSibling.textContent='تلقائي'
  }else input.value=''
  dirty=true
 }
 for(const input of inputs){
  input.oninput=()=>{
   input.removeAttribute('data-auto')
   const out=input.parentNode.querySelector('output')
   if(out)out.textContent=input.value
   const key=input.dataset.key
   if(key==='heroMotion'||key==='motion')sampleKey=key
   update(['motion','heroMotion','ease','speed','strength'].includes(key)?sampleKey:false)
  }
  input.parentNode.querySelector('[data-reset]').onclick=()=>{reset(input);update()}
 }
 q('[data-defaults]').onclick=()=>{
  if(!confirm('استعادة التصميم الأصلي في المعاينة؟'))return
  inputs.forEach(reset)
  for(const order of orders){
   const fields=order.dataset.order==='order'?['hero','courses','stats','world','testimonials']:['about','topics','teacher','calendar','faq']
   for(const id of fields)order.append(order.querySelector('input[value="'+id+'"]').parentNode)
  }
  update()
 }
 let dragged
 for(const order of orders)for(const row of order.children){
  row.ondragstart=e=>{dragged=row;e.dataTransfer.setData('text/plain',row.textContent)}
  row.ondragend=()=>dragged=null
  row.ondragover=e=>e.preventDefault()
  row.ondrop=e=>{
   e.preventDefault()
   if(!dragged||row===dragged||dragged.parentElement!==order)return
   if([...order.children].indexOf(dragged)<[...order.children].indexOf(row))row.after(dragged)
   else row.before(dragged)
   dirty=true;update()
  }
  for(const button of row.querySelectorAll('button'))button.onclick=()=>{
   if(button.dataset.move==='1')row.nextElementSibling?.after(row)
   else row.previousElementSibling?.before(row)
   dirty=true;update();button.focus()
  }
 }
 form.onsubmit=()=>{
  for(const field of inputs)if(field.hasAttribute('data-auto'))field.disabled=true
 }
})()

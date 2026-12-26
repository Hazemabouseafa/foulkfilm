(() => {
 const config=window.ffAnalytics
 if(!config)return
 const fresh=()=>Array.from(crypto.getRandomValues(new Uint8Array(16)),n=>n.toString(16).padStart(2,'0')).join('')
 let visitor
 try{
  visitor=localStorage.getItem('ff_visit')
  if(!/^[a-f0-9]{32}$/.test(visitor)){
   visitor=fresh()
   localStorage.setItem('ff_visit',visitor)
  }
 }catch{visitor=fresh()}
 function track(event,target=""){
  const data=new URLSearchParams({visitor,event,target,page:config.page,_wpnonce:config.nonce})
  if(event==='view'&&document.referrer)data.set('ref',new URL(document.referrer).origin)
  if(event==='view')data.set('zone',Intl.DateTimeFormat().resolvedOptions().timeZone||'')
  if(!navigator.sendBeacon?.(config.endpoint,data))fetch(config.endpoint,{method:'POST',body:data,keepalive:true}).catch(()=>{})
 }
 track('view')
 document.addEventListener('click',e=>{
  const link=e.target.closest('a,button')
  if(!link||link.disabled)return
  if(config.page==='home'){
   for(const [id,url] of Object.entries(config.links))if(link.href===url)track('details',id)
   if(link.id==='wlSubmit')track('wait_submit')
   return
  }
  if(config.page==='guide')return
  if(link.id==='ffCohortBtn')track('jump')
  if(link.id==='ffBook'||link.id==='ffDockBook'){
   const source=link.id==='ffBook'?'book':'dock'
   track(config.open?source:'wait_'+source)
  }
  if(link.id==='ffGoForm'){
   const region=document.querySelector('[data-modal-r][aria-checked=true]')?.dataset.modalR
   track(region==='intl'?'form_intl':'form_eg')
  }
 },true)
})()

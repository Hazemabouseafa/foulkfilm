(() => {
 const form=document.querySelector('.ff form.pane')
 if(!form)return
 const field=k=>form.querySelector('#field-'+k)
 const el=(tag,cls='',text='')=>{const v=document.createElement(tag);v.className=cls;v.textContent=text;return v}
 const button=(text,fn,cls='fc-button')=>{const b=el('button',cls,text);b.type='button';b.onclick=fn;return b}
 const notify=input=>input.dispatchEvent(new Event('input',{bubbles:true}))
 const label=input=>input.labels[0]
 const wide=input=>input.parentElement.classList.add('ff-wide')
 function choices(input,options,selected,change){
  const group=el('div','fc-options')
  group.setAttribute('role','group');group.setAttribute('aria-label',label(input).textContent)
  function set(key){
   for(const b of group.children)b.setAttribute('aria-pressed',String(b.dataset.value===key))
   change(key)
  }
  for(const [key,name,icon,help] of options){
   const b=button('',()=>set(key),'fc-choice')
   const glyph=el('span','dashicons dashicons-'+icon);glyph.setAttribute('aria-hidden','true')
   const text=el('span');text.append(el('strong','',name))
   if(help)text.append(el('small','',help))
   b.append(glyph,text);b.dataset.value=key;group.append(b)
  }
  input.before(group);set(selected)
  return group
 }
 for(const [k,options] of Object.entries({
  mode:[['open','مفتوح','unlock','إتاحة الحجز الآن'],['closed','مغلق','lock','إظهار قائمة الانتظار'],['auto','تلقائي','calendar-alt','حسب مواعيد التسجيل']],
  layout:[['A','بطاقة تفصيلية','media-document','النبذة والموعد النهائي'],['B','بطاقة مختصرة','excerpt-view','المعلومات الأساسية']]
 })){
  const input=field(k);if(!input)continue
  wide(input);input.hidden=true
  choices(input,options,input.value,key=>{input.value=key;notify(input)})
 }
 const live=field('live')
 if(live){
  wide(live)
  const presets=['مباشر عبر Zoom','مباشر عبر Google Meet','حضوري']
  let custom=presets.includes(live.value)?'':live.value
  choices(live,[...presets.map((s,i)=>[s,['Zoom','Google Meet','حضوري'][i],i===2?'location':'video-alt2']),['other','أخرى','edit']],presets.includes(live.value)?live.value:'other',key=>{
   if(!presets.includes(live.value))custom=live.value
   live.hidden=key!=='other';live.required=!live.hidden;live.placeholder='اكتب طريقة الحضور'
   live.value=live.hidden?key:custom
  })
 }
 for(const key of ['total','taken','cohort','B35','B37','B39','trainingHours','eg','usd']){
  const input=field(key);if(!input)continue
  const money=['eg','usd'].includes(key),stats=['B35','B37','B39','trainingHours'].includes(key)
  const raw=input.value.trim()
  if(money&&!((key==='eg'?/^[\d,]+(\.\d+)?\s*ج\.م$/:/^\$[\d,]+(\.\d+)?$/).test(raw)))continue
  if(!money&&!/^\+?\d+$/.test(raw))continue
  const wrap=el('div','fc-counter'),title=label(input).textContent
  input.before(wrap)
  const number=stats||money?el('input'):input
  if(number!==input){
   input.type='hidden';number.value=raw.replace('ج.م','').replace(/[^\d.]/g,'');number.setAttribute('aria-label',title)
  }
  number.type='number';number.min=['total','cohort'].includes(key)?1:0
  number.step=money?'0.01':'1';number.required=true;number.dir='ltr'
  const step=key==='eg'?100:key==='usd'?5:1
  const adjust=d=>{
   const n=Number(number.value||0)+step*d
   number.value=String(Math.min(Number(number.max||1e9),Math.max(+number.min,Math.round(n*100)/100)))
   notify(number)
  }
  const minus=button('−',()=>adjust(-1)),plus=button('+',()=>adjust(1))
  minus.setAttribute('aria-label','تقليل '+title);plus.setAttribute('aria-label','زيادة '+title)
  wrap.append(minus,number)
  if(money)wrap.append(el('span','fc-unit',key==='eg'?'ج.م':'USD'))
  wrap.append(plus)
  let prefix=raw.startsWith('+')
  function sync(){
   if(money&&number.value!=='')input.value=(key==='eg'?Number(number.value).toLocaleString('en-US')+' ج.م':'$'+number.value)
   if(stats)input.value=(prefix?'+':'')+number.value
   minus.disabled=+number.value<=+number.min
   plus.disabled=!!number.max&&+number.value>=+number.max
  }
  if(stats){
   const mark=button('عرض علامة +',()=>{prefix=!prefix;mark.setAttribute('aria-pressed',String(prefix));sync()},'fc-mark')
   mark.setAttribute('aria-pressed',String(prefix));wrap.after(mark)
  }
  number.addEventListener('input',sync)
  if(key==='taken')field('total').addEventListener('input',()=>queueMicrotask(sync))
  sync()
 }
 const taken=field('taken')
 if(taken){
  const meter=el('progress','fc-meter')
  meter.setAttribute('aria-label','المقاعد المحجوزة')
  document.getElementById('ff-left').before(meter)
  const refresh=()=>{meter.max=Math.max(1,+field('total').value);meter.value=+taken.value}
  form.addEventListener('input',refresh);refresh()
 }
 for(const k of ['egUrl','intlUrl']){
  const input=field(k);if(!input)continue
  label(input).textContent='طريقة الحجز'
  input.placeholder='https://…';input.setAttribute('aria-label','رابط التسجيل أو الدفع')
  choices(input,[['wa','واتساب','format-chat'],['url','رابط دفع أو تسجيل','admin-links']],input.value?'url':'wa',key=>{
   input.hidden=key==='wa';input.required=!input.hidden;input.disabled=input.hidden
   let empty=document.getElementById(k+'-empty')
   if(!empty){empty=el('input');empty.type='hidden';empty.id=k+'-empty';empty.name=input.name;input.after(empty)}
   empty.disabled=!input.hidden
  })
 }
 form.querySelectorAll('.mediaPick').forEach(pick=>{
  const input=document.getElementById(pick.dataset.target),box=el('div','fc-media')
  const img=el('img'),buttons=el('div'),fallback=el('span','dashicons dashicons-businessperson')
  img.alt=label(input).textContent;input.before(box)
  const reset=button('استعادة الافتراضي',()=>{input.value='';render()},'fc-link')
  const link=button('استخدام رابط صورة',()=>{input.hidden=!input.hidden;if(!input.hidden)input.focus()},'fc-link')
  buttons.append(pick,reset,link);box.append(img,fallback,buttons)
  input.hidden=true
  function render(){
   const url=input.value||pick.dataset.default
   img.hidden=!url;fallback.hidden=!!url;reset.hidden=!input.value
   if(url)img.src=url
   pick.textContent=input.value?'تغيير الصورة':'اختيار صورة'
  }
  input.oninput=render
  pick.onclick=()=>{
   const frame=wp.media({title:'اختيار صورة',library:{type:'image'},multiple:false,button:{text:'استخدام الصورة'}})
   frame.on('select',()=>{input.value=frame.state().get('selection').first().toJSON().url;input.hidden=true;render()})
   frame.open()
  }
  render()
 })
 const countries=field('countries')
 if(countries){
  const items=new Set(countries.value.split('\n').filter(Boolean))
  const box=el('div','fc-countries'),select=el('select'),list=el('div','fc-chips')
  select.setAttribute('aria-label','إضافة دولة')
  const text=el('input');text.placeholder='اسم الدولة';text.hidden=true
  const add=button('إضافة',()=>{if(text.value.trim()){items.add(text.value.trim());text.value='';draw()}})
  add.hidden=true
  const extra=el('div','fc-extra');extra.append(text,add)
  box.append(list,select,extra);countries.before(box);countries.hidden=true
  if(countries.nextElementSibling)countries.nextElementSibling.hidden=true
  const names=new Set([...items,...'مصر|السعودية|الإمارات|العراق|سوريا|الأردن|فلسطين|لبنان|ليبيا|المغرب|الجزائر|تونس|البحرين|الكويت|قطر|عُمان|السودان|اليمن|جيبوتي|جزر القمر|موريتانيا|الصومال|تركيا|ألمانيا|فرنسا|كندا|بريطانيا|الولايات المتحدة'.split('|')])
  function draw(){
   list.replaceChildren();select.replaceChildren(new Option('إضافة دولة…',''))
   for(const name of items){
    names.add(name)
    const chip=button(name+' ×',()=>{items.delete(name);draw()},'fc-chip')
    chip.setAttribute('aria-label','إزالة '+name);list.append(chip)
   }
   for(const name of names)if(!items.has(name))select.add(new Option(name,name))
   select.add(new Option('دولة أخرى','__custom'))
   countries.value=[...items].join('\n');text.hidden=add.hidden=true
  }
  text.onkeydown=e=>{if(e.key==='Enter'){e.preventDefault();add.click()}}
  select.onchange=()=>{if(select.value==='__custom'){text.hidden=add.hidden=false;text.focus()}else if(select.value){items.add(select.value);draw()}}
  draw()
 }
 const reviewPrograms=[...form.querySelectorAll('textarea[name$="[course]"]')]
 const programs=new Set(reviewPrograms.map(t=>t.value).filter(Boolean))
 const programData=document.getElementById('ff-programs')
 if(programData)JSON.parse(programData.textContent).forEach(s=>programs.add(s))
 for(const input of reviewPrograms){
  const select=el('select')
  select.setAttribute('aria-label','البرنامج')
  select.add(new Option('اختر البرنامج',''))
  for(const name of programs)select.add(new Option(name,name))
  select.add(new Option('اسم آخر…','__custom'))
  select.value=input.value
  input.hidden=true;input.before(select)
  select.onchange=()=>{
   input.hidden=select.value!=='__custom'
   input.value=input.hidden?select.value:''
   if(!input.hidden)input.focus()
  }
 }
 form.addEventListener('invalid',e=>{if(e.target.hidden)e.target.hidden=false},true)
})()


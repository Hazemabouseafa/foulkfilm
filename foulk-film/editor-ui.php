<?php defined('ABSPATH')||exit; ?>
<style>
.wrap.ff .pane{padding:clamp(14px,3vw,30px)}
.ff .ff-hint{font:15px/1.8 Tahoma,Arial;color:#27554b;padding:10px 14px;background:#f0f6f2;border-inline-start:3px solid #116c51}
.ff .ff-block{border-top:1px solid #dae3df;padding:18px 0}
.ff .ff-block h3,.ff .pane summary{font:bold 16px/1.65 Tahoma,Arial;color:#0d513f;margin:0}
.ff .pane summary{cursor:pointer}
.ff .ff-fields,.ff .ff-pair{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));column-gap:22px;row-gap:8px}
.ff .ff-wide,.ff .ff-repeater,.ff .ff-pair label:only-child{grid-column:1/-1}
.wrap.ff .pane label{font-size:14px;margin:12px 0 4px;color:#263f38}
.wrap.ff .pane :is(input:not([type=checkbox]),textarea,select){max-width:100%;border-color:#a6b8b1;border-radius:7px;padding:8px 11px;line-height:1.55;min-height:44px;font-size:15px}
.wrap.ff .pane textarea{resize:vertical}
.ff .pane small{color:#506760}
.ff .ff-row{padding:12px 0;border-bottom:1px solid #e4eae6}
.ff .ff-remove{display:block;margin-inline-start:auto;border:none;background:none;color:#a42a23;cursor:pointer;padding:6px}
.ff .ff-row:only-child .ff-remove{display:none}
.ff .pane .button{margin-top:10px}
.wrap.ff .save{background:#fff;border-top:1px solid #d5e0db;padding:10px 0;bottom:0;display:flex;gap:16px;align-items:center}
.wrap.ff .save .button{margin:0;font:bold 15px/42px Tahoma,Arial;border-radius:7px}
.ff .pane .pane{padding:12px 16px}
.ff [role=status]{color:#105844;font-weight:bold}
@media(max-width:700px){.ff .ff-fields,.ff .ff-pair{grid-template-columns:minmax(0,1fr)}.wrap.ff .pane{margin-inline:0}.wrap.ff .save .button{width:100%}}
</style>
<script>
document.addEventListener('DOMContentLoaded',()=>{
 const form=document.querySelector('.ff form.pane')
 if(!form)return
 let id=10000
 form.addEventListener('click',e=>{
  if(e.target.matches('.ff-add')){
   const list=e.target.closest('.ff-repeater'),row=list.querySelector('template').content.cloneNode(true)
   row.querySelectorAll('[name]').forEach(field=>field.name=field.name.replace('INDEX',id))
   id++
   list.querySelector('.ff-rows').append(row)
   list.querySelector('.ff-row:last-child input').focus()
  }
  if(e.target.matches('.ff-remove')){
   const row=e.target.closest('.ff-row')
   if(!row.querySelector('input').value||confirm('إزالة هذا العنصر عند حفظ التغييرات؟'))row.remove()
  }
 })
 form.addEventListener('invalid',e=>{const section=e.target.closest('details');if(section)section.open=true},true)
 const find=k=>document.getElementById('field-'+k)
 const describeDate=field=>{
  if(!field.matches('input[type=date],input[type=datetime-local]'))return
  let desc=field.nextElementSibling
  if(!desc?.classList.contains('ff-friendly')){
   desc=document.createElement('small')
   desc.className='ff-friendly'
   desc.style.display='block'
   field.after(desc)
  }
  const date=new Date(field.value.slice(0,10)+'T12:00:00Z')
  desc.textContent=Number.isNaN(date.getTime())?'':date.toLocaleDateString('ar-EG-u-nu-latn',{dateStyle:'full',timeZone:'Africa/Cairo'})
 }
 form.querySelectorAll('input[type=date],input[type=datetime-local]').forEach(describeDate)
 form.addEventListener('input',e=>describeDate(e.target))
 if(find('mode')){
  const update=()=>{
   const total=+find('total').value,taken=+find('taken').value
   find('taken').max=total
   document.getElementById('ff-left').textContent=taken>total?'الحجوزات تتجاوز إجمالي المقاعد':'المقاعد المتبقية '+(total-taken)
   find('start').parentNode.hidden=find('mode').value!=='auto'
   find('start').required=!find('start').parentNode.hidden
   find('deadline').setCustomValidity(find('mode').value==='auto'&&find('deadline').value<=find('start').value?'اختر موعدًا بعد فتح التسجيل':'')
  }
  form.addEventListener('input',update);update()
 }
})
</script>

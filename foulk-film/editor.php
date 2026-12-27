<?php
defined('ABSPATH')||exit;
function ff_prepare_fields($g,$post){
 $data=$post['v']??[];
 if($g==='enroll'){
  $data['cohort']='الدورة '.trim(preg_replace('/^الدورة\s*/u','',$data['cohort']??''));
  if(!in_array($data['mode']??'', ['auto','closed','open'],true))wp_die('اختر حالة التسجيل.');
 }
 if($g==='listing'&&!trim($data['courseName']??''))wp_die('اكتب اسم البرنامج.');
 if(in_array($g,['faq','dates','topics'],true)){
  $rows=[];
  foreach($post['items']??[] as $row){
   $a=trim($row['a']??'');$b=trim($row['b']??'');
   if($g==='dates'){
    if(!$a||isset($rows[$a]))wp_die('اختَر تاريخًا مختلفًا لكل محاضرة.');
    $title=str_replace('|','،',$b);
    $topics=preg_split('/[\r\n|]+/',trim($row['topics']??''),-1,PREG_SPLIT_NO_EMPTY);
    $rows[$a]=implode(' | ',array_merge([$title?:'محاضرة'],array_map('trim',$topics)));
   }elseif($g==='faq'){
    if(!$a&&!$b)continue;
    if(!$a||!$b)wp_die('اكتب السؤال والإجابة معًا.');
    $rows[]=str_replace('|','،',$a).' | '.preg_replace('/\R/u',' ',$b);
   }elseif($a)$rows[]=$a;
  }
  if(!$rows)wp_die('أضف عنصرًا واحدًا على الأقل.');
  if($g==='dates'){
   ksort($rows);$data['sessions']=implode("\n",array_keys($rows));$data['lessons']=implode("\n",$rows);
  }else $data[$g==='faq'?'faq':'axes']=implode("\n",$rows);
 }
 return $data;
}
function ff_repeat_row($key,$i,$a='',$b='',$topics=''){
 $dates=$key==='sessions';$faq=$key==='faq';
 echo '<div class="ff-row"><div class="ff-pair">';
 $prefix='items['.$i.']';
 echo '<label>'.($dates?'تاريخ المحاضرة':($faq?'السؤال':'المحور')).'<input required type="'.($dates?'date':'text').'" name="'.$prefix.'[a]" value="'.esc_attr($a).'"></label>';
 if($dates)echo '<label>عنوان المحاضرة<input required name="'.$prefix.'[b]" value="'.esc_attr($b).'"></label>';
 echo '</div>';
 if($faq||$dates)echo '<label>'.($faq?'الإجابة':'الموضوعات، كل موضوع في سطر').'<textarea rows="3" '.($faq?'required ':'').'name="'.$prefix.($faq?'[b]':'[topics]').'">'.esc_textarea($faq?$b:$topics).'</textarea></label>';
 echo '<button type="button" class="ff-remove">إزالة</button></div>';
}
function ff_repeat($key,$v){
 $lessons=ff_lines($v['lessons']);$rows=ff_lines($v[$key]);
 echo '<div class="ff-repeater"><div class="ff-rows">';
 foreach($rows as $i=>$line){
  $a=$line;$b=$topics='';
  if($key==='sessions'){
   $parts=array_map('trim',explode('|',$lessons[$i]??''));$b=array_shift($parts)?:'المحاضرة '.($i+1);$topics=implode("\n",$parts);
  }elseif($key==='faq')[$a,$b]=array_map('trim',array_pad(explode('|',$line,2),2,''));
  ff_repeat_row($key,$i,$a,$b,$topics);
 }
 echo '</div><template>';ff_repeat_row($key,'INDEX');echo '</template><button class="button ff-add" type="button">إضافة '.(['sessions'=>'محاضرة','faq'=>'سؤال','axes'=>'محور'][$key]).'</button></div>';
}
function ff_editor($g,$v){
 $notes=['listing'=>'يظهر الاسم في البطاقة وصفحة البرنامج ودليل المشاركين. تُحسب المدة والتواريخ من جدول الدورة.',
 'dates'=>'يُحدَّث التقويم والبطاقة ودليل المشاركين معًا. تُرتَّب المحاضرات حسب التاريخ تلقائيًا.',
 'price'=>'العملة تُضاف تلقائيًا. اختر واتساب أو أدخل رابط الحجز لكل منطقة.',
 'enroll'=>'عند اكتمال المقاعد يُغلق التسجيل تلقائيًا. في الوضع اليدوي يغيّر المدير الحالة بنفسه.',
 'guide'=>'يأتي الجدول وموضوعات المحاضرات من تبويب المحاضرات.',
 'figures'=>'استخدم علامة + لعرض العدد كحد أدنى، مثل ‎+100.'];
 if(isset($notes[$g]))echo '<p class="ff-hint">'.esc_html($notes[$g]).'</p>';
 foreach(ff_schema()['sections'][$g]??[] as $heading=>$keys){
  $advanced=str_starts_with($heading,'+');
  echo $advanced?'<details class="ff-block"><summary>'.esc_html(substr($heading,1)).'</summary>':'<section class="ff-block"><h3>'.esc_html($heading).'</h3>';
  echo '<div class="ff-fields">';
  foreach($keys as $k){
   [$label,$type]=ff_schema()['fields'][$g][$k];$val=$v[$k];
   if(in_array($k,['axes','sessions','faq'],true)){ff_repeat($k,$v);continue;}
   if($k==='cohort'&&!current_user_can('manage_options'))continue;
   if($k==='cohort')$val=preg_replace('/^الدورة\s*/u','',$val);
   $att=' id="field-'.$k.'" name="v['.$k.']" ';
   if(in_array($type,['url','image','time','date','datetime-local','email','number'],true)||in_array($k,['B35','B37','B39','trainingHours','tax','usd'],true))$att.=' dir="ltr"';
   if($type==='number')$att.=' min="'.($k==='total'?1:0).'" max="5000"';
   if(in_array($type,['number','time','date','datetime-local'],true)||in_array($k,['cohort','courseName','wa','email'],true))$att.=' required';
   echo '<div class="'.(in_array($type,['area','image'],true)||in_array($k,['courseName','htitle','A2','website'],true)?'ff-wide':'').'"><label for="field-'.$k.'">'.esc_html($label).'</label>';
   if($type==='area')echo '<textarea rows="'.($k==='countries'?7:3).'" '.$att.'>'.esc_textarea($val).'</textarea>';
   elseif(in_array($type,['mode','layout'])){
    $choices=$type==='mode'?['closed'=>'مغلق، إظهار نموذج الانتظار','open'=>'مفتوح يدويًا','auto'=>'تلقائي حسب المواعيد']:['A'=>'بطاقة تفصيلية','B'=>'بطاقة مختصرة'];
    echo '<select '.$att.'>';foreach($choices as $id=>$text)echo '<option value="'.$id.'" '.selected($val,$id,false).'>'.$text.'</option>';echo '</select>';
   }else{
    echo '<input type="'.($type==='image'?'url':esc_attr($type)).'" '.$att.' value="'.esc_attr($val).'" '.(in_array($type,['image','url'])?'placeholder="https://…"':'').'>';
    if($type==='image')echo '<button type="button" class="button mediaPick" data-default="'.esc_url($k==='logo'?get_theme_file_uri('foulk-logo.png'):'').'" data-target="field-'.$k.'">اختيار صورة من المكتبة</button>';
   }
   if($k==='projectLabel')echo '<small>يُضاف اليوم والتاريخ تلقائيًا بعد الجملة.</small>';
   if($k==='worldCountries')echo '<small>إضافة دولة أو حذفها يحدّث عدّاد الدول تلقائيًا. قائمة نموذج الانتظار مستقلة.</small>';
   if($k==='countries')echo '<small>اكتب اسم كل دولة في سطر منفصل.</small>';
   if($k==='trainingHours'&&!isset($v['hoursUnified'])&&$v['trainingHours']!==$v['B41'])echo '<small>تعرض نسخة الانتظار حاليًا '.esc_html($v['B41']).'. حفظ الإحصائيات يوحّد الرقم في النسختين.</small>';
   if($k==='taken')echo '<small id="ff-left" aria-live="polite"></small>';
   if($k==='deadline')echo '<small>يظهر على البطاقة وفي العد التنازلي. الإغلاق في هذا الموعد يتطلب الوضع التلقائي.</small>';
   echo '</div>';
  }
  echo $advanced?'</div></details>':'</div></section>';
 }
}


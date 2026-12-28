<?php
defined('ABSPATH')||exit;
function ff_prepare_fields($g,$post,$current){
 $data=$post['v']??[];
 if(in_array($g,['dates','guide'],true)){
  $dates=ff_lines($current['sessions']);$lessons=ff_lines($current['lessons']);$existing=[];
  foreach($dates as $i=>$date)$existing[$date]=$lessons[$i]??'';
  if(($post['scheduleVersion']??'')!==ff_schedule_version($current))wp_die('تغيّر الجدول منذ فتح الصفحة. أعد تحميله قبل الحفظ.');
  if($g==='guide'){
   $content=[];
   foreach($dates as $i=>$date){
    $item=$post['lesson'][$date]??null;
    if(!$item||!trim($item['title']??''))wp_die('أدخل عنوانًا لكل محاضرة.');
    $title=str_replace('|','،',sanitize_text_field($item['title']));
    $topics=preg_split('/[\r\n|]+/',trim($item['topics']??''),-1,PREG_SPLIT_NO_EMPTY);
    $content[]=implode(' | ',array_merge([$title],array_map('trim',$topics)));
   }
   $data['lessons']=implode("\n",$content);
  }
 }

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
    $original=$row['original']??'';
    $rows[$a]=$existing[$original]??'';
   }elseif($g==='faq'){
    if(!$a&&!$b)continue;
    if(!$a||!$b)wp_die('اكتب السؤال والإجابة معًا.');
    $rows[]=str_replace('|','،',$a).' | '.preg_replace('/\R/u',' ',$b);
   }elseif($a)$rows[]=$a;
  }
  if(!$rows)wp_die('أضف عنصرًا واحدًا على الأقل.');
  if($g==='dates'){
   ksort($rows);$i=0;foreach($rows as $date=>$lesson){$i++;if($lesson==='')$rows[$date]='المحاضرة '.$i;}
   $data['sessions']=implode("\n",array_keys($rows));$data['lessons']=implode("\n",$rows);
  }else $data[$g==='faq'?'faq':'axes']=implode("\n",$rows);
 }
 return $data;
}
function ff_repeat_row($key,$i,$a='',$b=''){
 $dates=$key==='sessions';$faq=$key==='faq';
 echo '<div class="ff-row"><div class="ff-pair">';
 $prefix='items['.$i.']';
 echo '<label>'.($dates?'تاريخ المحاضرة':($faq?'السؤال':'المحور')).'<input required type="'.($dates?'date':'text').'" name="'.$prefix.'[a]" value="'.esc_attr($a).'"></label>';
 if($dates)echo '<input type="hidden" name="'.$prefix.'[original]" value="'.esc_attr($a).'"><small>'.esc_html($a?$b:'محاضرة جديدة').'</small>';
 echo '</div>';
 if($faq)echo '<label>الإجابة<textarea required rows="3" name="'.$prefix.'[b]">'.esc_textarea($b).'</textarea></label>';
 echo '<button type="button" class="ff-remove">إزالة</button></div>';
}
function ff_repeat($key,$v){
 $lessons=ff_lines($v['lessons']);$rows=ff_lines($v[$key]);
 echo '<div class="ff-repeater"><div class="ff-rows">';
 foreach($rows as $i=>$line){
  $a=$line;$b='';
  if($key==='sessions'){
   $b=trim(explode('|',$lessons[$i]??'')[0])?:'المحاضرة '.($i+1);
  }elseif($key==='faq')[$a,$b]=array_map('trim',array_pad(explode('|',$line,2),2,''));
  ff_repeat_row($key,$i,$a,$b);
 }
 echo '</div><template>';ff_repeat_row($key,'INDEX');echo '</template><button class="button ff-add" type="button">إضافة '.(['sessions'=>'محاضرة','faq'=>'سؤال','axes'=>'محور'][$key]).'</button></div>';
}
function ff_schedule_version($v){return md5($v['sessions']."\n".$v['lessons']);}
function ff_guide_lessons($v){
 $lessons=ff_lines($v['lessons']);
 echo '<div class="ff-wide ff-lessons">';
 foreach(ff_lines($v['sessions']) as $i=>$date){
  $parts=array_map('trim',explode('|',$lessons[$i]??''));
  $title=array_shift($parts)?:'المحاضرة '.($i+1);
  $prefix='lesson['.esc_attr($date).']';
  echo '<details><summary>'.esc_html($title).' · <bdi>'.esc_html($date).'</bdi></summary>';
  echo '<label>عنوان المحاضرة<input required name="'.$prefix.'[title]" value="'.esc_attr($title).'"></label>';
  echo '<label>الموضوعات، كل موضوع في سطر<textarea rows="3" name="'.$prefix.'[topics]">'.esc_textarea(implode("\n",$parts)).'</textarea></label></details>';
 }
 echo '</div>';
}

function ff_editor($g,$v){
 if(in_array($g,['dates','guide'],true)){
  echo '<input type="hidden" name="scheduleVersion" value="'.esc_attr(ff_schedule_version($v)).'">';
 }
 $notes=['listing'=>'يظهر الاسم في البطاقة وصفحة البرنامج ودليل المشاركين. تُحسب المدة والتواريخ من جدول الدورة.',
 'dates'=>'مواعيد المحاضرات مشتركة. موعد عرض المشاريع هنا يخص الماستر كلاس وبطاقة البرنامج فقط.',
 'price'=>'العملة تُضاف تلقائيًا. اختر واتساب أو أدخل رابط الحجز لكل منطقة.',
 'enroll'=>'افتح التسجيل أو أغلقه يدويًا، أو اختر «تلقائي» لتحديد مواعيد الفتح والإغلاق بتوقيت مصر.',
 'guide'=>'موعد عرض المشاريع ونصوصه هنا تخص دليل المشاركين فقط. مواعيد المحاضرات العادية مشتركة مع الماستر كلاس. لتغيير التواريخ أو إضافة محاضرة افتح مواعيد المحاضرات.',
 'figures'=>'استخدم علامة + لعرض العدد كحد أدنى، مثل ‎+100.'];
 if(isset($notes[$g]))echo '<p class="ff-hint">'.esc_html($notes[$g]).'</p>';
 foreach(ff_schema()['sections'][$g]??[] as $heading=>$keys){
  $advanced=str_starts_with($heading,'+');
  echo $advanced?'<details class="ff-block"><summary>'.esc_html(substr($heading,1)).'</summary>':'<section class="ff-block"><h3>'.esc_html($heading).'</h3>';
  echo '<div class="ff-fields">';
  foreach($keys as $k){
   [$label,$type]=ff_schema()['fields'][$g][$k];$val=$v[$k];
   if($k==='lessons'){ff_guide_lessons($v);continue;}
   if(in_array($k,['axes','sessions','faq'],true)){ff_repeat($k,$v);continue;}
   if($k==='cohort'&&!current_user_can('manage_options'))continue;
   if($k==='cohort')$val=preg_replace('/^الدورة\s*/u','',$val);
   $att=' id="field-'.$k.'" name="v['.$k.']" ';
   if(in_array($type,['url','image','time','date','datetime-local','email','number'],true)||in_array($k,['B35','B37','B39','trainingHours','tax','usd'],true))$att.=' dir="ltr"';
   if($k==='guideExtraLabel')$att.=' placeholder="'.esc_attr($v['extraTitle']).'"';
   if($k==='ph69')$att.=' dir="auto"';
   if($k==='scheduleHeading')$att.=' placeholder="'.esc_attr(ff_display(array_replace($v,['scheduleHeading'=>'']))['Gnew25']).'"';
   if($type==='number')$att.=' min="0" max="5000"';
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
   if($k==='emailHelp')echo '<small>اتركه فارغًا لإخفاء الإرشادات. ستظل رسائل الخطأ تظهر عند الحاجة.</small>';
   if($k==='ph69')echo '<small>يظهر قبل الكتابة ويختفي بمجرد إدخال البريد. اتركه فارغًا لإخفائه.</small>';
   if($k==='scheduleHeading')echo '<small>اتركه فارغًا لتحديث عدد المحاضرات تلقائيًا، أو اكتب عنوانًا ثابتًا من اختيارك.</small>';
   if($k==='classLocalTime')echo '<small>اكتب اسمًا قصيرًا للقائمة على الموبايل. اتركه فارغًا لاستعادة «توقيتك».</small>';
   if($k==='guideExtraLabel')echo '<small>مثال «يوم إضافي لعرض المشاريع يوم الخميس ٤ فبراير». لن يُضاف أي تاريخ تلقائيًا. لو تركته فارغًا، يظهر عنوان الجلسة فقط. موعد التقويم يتحدد من تاريخ العرض وتوقيته في هذا القسم.</small>';
   if($k==='projectLabel')echo '<small>تظهر الجملة كما تكتبها. لو حابب تعرض اليوم والتاريخ، اكتبهم هنا. تاريخ التقويم مستقل عن النص.</small>';
   if($k==='worldCountries')echo '<small>إضافة دولة أو حذفها يحدّث عدّاد الدول تلقائيًا. قائمة نموذج الانتظار مستقلة.</small>';
   if($k==='countries')echo '<small>اكتب اسم كل دولة في سطر منفصل.</small>';
   if($k==='trainingHours'&&!isset($v['hoursUnified'])&&$v['trainingHours']!==$v['B41'])echo '<small>تعرض نسخة الانتظار حاليًا '.esc_html($v['B41']).'. حفظ الإحصائيات يوحّد الرقم في النسختين.</small>';
   if($k==='deadline')echo '<small>يظهر على البطاقة وفي العد التنازلي. الإغلاق في هذا الموعد يتطلب الوضع التلقائي.</small>';
   echo '</div>';
  }
  echo $advanced?'</div></details>':'</div></section>';
 }
}


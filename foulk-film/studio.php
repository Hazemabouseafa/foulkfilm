<?php
defined('ABSPATH')||exit;
function ff_blocks(){return ['hero'=>'المقدمة','courses'=>'البرامج','stats'=>'رحلتنا بالأرقام','world'=>'الكرة الأرضية','testimonials'=>'التقييمات','about'=>'عن البرنامج','topics'=>'المحاور','teacher'=>'المحاضر','calendar'=>'المحاضرات','faq'=>'الأسئلة الشائعة','footer'=>'الفوتر'];}
function ff_review_sizes(){
 return ['mReview'=>['الموبايل',12,26,16],'dReview'=>['الكمبيوتر',12,32,20]];
}
function ff_review_controls($sample){
 $theme=get_option('ff_design',[]);
 echo '<section class="ff-review-sizes"><h3>حجم خط التقييمات</h3><div class="ff-fields">';
 foreach(ff_review_sizes() as $key=>[$device,$min,$max,$default]){
  $size=(int)($theme[$key]??$default);
  echo '<div><label for="size-'.$key.'">'.$device.' <output for="size-'.$key.'">'.$size.' بكسل</output></label>';
  echo '<input type="range" dir="ltr" id="size-'.$key.'" name="reviewSize['.$key.']" min="'.$min.'" max="'.$max.'" value="'.$size.'">';
  echo '<p dir="auto" style="font-size:'.$size.'px">'.esc_html($sample).'</p></div>';
 }
 echo '</div></section>';
}
function ff_save_review_sizes($values){
 if(!ff_access('design')||!is_array($values))return;
 $theme=get_option('ff_design',[]);
 $draft=get_user_meta(get_current_user_id(),'_ff_design_draft',true);
 foreach(ff_review_sizes() as $key=>[$device,$min,$max,$default]){
  if(!isset($values[$key])||!is_numeric($values[$key]))continue;
  $size=max($min,min($max,(int)$values[$key]));
  $old=$theme[$key]??$default;
  if($size===$old)continue;
  $theme[$key]=$size;
  if(is_array($draft)&&($draft[$key]??$default)==$old)$draft[$key]=$size;
 }
 update_option('ff_design',$theme);
 if(is_array($draft))update_user_meta(get_current_user_id(),'_ff_design_draft',$draft);
}
function ff_design_fields(){
 $effects=['fade'=>'تلاشي','rise'=>'من أسفل','down'=>'من أعلى','right'=>'من اليمين','left'=>'من اليسار','zoom'=>'اقتراب','out'=>'ابتعاد','wipe'=>'كشف من اليمين'];
 $fields=[
 'الخطوط'=>[
 'font'=>['خط الموقع',['plex'=>'IBM Plex Sans Arabic','system'=>'خط الجهاز','tahoma'=>'Tahoma','arial'=>'Arial','custom'=>'خط مخصص']],
 'fontFile'=>['ملف الخط المخصص WOFF2','url'],
 'weight'=>['وزن النص',['400'=>'عادي','500'=>'متوسط','600'=>'نصف عريض','700'=>'عريض']],
 'leading'=>['ارتفاع السطر',1,2.5,1.7,.05],'tracking'=>['تباعد الحروف',0,3,0,.1]],
 'الألوان والخلفية'=>['primary'=>['اللون الأساسي','#116c51'],'second'=>['اللون الثانوي','#ebc646'],'text'=>['النصوص','#111111'],'links'=>['الروابط','#116c51'],'base'=>['لون الخلفية','#fafaf8'],'gradient'=>['نهاية التدرج','#ffffff'],'image'=>['رابط صورة الخلفية','url'],'grain'=>['قوة الملمس ٪',0,50,4]],
 'الشعار'=>['lightLogo'=>['رابط الشعار للخلفية الفاتحة','url'],'darkLogo'=>['رابط الشعار للخلفية الداكنة','url'],'place'=>['المحاذاة',['flex-start'=>'يمين','center'=>'وسط','flex-end'=>'يسار']]],
 'الأزرار والبطاقات'=>['button'=>['خلفية الزر','#116c51'],'btnText'=>['نص الزر','#ffffff'],'hover'=>['عند مرور المؤشر','#103e31'],'btnRadius'=>['استدارة الزر',0,60,32],'btnBorder'=>['لون حدود الزر','#116c51'],'surface'=>['خلفية البطاقة','#ffffff'],'radius'=>['استدارة البطاقات',0,50,16],'stroke'=>['لون الحدود','#111111'],'shadow'=>['حجم الظل',0,18,6]],
 'الحركة'=>[
  'motion'=>['حركة الأقسام',$effects+['still'=>'بدون حركة للأقسام','off'=>'إيقاف كل الحركات']],
  'heroMotion'=>['مقدمة الرئيسية',$effects+['still'=>'بدون حركة']],
  'ease'=>['إيقاع الحركة',['soft'=>'بداية سريعة ونهاية هادئة','smooth'=>'بداية ونهاية هادئة','linear'=>'سرعة ثابتة','spring'=>'ارتداد خفيف']],
  'speed'=>['المدة بالمللي ثانية',100,1200,420,10],'strength'=>['قوة الحركة',0,50,12]],
 'الفوتر'=>['footText'=>['النص','#ffffff'],'icons'=>['لون الأيقونات','#ffffff'],'iconSize'=>['حجم الأيقونات',14,32,20],'footLogo'=>['حجم الشعار',26,112,54],'footOrder'=>['ترتيب العناصر',['reverse'=>'التواصل أولًا','social'=>'الأيقونات أولًا','brand'=>'الشعار أولًا']]]
 ];
 foreach(['d'=>'الكمبيوتر','m'=>'الموبايل'] as $p=>$device)$fields['مقاسات '.$device]=[
 $p.'Body'=>['النص',12,26,16],$p.'Review'=>array_replace(ff_review_sizes()[$p.'Review'],[0=>'حجم خط التقييمات (بكسل)']),$p.'Head'=>['عناوين الأقسام',16,56,26],$p.'Hero'=>['عنوان المقدمة',26,124,$p==='m'?54:102],$p.'Logo'=>['حجم الشعار',24,76,40],$p.'Button'=>['ارتفاع الزر',40,80,48],$p.'Space'=>['مسافة الأقسام',0,150,68],$p.'Card'=>['مساحة البطاقة الداخلية',8,60,24]];
 foreach(ff_blocks() as $id=>$label){
  $fields['الأقسام']['hide_'.$id]=['إخفاء '.$label,'check'];
  $fields['الأقسام']['bg_'.$id]=['خلفية '.$label,$id==='footer'?'#000000':'#ffffff'];
  $fields['الأقسام']['pad_'.$id]=['المسافة الرأسية',0,160,48];
 }
 return $fields;
}
function ff_order($list,$name='order'){
 $keys=$name==='order'?['hero','courses','stats','world','testimonials']:['about','topics','teacher','calendar','faq'];
 return array_values(array_unique(array_merge(array_intersect((array)$list,$keys),$keys)));
}
function ff_design_clean($post){
 $d=[];
 foreach(ff_design_fields() as $items)foreach($items as $key=>$field){
  $x=$post['style'][$key]??null;if(!is_string($x)||$x==='')continue;
  $type=$field[1];
  if(is_array($type)){if(isset($type[$x]))$d[$key]=$x;}
  elseif($type==='check')$d[$key]='1';
  elseif($type==='url')$d[$key]=ff_url_value($x);
  elseif(is_string($type)){$color=sanitize_hex_color($x);if($color)$d[$key]=$color;}
  else $d[$key]=min($field[2],max($type,(float)$x));
 }
 foreach(['order','programOrder'] as $name){
  $order=ff_order($post[$name]??[],$name);
  if($order!==ff_order([],$name))$d[$name]=$order;
 }
 return $d;
}
function ff_preview($c){
 echo '<div class="ff-preview"><div class="ff-filter"><select data-page aria-label="الصفحة">';
 foreach([home_url('/')=>'الرئيسية',ff_program_url($c)=>'البرنامج',ff_program_url($c,true)=>'الدليل'] as $url=>$label)echo '<option value="'.esc_url(add_query_arg('ff_preview','1',$url)).'" '.selected(($_GET['section']??'')==='guide'&&$url===ff_program_url($c,true),true,false).'>'.$label.'</option>';
 echo '</select><button type="button" data-width="390" aria-label="معاينة الموبايل">'.ff_icon('smartphone').'</button><button type="button" data-width="1280" aria-label="معاينة الكمبيوتر">'.ff_icon('desktop').'</button></div><div class="ff-canvas"><iframe title="معاينة مباشرة" sandbox="allow-scripts allow-same-origin"></iframe></div></div>';
}
function ff_studio($c){
 $draft=get_user_meta(get_current_user_id(),'_ff_design_draft',true);
 $d=is_array($draft)?$draft:get_option('ff_design',[]);
 echo '<div class="ff-studio">';ff_form('design',$c,'pane ff-palette');
 echo '<p>'.(is_array($draft)?'تعديل مسودتك الخاصة':'التصميم المنشور').' · التعديلات تظهر في المعاينة فقط حتى النشر.</p>';
 foreach(ff_design_fields() as $label=>$items){
  echo '<details><summary>'.$label.'</summary>';
  if($label==='الأقسام'){
   foreach(['order'=>'الرئيسية','programOrder'=>'صفحة البرنامج'] as $key=>$title){
    echo '<p>ترتيب '.$title.' بالسحب أو الأسهم</p><div class="ff-order" data-order="'.$key.'">';
    foreach(ff_order($d[$key]??[],$key) as $k)echo '<div draggable="true">'.ff_icon('menu').ff_blocks()[$k].'<input type="hidden" name="'.$key.'[]" value="'.$k.'"><button type="button" data-move="-1" aria-label="لأعلى">↑</button><button type="button" data-move="1" aria-label="لأسفل">↓</button></div>';
    echo '</div>';
   }
  }
  foreach($items as $k=>$field){
   [$name,$type]=$field;$val=$d[$k]??'';$att=' name="style['.$k.']" data-key="'.$k.'" aria-label="'.$name.'" ';
   if(str_starts_with($k,'hide_'))echo '<details><summary>'.ff_blocks()[substr($k,5)].'</summary>';
   echo '<div class="ff-tool"><span>'.$name.'</span>';
   if(is_array($type)){
    echo '<select '.$att.'><option value="">تلقائي</option>';
    foreach($type as $value=>$caption)echo '<option value="'.$value.'" '.selected($value,$val,false).'>'.$caption.'</option>';
    echo '</select>';
   }elseif($type==='url')echo '<input type="url" dir="ltr" placeholder="https://" '.$att.' value="'.esc_attr($val).'">';
   elseif($type==='check')echo '<input type="checkbox" '.$att.' value="1" '.checked($val,'1',false).'>';
   else{
    $default=$field[3]??$type;
    echo '<input type="'.(is_string($type)?'color':'range').'" '.$att.' data-default="'.$default.'" '.($val===''?'data-auto':'').' value="'.esc_attr($val===''?$default:$val).'" '.(is_string($type)?'':'min="'.$type.'" max="'.$field[2].'" step="'.($field[4]??1).'"').'><output>'.esc_html($val===''?'تلقائي':$val).'</output>';
   }
   echo '<button type="button" data-reset title="استعادة الافتراضي" aria-label="استعادة '.$name.'">'.ff_icon('undo').'</button></div>';
   if(str_starts_with($k,'pad_'))echo '</details>';
  }
  if($label==='الحركة')echo '<p>تلقائي يستخدم الصعود الخفيف. المدة والقوة والإيقاع تنطبق على المقدمة والأقسام.</p><button type="button" class="button" data-replay>إعادة معاينة الحركة</button>';
  echo '</details>';
 }
 echo '<button type="button" class="button" data-defaults>استعادة التصميم الأصلي</button><div class="save"><button class="button" name="draft">حفظ مسودة</button> <button class="button button-primary" name="publish" data-confirm="نشر هذا التصميم على الموقع؟">نشر التصميم</button></div></form>';ff_preview($c);echo '</div>';
}

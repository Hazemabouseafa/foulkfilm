<?php
defined('ABSPATH')||exit;
require_once __DIR__.'/waitlist.php';
require_once __DIR__.'/editor.php';
function ff_sections(){
 return [
 ['محتوى البرنامج','البطاقة، المحاور، المحاضر والأسئلة','M3 4h18v16H3z M3 9h18M8 4v5m8-5v5M10 12l4 2.5-4 2.5z',
 ['listing'=>'بيانات البرنامج','topics'=>'المحاور','teacher'=>'المحاضر','faq'=>'الأسئلة']],
 ['التسجيل والدفع','المواعيد والأسعار وخطوات الحجز','M2 5h20v14H2zM2 10h20M6 15h4',
 ['enroll'=>'التسجيل والجدولة','price'=>'الأسعار والدفع','modal'=>'نافذة التسجيل']],
 ['جدول الدورة','المحاضرات ودليل المشاركين','M4 5h16v16H4zM8 3v4m8-4v4M4 10h16M8 14h2m4 0h2m-8 3h2',
 ['dates'=>'مواعيد المحاضرات','guide'=>'دليل المشاركين']],
 ['الصفحة الرئيسية','الشعار، العناوين والإحصائيات','M2 11L12 3l10 8M5 9v12h5v-7h4v7h5V9',
 ['hero'=>'الشعار والمقدمة','headline'=>'قسم الدورات','figures'=>'الإحصائيات','world'=>'الدول','links'=>'روابط التواصل']],
 ['التقييمات','آراء المشاركين وعنوان القسم','M4 4h16v13H9l-5 4zM8 9h8m-8 4h5',
 ['reviews'=>'آراء المشاركين','opinions'=>'عنوان القسم']],
 ['نموذج الانتظار','حقول النموذج ورسائل التأكيد','M7 5H4v16h16V5h-3M8 3h8v4H8zM8 12h8m-8 4h5',
 ['widget'=>'تعديل النموذج','people'=>'طلبات الانتظار']]
 ];
}
function ff_groups(){
 $all=[];foreach(ff_sections() as $section)$all+=$section[3];return $all;
}
require_once __DIR__.'/console.php';
function ff_per($g){return in_array($g,['guide','modal','listing','details','enroll','price','dates','about','topics','teacher','faq'],true);}
function ff_link($g='',$c='masterclass'){return add_query_arg(['page'=>'foulk','section'=>$g,'course'=>$c],admin_url('admin.php'));}
function ff_course_key(){ $c=sanitize_key($_GET['course']??'');return isset(ff_courses()[$c])?$c:'masterclass';}
function ff_list(){return get_posts(['post_type'=>'ff_interest','post_status'=>'private','numberposts'=>-1]);}
add_action('admin_menu',function(){
 if(!ff_access(''))return;
 add_menu_page('Foulk Film','فُلك فيلم','read','foulk','ff_admin','dashicons-video-alt2',3);
 add_submenu_page('foulk','لوحة التحكم','لوحة التحكم','read','foulk','ff_admin');
});
add_action('wp_dashboard_setup',function(){if(current_user_can('manage_options'))wp_add_dashboard_widget('ff_overview','فُلك فيلم · لوحة التحكم',function(){echo '<p dir="rtl"><a class="button button-primary" href="'.esc_url(ff_link()).'">لوحة فُلك فيلم</a></p>';ff_registration_panel('masterclass',array_replace(ff_site(),ff_courses()['masterclass']));});});
add_action('admin_enqueue_scripts',function(){
 if(($_GET['page']??'')!=='foulk')return;
 wp_enqueue_style('ff-plex',get_theme_file_uri('fonts/plex.css'),[],'1.15.0');
 wp_add_inline_style('ff-plex',".wrap.ff,.wrap.ff *:not(.dashicons),#wpbody .wrap.ff .pane :is(input,textarea,button,select){font-family:'IBM Plex Sans Arabic',sans-serif!important}");
 wp_enqueue_style('ff-console',get_theme_file_uri('console.css'),['ff-plex'],'2.7.1');
 $media=in_array($_GET['section']??'',['hero','teacher','design','settings'],true)&&current_user_can('upload_files');
 if($media)wp_enqueue_media();
 wp_enqueue_script('ff-console',get_theme_file_uri('console.js'),$media?['media-editor']:[],'2.5.5',true);
 if(!isset(ff_groups()[sanitize_key($_GET['section']??'')]))return;
 wp_enqueue_script('ff-controls',get_theme_file_uri('controls.js'),[],'2.7.0',true);
 wp_enqueue_style('ff-controls',get_theme_file_uri('controls.css'),[],'2.7.0');
});
add_action('admin_init',function(){
 if(($_GET['page']??'')!=='foulk')return;
 $g=sanitize_key($_GET['section']??'');$c=ff_course_key();$cs=ff_courses();
 if(!ff_access($g))wp_die('غير مصرح','',['response'=>403]);
 if($g==='report')ff_report_download($c);
 if($g==='excel')ff_export_excel();
 if($g==='export'){
 check_admin_referer('ff_csv');nocache_headers();header('Content-Type: text/csv; charset=utf-8');header('Content-Disposition: attachment; filename=foulk-waitlist.csv');
 $fp=fopen('php://output','w');fwrite($fp,"\xEF\xBB\xBF");
 foreach(ff_export_rows() as $row)fputcsv($fp,array_map(fn($x)=>preg_match('/^[=+@\-\s]/u',$x)?"'".$x:$x,$row),',','"','');exit;
 }
 if(!isset($_POST['ff_save']))return;
 if(isset($_GET['course'])&&!isset($cs[$_GET['course']]))wp_die('لم يعد البرنامج متاحًا.');
 check_admin_referer('ff_'.$g.'_'.$c);$post=wp_unslash($_POST);
 ff_track_changes($g,$c);
 if(ff_extra_save($g,$c,$post,$cs)){
  wp_safe_redirect(ff_link($g,$c).'&saved=1');exit;
 }
 if($g==='switch'){
 $mode=$post['mode']??'';
 if(!isset($cs[$_GET['course']??''])||!in_array($mode,['open','closed'],true))wp_die('راجع البرنامج وحالة التسجيل.');
 $cs[$c]['mode']=$mode;update_option('foulk_courses',$cs);$g='';
 }elseif($g==='new'){
 $name=sanitize_text_field($post['name']??'');if(!$name)wp_die('اسم البرنامج مطلوب');
 $c='c'.bin2hex(random_bytes(5));$cs[$c]=['mode'=>'closed','courseName'=>$name,'mtitle'=>$name,'M2'=>$name,'M3'=>'','M4'=>'','egUrl'=>'','intlUrl'=>''];update_option('foulk_courses',$cs);$g='listing';
 }elseif($g==='remove'&&$c!=='masterclass'){
 unset($cs[$c]);update_option('foulk_courses',$cs);$g='';$c='masterclass';
 }elseif($g==='reviews'){
 $rows=[];foreach($post['r']??[] as $r){$q=sanitize_textarea_field($r['quote']??'');if($q&&!isset($r['delete']))$rows[]=['quote'=>$q,'author'=>sanitize_text_field($r['author']),'course'=>sanitize_text_field($r['course'])];}
 if(!$rows)wp_die('احتفظ بتقييم واحد على الأقل.');update_option('foulk_reviews',$rows);
 ff_save_review_sizes($post['reviewSize']??null);
 }elseif(isset(ff_schema()['fields'][$g])){
 $v=ff_per($g)?$cs[$c]:get_option('foulk_site',[]);
 $input=ff_prepare_fields($g,$post,array_replace(ff_site(),$cs[$c]));
 if($g==='enroll'&&!current_user_can('manage_options'))unset($input['cohort']);
 if($g==='figures')$v['hoursUnified']=1;
 foreach(ff_schema()['fields'][$g] as $k=>[$label,$type]){
 if(!array_key_exists($k,$input))continue;
 $x=trim($input[$k]);
 if($type==='number')$x=min(5000,absint($x));
 elseif(in_array($type,['url','image'])){if($x&&!preg_match('~^https?://~i',$x))wp_die('أدخل رابطًا كاملاً');$x=esc_url_raw($x,['http','https']);}
 elseif($type==='area')$x=sanitize_textarea_field($x);
 else $x=sanitize_text_field($x);
 if($k==='email'&&!is_email($x))wp_die('راجع البريد الإلكتروني');
 if($k==='wa'&&!$x)wp_die('رابط واتساب مطلوب');
 $v[$k]=$x;
 }
 if($g==='world'){
  $countries=array_values(array_unique(ff_lines($v['worldCountries']??'')));
  if(!$countries)wp_die('اختر دولة واحدة على الأقل.');
  $v['worldCountries']=implode("
",$countries);
  if($v['worldCountries']!==ff_site()['worldCountries'])$v['B39']=(string)count($countries);
 }
 if(in_array($g,['guide','dates'],true)){
  $guide=$g==='guide';
  $date=$v[$guide?'guideDemo':'demo']??'';
  $from=$v[$guide?'guideProjectFrom':'projectFrom']??'';
  $to=$v[$guide?'guideProjectTo':'projectTo']??'';
  if(!preg_match('/^\d{4}-\d{2}-\d{2}$/D',$date)||!strtotime($date)||ff_at($date)->format('Y-m-d')!==$date)wp_die('راجع تاريخ عرض المشاريع.');
  foreach([$from,$to] as $time)if(!preg_match('/^(?:[01]\d|2[0-3]):[0-5]\d$/D',$time))wp_die('راجع توقيت عرض المشاريع.');
  if($from>=$to)wp_die('وقت نهاية عرض المشاريع لازم يكون بعد البداية.');
 }
 if($g==='dates'&&empty($v['projectLabel']))wp_die('أدخل وصف يوم عرض المشاريع.');
 if($g==='enroll'&&(!$v['start']||!$v['deadline']||($v['mode']==='auto'&&$v['deadline']<=$v['start'])))wp_die('راجع تاريخ الفتح والإغلاق.');
 if($g==='dates'){
 $dates=ff_lines($v['sessions']);if(!$dates||$v['from']>=$v['to'])wp_die('راجع تواريخ المحاضرات وساعاتها');
 foreach($dates as $d)if(!preg_match('/^\d{4}-\d{2}-\d{2}$/',$d)||!strtotime($d)||ff_at($d)->format('Y-m-d')!==$d)wp_die('تاريخ غير صالح');
 sort($dates);$v['sessions']=implode("\n",array_unique($dates));
 }
 if($g==='enroll'&&$v['cohort']!==(array_replace(ff_site(),$cs[$c]))['cohort'])ff_mark_period($c,'دورة جديدة');
 if(ff_per($g)){$cs[$c]=$v;update_option('foulk_courses',$cs);}else update_option('foulk_site',$v);
 }
 wp_safe_redirect(ff_link($g,$c).'&saved=1');exit;
});
function ff_content_form($g,$c,$v,$cs){
 echo '<form method="post" class="pane" data-dirty>';wp_nonce_field('ff_'.$g.'_'.$c);
 if($g==='reviews'){
 echo '<script type="application/json" id="ff-programs">'.ff_json(array_values(array_map(fn($item)=>$item['courseName']??ff_site()['courseName'],$cs))).'</script>';
 $rs=ff_reviews();
 if(ff_access('design'))ff_review_controls($rs[0]['quote']??'');
 array_unshift($rs,['quote'=>'','author'=>'','course'=>'']);foreach($rs as $i=>$r){echo '<details class="pane"><summary>'.esc_html($r['author']?:'إضافة تقييم').'</summary>';foreach(['author'=>'الاسم والدولة','course'=>'البرنامج','quote'=>'التقييم'] as $k=>$l)echo '<label>'.$l.'<textarea rows="'.($k==='quote'?5:1).'" name="r['.$i.']['.$k.']">'.esc_textarea($r[$k]).'</textarea></label>';if($i)echo '<label><input type="checkbox" name="r['.$i.'][delete]"> حذف التقييم عند الحفظ</label>';echo '</details>';}
 }else{
 ff_editor($g,$v);
 }
 ff_save_button();echo '</form>';
}

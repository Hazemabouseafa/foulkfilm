<?php
defined('ABSPATH')||exit;
require_once __DIR__.'/waitlist.php';
require_once __DIR__.'/editor.php';
function ff_sections(){
 return [
 ['محتوى البرنامج','البطاقة، المحاور، المحاضر والأسئلة','M3 4h18v16H3z M3 9h18M8 4v5m8-5v5M10 12l4 2.5-4 2.5z',
 ['listing'=>'بيانات البرنامج','topics'=>'المحاور','teacher'=>'المحاضر','faq'=>'الأسئلة']],
 ['التسجيل والدفع','المقاعد، الأسعار وخطوات الحجز','M2 5h20v14H2zM2 10h20M6 15h4',
 ['enroll'=>'المقاعد والجدولة','price'=>'الأسعار والدفع','modal'=>'نافذة التسجيل']],
 ['جدول الدورة','المحاضرات ودليل المشاركين','M4 5h16v16H4zM8 3v4m8-4v4M4 10h16M8 14h2m4 0h2m-8 3h2',
 ['dates'=>'المحاضرات','guide'=>'دليل المشاركين']],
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
function ff_navigation($g,$c){?>
 <style>
 .ff .banner{justify-content:flex-start;gap:12px 24px}
 .ff .banner strong{margin-inline-end:auto;font-size:21px}
 .ff .banner a{font-size:14px;text-decoration:none}
 .ff .banner a:hover{text-decoration:underline}
 .ff .ff-quick{margin:16px 0 26px}

 .ff .ff-quick a:not(.action),.ff .ff-new summary{color:#11634e;text-underline-offset:4px}
 .ff .ff-quick .dashicons{vertical-align:middle}
 .ff-menu{display:grid;grid-template-columns:1fr 1fr;gap:26px}
 .ff-menu h2{margin:0 0 12px}
 .ff-menu nav{border:1px solid #d6dfdb;border-radius:12px;overflow:hidden;background:white}
 .ff-menu a{display:flex;align-items:center;padding:17px 20px;gap:16px;color:#113e32;text-decoration:none}
 .ff-menu a+a{border-top:1px solid #e3eae6}
 .ff-menu a:hover,.ff-menu a:focus-visible{background:#eff8f3}
 .ff-menu a:focus-visible{outline:2px solid #116c51;outline-offset:-3px}
 .ff-menu svg{flex:none;color:#116c51}
 .ff-menu small{display:block;color:#536560;line-height:1.6}
 .ff-menu a:after{content:"";width:7px;height:7px;transform:rotate(45deg);border:solid #628579;border-width:0 0 1.5px 1.5px;margin-inline-start:auto;flex:none}
 .ff .ff-new{margin-top:20px;font-size:14px}
 .ff-new summary{cursor:pointer;font-weight:bold;width:fit-content}
 .ff .nav a.on{background:#115e49;color:white}
 @media(max-width:850px){.ff-menu{grid-template-columns:1fr;gap:22px}.wrap.ff{padding:0 4px;margin:14px 0}.ff .banner strong{width:100%}.ff .banner{padding:17px;gap:8px 14px}.ff-menu a{padding:15px;gap:12px}.ff .ff-quick{grid-template-columns:1fr}.ff .ff-quick section{padding:16px}.ff .nav a{font-size:14px;padding:6px 10px}}
 </style>
 <?php
 if(!$g)return;
 foreach(ff_sections() as [$title,,,$items]){
  if(!isset($items[$g]))continue;
  echo '<nav class="nav" aria-label="'.esc_attr($title).'">';
  foreach($items as $id=>$name)echo '<a '.($id===$g?'class="on" aria-current="page"':'').' href="'.esc_url(ff_link($id,$c)).'">'.esc_html($name).'</a>';
  echo '</nav>';break;
 }
}
function ff_shortcuts($c){
 echo '<div class="ff-menu">';
 foreach(array_chunk(ff_sections(),3) as $i=>$sections){
  $heading=$i?'الموقع':'البرنامج';
  echo '<section><h2>'.$heading.'</h2><nav aria-label="'.$heading.'">';
  foreach($sections as [$title,$desc,$path,$items]){
   echo '<a href="'.esc_url(ff_link(array_key_first($items),$c)).'"><svg aria-hidden="true" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="'.esc_attr($path).'"/></svg><span><b>'.esc_html($title).'</b><small>'.esc_html($desc).'</small></span></a>';
  }
  echo '</nav></section>';
 }
 echo '</div>';
}

function ff_per($g){return in_array($g,['guide','modal','listing','details','enroll','price','dates','about','topics','teacher','faq'],true);}
function ff_link($g='',$c='masterclass'){return add_query_arg(['page'=>'foulk','section'=>$g,'course'=>$c],admin_url('admin.php'));}
function ff_course_key(){ $c=sanitize_key($_GET['course']??'');return isset(ff_courses()[$c])?$c:'masterclass';}
function ff_list(){return get_posts(['post_type'=>'ff_interest','post_status'=>'private','numberposts'=>-1]);}
add_action('admin_menu',function(){
 add_menu_page('Foulk Film','فُلك فيلم','manage_options','foulk','ff_admin','dashicons-video-alt2',3);
 add_submenu_page('foulk','لوحة التحكم','لوحة التحكم','manage_options','foulk','ff_admin');
});
add_action('wp_dashboard_setup',function(){if(current_user_can('manage_options'))wp_add_dashboard_widget('ff_overview','فُلك فيلم · لوحة التحكم',function(){echo '<p dir="rtl"><a class="button button-primary" href="'.esc_url(ff_link()).'">لوحة فُلك فيلم</a></p>';ff_registration_panel('masterclass',array_replace(ff_site(),ff_courses()['masterclass']));});});
add_action('admin_enqueue_scripts',function(){
 if(($_GET['page']??'')!=='foulk')return;
 wp_enqueue_style('ff-plex',get_theme_file_uri('fonts/plex.css'),[],'1.15.0');
 wp_add_inline_style('ff-plex',".wrap.ff,.wrap.ff *:not(.dashicons),#wpbody .wrap.ff .pane :is(input,textarea,button,select){font-family:'IBM Plex Sans Arabic',sans-serif!important}");
 if(empty($_GET['section']))return;
 if(in_array($_GET['section'],['hero','teacher'],true))wp_enqueue_media();
 wp_enqueue_script('ff-controls',get_theme_file_uri('controls.js'),[],'1.7.0',true);
 wp_enqueue_style('ff-controls',get_theme_file_uri('controls.css'),[],'1.7.0');
});
add_action('admin_init',function(){
 if(($_GET['page']??'')!=='foulk'||!current_user_can('manage_options'))return;
 $g=sanitize_key($_GET['section']??'');$c=ff_course_key();$cs=ff_courses();
 if($g==='excel')ff_export_excel();
 if($g==='export'){
 check_admin_referer('ff_csv');nocache_headers();header('Content-Type: text/csv; charset=utf-8');header('Content-Disposition: attachment; filename=foulk-waitlist.csv');
 $fp=fopen('php://output','w');fwrite($fp,"\xEF\xBB\xBF");
 foreach(ff_export_rows() as $row)fputcsv($fp,array_map(fn($x)=>preg_match('/^[=+@\-\s]/u',$x)?"'".$x:$x,$row),',','"','');exit;
 }
 if(!isset($_POST['ff_save']))return;
 check_admin_referer('ff_'.$g.'_'.$c);$post=wp_unslash($_POST);
 if($g==='switch'){
 $mode=$post['mode']??'';
 if(!isset($cs[$_GET['course']??''])||!in_array($mode,['open','closed'],true))wp_die('راجع البرنامج وحالة التسجيل.');
 $v=array_replace(ff_site(),$cs[$c]);
 if($mode==='open'&&$v['taken']>=$v['total'])wp_die('اكتملت المقاعد. راجع عدد المقاعد قبل فتح التسجيل.');
 $cs[$c]['mode']=$mode;update_option('foulk_courses',$cs);$g='';
 }elseif($g==='new'){
 $name=sanitize_text_field($post['name']??'');if(!$name)wp_die('اسم البرنامج مطلوب');
 $c='c'.bin2hex(random_bytes(5));$cs[$c]=['mode'=>'closed','taken'=>0,'courseName'=>$name,'mtitle'=>$name,'M2'=>$name,'M3'=>'','M4'=>'','egUrl'=>'','intlUrl'=>''];update_option('foulk_courses',$cs);$g='listing';
 }elseif($g==='remove'&&$c!=='masterclass'){
 unset($cs[$c]);update_option('foulk_courses',$cs);$g='';$c='masterclass';
 }elseif($g==='people'){
 $id=absint($post['delete_id']??0);if(get_post_type($id)==='ff_interest')wp_delete_post($id,true);
 }elseif($g==='reviews'){
 $rows=[];foreach($post['r']??[] as $r){$q=sanitize_textarea_field($r['quote']??'');if($q&&!isset($r['delete']))$rows[]=['quote'=>$q,'author'=>sanitize_text_field($r['author']),'course'=>sanitize_text_field($r['course'])];}
 if(!$rows)wp_die('احتفظ بتقييم واحد على الأقل.');update_option('foulk_reviews',$rows);
 }elseif(isset(ff_schema()['fields'][$g])){
 $v=ff_per($g)?$cs[$c]:get_option('foulk_site',[]);
 $input=ff_prepare_fields($g,$post);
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
 if($g==='enroll'&&(!$v['total']||$v['taken']>$v['total']||!$v['start']||!$v['deadline']||($v['mode']==='auto'&&$v['deadline']<=$v['start'])))wp_die('راجع عدد المقاعد وتاريخ الفتح والإغلاق.');
 if($g==='dates'){
 $dates=ff_lines($v['sessions']);if(!$dates||$v['from']>=$v['to'])wp_die('راجع تواريخ المحاضرات وساعاتها');
 foreach(array_merge($dates,[$v['demo']]) as $d)if(!preg_match('/^\d{4}-\d{2}-\d{2}$/',$d)||!strtotime($d)||ff_at($d)->format('Y-m-d')!==$d)wp_die('تاريخ غير صالح');
 sort($dates);$v['sessions']=implode("\n",array_unique($dates));
 }
 if(ff_per($g)){$cs[$c]=$v;update_option('foulk_courses',$cs);}else update_option('foulk_site',$v);
 }
 wp_safe_redirect(ff_link($g,$c).'&saved=1');exit;
});
function ff_admin(){
 if(!current_user_can('manage_options'))wp_die('غير مصرح');
 $g=sanitize_key($_GET['section']??'');$c=ff_course_key();$cs=ff_courses();$v=array_replace(ff_site(),$cs[$c]);$title=ff_groups()[$g]??'لوحة التحكم';
 if(in_array($g,['details','about'],true))$g='listing';
 $view=ff_program_url($c);
 ?>
 <div dir="rtl" class="wrap ff"><?php require __DIR__."/editor-ui.php";?><style>.ff{max-width:1120px;color:#103b2e;margin:24px auto;padding:0 18px;font:16px/1.8 Tahoma,Arial}.ff .banner{background:#103c31;color:white;border-radius:14px;padding:24px;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:14px}.ff .banner a{color:#ffdb76}.ff .banner strong{font-size:24px}.ff .pane{padding:20px;border:1px solid #dce3dd;background:white;border-radius:12px;margin:16px 0}.ff label{display:block;margin:12px 0;font-weight:600}.ff input:not([type=checkbox]),.ff textarea,.ff select{display:block;width:100%;max-width:820px;margin-top:6px;font:16px/1.7 Tahoma,Arial;padding:7px}.ff h2{font-size:20px;color:#123b31}.ff .button-primary{background:#145c4b;border-color:#145c4b;padding:4px 22px}.ff .save{position:sticky;bottom:10px;padding:10px;background:#f1f3ee;z-index:2}.ff .nav{display:flex;gap:12px;flex-wrap:wrap;margin:16px 0}.ff .nav a{padding:8px 14px;background:#fff;border-radius:8px;color:#114535;text-decoration:none}.ff .nav a.on{background:#f0c040}.ff small{font-size:13px}</style>
 <div class="banner"><strong>فُلك فيلم · <?=esc_html($title)?></strong>
 <?php if($g):?><a href="<?=esc_url(ff_link('',$c))?>">لوحة التحكم</a><?php endif;?>
 <a href="<?=esc_url(home_url('/'))?>" target="_blank">عرض الموقع ↗</a>
 <a href="<?=esc_url($view)?>" target="_blank">معاينة البرنامج ↗</a>
 <?php if($g==='guide'||$g==='dates'):?><a href="<?=esc_url(ff_program_url($c,true))?>" target="_blank">عرض الدليل ↗</a><?php endif;?></div>
 <?php ff_navigation($g,$c); ?>
 <?php if(isset($_GET['saved']))echo '<p role="status">تم حفظ التغييرات.</p>';
 if(!$g){

 if(count($cs)>1){echo '<div class="nav">';
 foreach($cs as $id=>$course)echo '<a class="'.($id===$c?'on':'').'" href="'.esc_url(ff_link('',$id)).'">'.esc_html($course['courseName']??ff_site()['courseName']).'</a>';
 echo '</div>';}
 ff_registration_panel($c,$v);ff_analytics_panel($c);ff_shortcuts($c);
 echo '<details class="ff-new"><summary>إضافة برنامج جديد</summary><form class="pane" method="post" action="'.esc_url(ff_link('new',$c)).'">';wp_nonce_field('ff_new_'.$c);echo '<label>اسم البرنامج (يبدأ التسجيل مغلقًا)<input name="name" required placeholder="اسم البرنامج"></label><button class="button button-primary" name="ff_save">إضافة برنامج</button></form></details>';
 if($c!=='masterclass'){echo '<form method="post" onsubmit="return confirm(\'حذف البرنامج المحدد؟\')" action="'.esc_url(ff_link('remove',$c)).'">';wp_nonce_field('ff_remove_'.$c);echo '<button class="button" name="ff_save">حذف البرنامج المحدد</button></form>';}
 }else{
 echo '<form method="post" class="pane">';wp_nonce_field('ff_'.$g.'_'.$c);
 if(ff_per($g))echo '<h2>'.esc_html($v['courseName']).'</h2>';
 if($g==='people'){
 echo '<a class="button button-primary ff-excel" href="'.esc_url(ff_excel_link($c)).'">تحميل Excel (.xlsx)</a> <a class="button" href="'.esc_url(wp_nonce_url(ff_link('export',$c),'ff_csv')).'">تصدير CSV</a><input type="hidden" name="ff_save" value="1"><div style="overflow:auto"><table class="widefat striped"><thead><tr><th>الاسم</th><th>البريد</th><th>واتساب</th><th>الدولة</th><th>المدينة</th><th>ملاحظة</th><th>التاريخ</th><th></th></tr></thead><tbody>';
 $list=ff_list();if(!$list)echo '<tr><td colspan="8">لا توجد طلبات حتى الآن.</td></tr>';
 foreach($list as $p){$r=get_post_meta($p->ID,'_ff_data',true);if(!$r)continue;echo '<tr>';foreach(['name','email','whatsapp','country','city','note'] as $field)echo '<td style="min-width:95px;overflow-wrap:anywhere">'.esc_html($r[$field]??'').'</td>';echo '<td>'.esc_html($p->post_date).'</td><td><button name="delete_id" value="'.$p->ID.'" onclick="return confirm(\'حذف هذا الطلب؟\')">حذف</button></td></tr>';}
 echo '</tbody></table></div>';
 }elseif($g==='reviews'){
 echo '<script type="application/json" id="ff-programs">'.ff_json(array_values(array_map(fn($item)=>$item['courseName']??ff_site()['courseName'],$cs))).'</script>';
 $rs=ff_reviews();array_unshift($rs,['quote'=>'','author'=>'','course'=>'']);foreach($rs as $i=>$r){echo '<details class="pane"><summary>'.esc_html($r['author']?:'إضافة تقييم').'</summary>';foreach(['author'=>'الاسم والدولة','course'=>'البرنامج','quote'=>'التقييم'] as $k=>$l)echo '<label>'.$l.'<textarea rows="'.($k==='quote'?5:1).'" name="r['.$i.']['.$k.']">'.esc_textarea($r[$k]).'</textarea></label>';if($i)echo '<label><input type="checkbox" name="r['.$i.'][delete]"> حذف التقييم عند الحفظ</label>';echo '</details>';}
 }else{
 ff_editor($g,$v);
 }
 if($g!=='people')echo '<div class="save"><button class="button button-primary" name="ff_save">حفظ التغييرات</button></div>';echo '</form>';
 } ?>
 </div>
 <?php
}

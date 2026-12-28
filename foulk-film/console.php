<?php
defined('ABSPATH')||exit;
require_once __DIR__.'/reports.php';
require_once __DIR__.'/studio.php';
require_once __DIR__.'/management.php';

function ff_menu(){
 return [
  ''=>['الرئيسية','dashboard',['']],
  'hero'=>['محتوى الموقع','welcome-write-blog',['hero','headline','figures','world','links','widget']],
  'design'=>['التصميم والهوية','art',['design']],
  'programs'=>['البرامج والدورات','video-alt2',['programs','listing','topics','teacher','faq','enroll','price','modal','dates','guide','options']],
  'people'=>['قائمة الانتظار','groups',['people']],
  'reviews'=>['التقييمات','format-quote',['reviews','opinions']],
  'stats'=>['الإحصائيات','chart-area',['stats']],
  'settings'=>['الإعدادات','admin-settings',['settings','history','roles']]
 ];
}
function ff_titles(){
 return ff_groups()+[''=>'نظرة عامة','design'=>'التصميم والهوية','programs'=>'كل البرامج','options'=>'العرض والروابط','stats'=>'إحصائيات الزوار','settings'=>'الموقع والمشاركة','roles'=>'الصلاحيات','history'=>'سجل التعديلات','switch'=>'حالة التسجيل','remove'=>'حذف برنامج','new'=>'إضافة برنامج','reset'=>'تصفير العدادات','copy'=>'نسخ برنامج','cycle'=>'بدء دورة','people'=>'قائمة الانتظار'];
}
function ff_access($g){
 if(current_user_can('manage_options'))return true;
 if($g==='')return ff_staff();
 if(current_user_can('ff_registration')&&in_array($g,['people','export','excel','switch','enroll','stats','report','programs'],true))return true;
 return current_user_can('ff_content')&&in_array($g,['hero','headline','figures','world','links','widget','programs','listing','topics','teacher','faq','dates','guide','reviews','opinions'],true);
}
function ff_icon($id){return '<span aria-hidden="true" class="dashicons dashicons-'.esc_attr($id).'"></span>';}
function ff_form($g,$c,$class='pane',$dirty=true){
 echo '<form class="'.esc_attr($class).'" method="post" action="'.esc_url(ff_link($g,$c)).'" '.($dirty?'data-dirty':'').'>';
 wp_nonce_field('ff_'.$g.'_'.$c);
 echo '<input type="hidden" name="ff_save" value="1">';
}
function ff_save_button($label='حفظ التغييرات'){echo '<div class="save"><button class="button button-primary" name="ff_save">'.esc_html($label).'</button></div>';}
function ff_a($g,$c,$text,$cls=''){if(ff_access($g))echo '<a class="'.esc_attr($cls).'" href="'.esc_url(ff_link($g,$c)).'">'.esc_html($text).'</a>';}
function ff_admin(){
 $g=sanitize_key($_GET['section']??'');$c=ff_course_key();$cs=ff_courses();$v=array_replace(ff_site(),$cs[$c]);
 if(!ff_access($g))wp_die('غير مصرح');
 if(!isset(ff_titles()[$g]))$g='';
 $tabs=[];$name=$g==='people'?'قائمة الانتظار':ff_titles()[$g];
 require __DIR__.'/editor-ui.php';?>
 <div class="wrap ff" dir="rtl">
 <aside class="ff-side">
 <a class="ff-branding" href="<?=esc_url(ff_link('',$c))?>"><img width="44" height="44" alt="فلك فيلم" src="<?=esc_url(get_theme_file_uri('foulk.svg'))?>"><span>إدارة المنصة</span></a>
 <button class="button ff-menu-toggle" aria-expanded="false" aria-controls="ff-menu" type="button"><?=ff_icon('menu')?>القائمة</button>
 <nav id="ff-menu" aria-label="إدارة فلك">
 <?php foreach(ff_menu() as $first=>[$text,$icon,$items]){
  $items=array_values(array_filter($items,'ff_access'));if(!$items)continue;
  $active=in_array($g,$items,true);if($active)$tabs=$items;
  echo '<a href="'.esc_url(ff_link($items[0],$c)).'" '.($active?'aria-current="page"':'').'>'.ff_icon($icon).$text.'</a>';
 }?>
 </nav><a class="visit" href="<?=esc_url(home_url('/'))?>" target="_blank"><?=ff_icon('external')?>عرض الموقع</a>
 </aside>
 <main class="ff-body">
 <header class="ff-head"><h1><?=esc_html($name)?></h1>
 <div class="ff-actions">
 <?php if(count($cs)>1){echo '<select aria-label="اختيار البرنامج" data-jump>';foreach($cs as $id=>$row)echo '<option value="'.esc_url(ff_link($g,$id)).'" '.selected($c,$id,false).'>'.esc_html($row['courseName']??ff_site()['courseName']).'</option>';echo '</select>';}?>
 <button type="button" class="button" data-preview><?=ff_icon('visibility')?> معاينة</button>
 </div></header>
 <?php if(isset($_GET['saved']))echo '<p class="ff-ok" role="status">تم الحفظ بنجاح.</p>';
 if(!empty(get_option('ff_settings',[])['maintenance']))echo '<p class="ff-hint">وضع الصيانة مفعّل. يرى الزوار صفحة الصيانة فقط.</p>';
 if(count($tabs)>1){echo '<nav class="ff-tabs">';foreach($tabs as $item)ff_a($item,$c,ff_titles()[$item],$item===$g?'on':'');echo '</nav>';}
 if($g!=='design'){?><dialog class="ff-dialog" aria-label="معاينة الموقع"><button class="button" type="button" data-close><?=ff_icon('no-alt')?> إغلاق</button><?php ff_preview($c);?></dialog><?php }
 switch($g){
 case '':
  if(ff_access('enroll'))ff_program_strip($c,$v);
  if(ff_access('people')){
   echo '<section class="pane ff-line"><h2>قائمة الانتظار</h2><span>إجمالي طلبات النموذج المحفوظة · '.intval(wp_count_posts('ff_interest')->private??0).'</span>';
   ff_a('people',$c,'عرض الطلبات','button');echo '</section>';
  }
  if(ff_access('stats'))ff_reports($c,true);
  else echo '<p class="ff-hint">اختر أحد الأقسام لتحرير محتوى الموقع أو البرنامج.</p>';
  echo '<section class="pane ff-links"><h2>وصول سريع</h2>';
  foreach(['hero'=>'الشعار والمقدمة','design'=>'الألوان والخطوط','listing'=>'بطاقة البرنامج','dates'=>'مواعيد المحاضرات','price'=>'روابط الدفع','people'=>'قائمة الانتظار','reviews'=>'تقييمات المشاركين','settings'=>'مشاركة الصفحات'] as $k=>$label)ff_a($k,$c,$label);
  echo '</section>';break;
 case 'stats':ff_reports($c);break;
 case 'programs':ff_programs($c,$v,$cs);break;
 case 'design':ff_studio($c);break;
 case 'people':ff_people($c);break;
 case 'roles':case 'settings':case 'history':case 'options':ff_settings_ui($g,$c,$v);break;
 default:if(isset(ff_groups()[$g]))ff_content_form($g,$c,$v,$cs);
 }
 echo '</main></div>';
}
function ff_program_strip($c,$v){
 $open=ff_open($v);$full=$v['taken']>=$v['total'];
 echo '<section class="ff-strip"><div><div class="ff-kicker">'.esc_html($v['cohort']).' <span>'.($open?'التسجيل مفتوح':($full?'المقاعد مكتملة':'التسجيل مغلق')).'</span></div><h2>'.esc_html($v['courseName']).'</h2>';
 echo '<div class="seats"><meter min="0" max="'.max(1,intval($v['total'])).'" value="'.intval($v['taken']).'"></meter> '.intval($v['taken']).' من '.intval($v['total']).' مقعد محجوز</div>';
 if($v['mode']==='auto')echo '<small>الجدولة مفعّلة. التبديل يلغي الجدولة.</small>';
 echo '</div>';ff_form('switch',$c,'ff-switch',false);
 echo '<button name="mode" value="'.($open?'closed':'open').'" '.disabled($full&&!$open,true,false).' data-confirm="هل تريد تغيير حالة التسجيل الآن؟">'.ff_icon($open?'lock':'unlock').' '.($open?'إغلاق التسجيل':'فتح التسجيل').'</button>';
 ff_a('enroll',$c,'إدارة المقاعد والجدولة');echo '</form></section>';
}
function ff_programs($c,$v,$cs){
 if(ff_access('enroll'))ff_program_strip($c,$v);
 echo '<section class="pane"><h2>البرامج</h2>';
 foreach($cs as $id=>$row){
  $r=array_replace(ff_site(),$row);
  echo '<div class="ff-line"><div><b>'.esc_html($r['courseName']).'</b><small>'.esc_html($r['cohort']).' · '.(ff_open($r)?'مفتوح':'مغلق').'</small></div>';
  ff_a(ff_access('listing')?'listing':'enroll',$id,'تعديل','button');echo '</div>';
 }
 echo '</section>';
 if(!ff_access('new'))return;
 foreach(['cycle'=>'بدء دورة جديدة لنفس البرنامج','copy'=>'نسخ البرنامج المحدد','new'=>'إضافة برنامج فارغ'] as $key=>$title){
 echo '<details class="pane"><summary>'.$title.'</summary>';ff_form($key,$c,'');
 if($key==='cycle')echo '<p>سيُحفظ سجل الدورة الحالية وتبدأ عدادات جديدة. يبدأ التسجيل مغلقًا لحين تعديل المواعيد.</p><label>رقم الدورة الجديدة<input type="number" min="1" max="99999" name="number" required value="'.(intval(preg_replace('/\D/','',$v['cohort']))+1).'"></label>';
 else echo '<label>اسم البرنامج الجديد<input name="name" required></label><small>يبدأ التسجيل مغلقًا.</small>';
 echo '<button class="button button-primary" data-confirm="تأكيد المتابعة؟">'.$title.'</button></form></details>';
 }
 if($c!=='masterclass'){ff_form('remove',$c,'',false);echo '<button class="button" data-confirm="حذف البرنامج المحدد؟">حذف البرنامج المحدد</button></form>';}
}

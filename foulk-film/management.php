<?php
defined('ABSPATH')||exit;
function ff_versions(){return ['foulk_site','foulk_courses','foulk_reviews','ff_design','ff_settings','ff_paths'];}
function ff_track_changes($g,$c){
 $logged=[];
 $record=function($key,$before)use($g,$c,&$logged){
  if(!in_array($key,ff_versions(),true)||isset($logged[$key]))return;
  $logged[$key]=true;
  ff_log($g,$c,$key,$before);
 };
 add_action('updated_option',$record,10,2);
 add_action('added_option',function($key)use($record){
  if(!in_array($key,ff_versions(),true))return;
  $before=match($key){
   'foulk_courses'=>['masterclass'=>[]],
   'foulk_reviews'=>json_decode(ff_read('reviews.json'),true),
   default=>[]
  };
  $record($key,$before);
 });
}
function ff_log($g,$c,$key='',$old=[]){
 $log=get_option('ff_log',[]);
 $log[wp_generate_uuid4()]=['time'=>current_time('mysql'),'by'=>wp_get_current_user()->display_name,'area'=>$g,'course'=>$c,'key'=>$key,'old'=>$old];
 update_option('ff_log',array_slice($log,-80,null,true),false);
}
function ff_statuses(){return ['new'=>'جديد','contacted'=>'تم التواصل','interested'=>'مهتم','registered'=>'تم التسجيل','paid'=>'تم الدفع','declined'=>'غير مهتم'];}
function ff_url_value($raw){
 $url=esc_url_raw(trim($raw),['https','http']);
 if($raw&&(!$url||!wp_parse_url($url,PHP_URL_HOST)))wp_die('أدخل رابطًا صحيحًا.');
 return $url;
}
function ff_extra_save(&$g,&$c,$post,$cs){
 $v=array_replace(ff_site(),$cs[$c]);
 switch($g){
 case 'reset':ff_mark_period($c,'تصفير العدادات');$g='stats';break;
 case 'cycle':
  $number=absint($post['number']??0);
  if(!$number||$number>99999||'الدورة '.$number===$v['cohort'])wp_die('اختر رقم دورة جديد.');
  ff_mark_period($c,'دورة جديدة');
  $cs[$c]=array_replace($cs[$c],['cohort'=>'الدورة '.$number,'mode'=>'closed']);
  update_option('foulk_courses',$cs);$g='dates';break;
 case 'copy':
  $name=sanitize_text_field($post['name']??'');if(!$name)wp_die('اسم البرنامج مطلوب.');
  $id='c'.bin2hex(random_bytes(5));
  $cs[$id]=array_replace($cs[$c],['courseName'=>$name,'mode'=>'closed','egUrl'=>'','intlUrl'=>'','M2'=>$name,'M3'=>'','M4'=>'']);
  update_option('foulk_courses',$cs);$c=$id;$g='listing';break;
 case 'history':
  $entry=get_option('ff_log',[])[$post['version']??'']??null;
  if(!$entry||!in_array($entry['key'],ff_versions(),true))wp_die('تعذّر العثور على النسخة.');
  $previous=$entry['old'];
  if($entry['key']==='foulk_courses'&&!isset($previous['masterclass']))wp_die('هذه النسخة غير مكتملة.');
  update_option($entry['key'],$previous,false);break;
 case 'people':
  $id=absint($post['person']??0);$status=$post['status']??'';
  if(get_post_type($id)!=='ff_interest'||!isset(ff_statuses()[$status]))wp_die('راجع الطلب.');
  if(isset($post['trash'])){
   if(!current_user_can('manage_options'))wp_die('غير مصرح');
   wp_trash_post($id);
  }else{
   update_post_meta($id,'_ff_status',$status);update_post_meta($id,'_ff_memo',sanitize_textarea_field($post['memo']??''));
  }
  ff_log($g,$c);break;
 case 'options':
  $paths=ff_paths();
  $before=ff_route_map($paths,$cs);
  foreach(['homepage','slug','guide'] as $field){
   if(!isset($post[$field]))continue;
   $slug=strtolower(trim($post[$field]," /\t\r\n"));
   if($slug!==''&&(!preg_match('/^[a-z0-9][a-z0-9-]{0,68}$/D',$slug)||$slug==='0'))wp_die('اكتب الجزء الأخير من الرابط فقط، باستخدام حروف إنجليزية وأرقام وشرطات.');
   if($field==='homepage')$paths['_home']=$slug;
   else $paths[$c][$field]=$slug;
  }
  $after=ff_route_map($paths,$cs);
  if(count(array_unique($after))!==count($after))wp_die('كل صفحة لازم يكون لها رابط مختلف. راجع روابط الصفحات والرابط التلقائي للدليل.');
  foreach($after as $owner=>$slug){
   if(($before[$owner]??'')===$slug)continue;
   if(preg_match('/^(wp-|index$|feed$|robots$|sitemap$|author$|category$|tag$|search$|comments$|embed$)/',$slug)||get_page_by_path($slug,OBJECT,['page','post','attachment']))wp_die('الرابط مستخدم في ووردبريس أو محجوز. اختر اسمًا آخر.');
   if(($slug==='docclass'&&$owner!=='masterclass:slug')||(preg_match('/^docclass-\d+$/D',$slug)&&$owner!=='masterclass:guide'))wp_die('هذا المسار محجوز.');
   if(in_array($slug,$before,true)||isset($paths['_aliases'][$slug])&&$paths['_aliases'][$slug]['owner']!==$owner)wp_die('الرابط مستخدم لصفحة أخرى. اختر رابطًا مختلفًا.');
   unset($paths['_aliases'][$slug]);
  }
  foreach($before as $owner=>$slug){
   if(($after[$owner]??'')===$slug)continue;
   $alias=['owner'=>$owner];
   if(str_ends_with($owner,':guide'))$alias['cohort']=$v['cohort'];
   $paths['_aliases'][$slug]=$alias;
  }
  update_option('ff_paths',$paths);
  $cs[$c]['options']=array_values(array_intersect(['clock','dock','faq'],(array)($post['off']??[])));
  update_option('foulk_courses',$cs);break;
 case 'settings':
  $s=get_option('ff_settings',[]);$s['maintenance']=isset($post['maintenance']);$s['message']=sanitize_textarea_field($post['message']??'');
  foreach(['favicon','share_image'] as $field){
   if(isset($post[$field]))$s[$field]=ff_url_value($post[$field]);
  }
  foreach(['home',$c,'guide_'.$c] as $page){
   $item=$post['seo'][$page]??[];
   $s['pages'][$page]=['title'=>sanitize_text_field($item['title']??''),'description'=>sanitize_text_field($item['description']??''),'image'=>ff_url_value($item['image']??'')];
  }
  update_option('ff_settings',$s);break;
 case 'design':
  $d=ff_design_clean($post);
  if(isset($post['publish'])){
   update_option('ff_design',$d);
   delete_user_meta(get_current_user_id(),'_ff_design_draft');
  }else update_user_meta(get_current_user_id(),'_ff_design_draft',$d);
  break;
 default:return false;
 }
 return true;
}
function ff_people($c){
 echo '<p class="ff-hint">طلبات نموذج الانتظار المحفوظة عند إغلاق التسجيل. ضغطات روابط الدفع تظهر في إحصائيات الزوار فقط.</p>';
 echo '<div class="ff-filter"><input type="search" placeholder="بحث بالاسم أو الهاتف أو البلد" aria-label="بحث في الطلبات" id="ff-find"><select id="ff-state" aria-label="الحالة"><option value="">كل الحالات</option>';
 foreach(ff_statuses() as $k=>$label)echo '<option value="'.$k.'">'.$label.'</option>';
 echo '</select><a class="button button-primary" href="'.esc_url(ff_excel_link($c)).'">طلبات الانتظار Excel</a><a class="button" href="'.esc_url(wp_nonce_url(ff_link('export',$c),'ff_csv')).'">CSV</a></div>';
 echo '<p role="status" id="ff-count"></p>';
 foreach(ff_list() as $p){
  $r=get_post_meta($p->ID,'_ff_data',true);if(!is_array($r))continue;
  $memo=get_post_meta($p->ID,'_ff_memo',true);
  $state=get_post_meta($p->ID,'_ff_status',true)?:'new';
  $phone=preg_replace('/\D/','',strtr($r['whatsapp']??'',array_combine(preg_split('//u','٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹',-1,PREG_SPLIT_NO_EMPTY),array_merge(range(0,9),range(0,9)))));
  echo '<details class="pane ff-person" data-state="'.esc_attr($state).'"><summary><span>'.esc_html($r['name']).'</span> · '.esc_html(ff_statuses()[$state]??'').'<small>'.esc_html($p->post_date.' · '.($r['country']??'').' '.($r['city']??'').' '.($r['cohort']??'')).'</small></summary>';
  echo '<p><bdi>'.esc_html($r['email']).'</bdi> · <a rel="noopener" target="_blank" href="https://wa.me/'.ltrim($phone,'0').'">واتساب <bdi>'.esc_html($r['whatsapp']).'</bdi></a></p><p>'.esc_html($r['note']??'').'</p>';
  ff_form('people',$c,'');
  echo '<input type="hidden" name="person" value="'.intval($p->ID).'"><label>حالة المتقدم<select name="status">';
  foreach(ff_statuses() as $k=>$label)echo '<option value="'.$k.'" '.selected($state,$k,false).'>'.$label.'</option>';
  echo '</select></label><label>ملاحظات داخلية<textarea name="memo">'.esc_textarea($memo).'</textarea></label><button class="button button-primary">حفظ الطلب</button>';
  if(current_user_can('manage_options'))echo ' <button class="button" name="trash" data-confirm="نقل الطلب إلى سلة المهملات؟">حذف الطلب</button>';
  echo '</form></details>';
 }
}
function ff_image_setting($name,$label,$hint,$value,$fallback,$kind){
 $id='ff-img-'.sanitize_key($name);
 $src=$value?:$fallback;
 echo '<div class="ff-image-setting ff-image-'.esc_attr($kind).'">';
 echo '<img alt="" src="'.esc_url($src).'" data-default-src="'.esc_url($fallback).'">';
 echo '<div><label for="'.$id.'">'.esc_html($label).'</label><p>'.esc_html($hint).'</p>';
 echo '<input type="url" dir="ltr" id="'.$id.'" name="'.esc_attr($name).'" value="'.esc_attr($value).'" placeholder="https://" data-image-url>';
 echo '<div class="ff-actions"><button type="button" class="button" data-clear-image>'.($kind==='page'?'استخدام الصورة العامة':'استعادة الافتراضي').'</button></div>';
 echo '<p role="status" hidden>تعذّر تحميل المعاينة. تأكد من رابط الصورة.</p></div></div>';
}
function ff_settings_ui($g,$c,$v){
 if($g==='roles'){
  echo '<section class="pane"><h2>أدوار فريق فُلك</h2><p>المدير يتحكم في كل الأقسام والنشر وتصفير العدادات.</p><p>محرر فُلك يحرر محتوى الموقع والمحاضرات والتقييمات فقط.</p><p>مسؤول التسجيل يتابع الطلبات والتقارير وفتح التسجيل وإغلاقه.</p><p>عيّن الدور من حساب المستخدم في ووردبريس. تغيير الدور الحالي يستبدل صلاحياته السابقة.</p><a class="button" href="'.esc_url(admin_url('users.php')).'">إدارة المستخدمين</a></section>';return;
 }
 if($g==='history'){
  $labels=['foulk_site'=>'الموقع','foulk_courses'=>'كل البرامج','foulk_reviews'=>'التقييمات','ff_design'=>'التصميم','ff_settings'=>'الإعدادات','ff_paths'=>'الروابط'];
  echo '<section class="pane"><h2>آخر ٨٠ تعديلًا</h2><p>الاستعادة ترجع المجموعة المحددة بالكامل إلى ما قبل الحفظ، وتحتفظ بنسخة من وضعها الحالي. لا تتغير سجلات الزيارات والطلبات.</p>';
  foreach(array_reverse(get_option('ff_log',[]),true) as $key=>$row){
   $label=$labels[$row['key']]??'';
   ff_form('history',$c,'ff-line',false);
   echo '<div>'.esc_html((ff_titles()[$row['area']]??'تعديل').' · '.$label).'<small>'.esc_html($row['by'].' · '.$row['time']).'</small></div>';
   if($label)echo '<button name="version" value="'.esc_attr($key).'" class="button" data-confirm="استعادة مجموعة '.$label.' بالكامل؟">استعادة</button>';
   echo '</form>';
  }
  echo '</section>';return;
 }
 ff_form($g,$c);
 if($g==='options'){
  echo '<h2>روابط الصفحات</h2><p>اكتب الجزء بعد اسم الموقع فقط بحروف إنجليزية وأرقام وشرطات. اترك الحقل فارغًا لاستخدام الرابط التلقائي. تغيير رابط الرئيسية يخص الموقع كله.</p>';
  $paths=ff_paths();
  $defaults=ff_course_paths($c,['slug'=>$paths[$c]['slug']??''],$v);
  foreach(['homepage'=>'الرئيسية','slug'=>'صفحة البرنامج والتسجيل','guide'=>'دليل المشاركين'] as $id=>$label){
   $home=$id==='homepage';
   $url=$home?ff_home_url():ff_program_url($c,$id==='guide');
   $value=$home?($paths['_home']??''):ff_path($c,$id==='guide');
   $hint=$home?'/':($id==='slug'?($c==='masterclass'?'docclass':''):$defaults['guide']);
   echo '<label>'.$label.'<input dir="ltr" name="'.$id.'" maxlength="69" pattern="[A-Za-z0-9][A-Za-z0-9\-]{0,68}" placeholder="'.esc_attr($hint?:'تلقائي').'" value="'.esc_attr($value).'"></label><a dir="ltr" target="_blank" rel="noopener" href="'.esc_url($url).'">'.esc_html($url).'</a>';
  }
  if($c==='masterclass')echo '<p>لو تركت رابط الدليل فارغًا، يتكوّن من رابط الماستر كلاس ورقم الدورة. الرابط المكتوب يدويًا يظل ثابتًا.</p>';
  echo '<h2>إخفاء عناصر من صفحة البرنامج</h2>';
  foreach(['clock'=>'العد التنازلي','dock'=>'شريط التسجيل السفلي','faq'=>'الأسئلة الشائعة'] as $id=>$label)echo '<label><input type="checkbox" name="off[]" value="'.$id.'" '.checked(in_array($id,$v['options']??[]),true,false).'> إخفاء '.$label.'</label>';
 }else{
  $settings=get_option('ff_settings',[]);
  echo '<h2>أيقونة الموقع وصورة المشاركة</h2>';
  ff_image_setting('favicon','أيقونة التبويب (Favicon)','صورة مربعة، يُفضّل PNG بمقاس 512 × 512 بكسل.',$settings['favicon']??'',get_theme_file_uri('foulk.svg'),'icon');
  $default=get_theme_file_uri('foulk-share.png');
  ff_image_setting('share_image','صورة مشاركة الروابط','تُستخدم لكل صفحة بدون صورة مخصصة. لو تركتها فارغة، تُستخدم صورة الرئيسية ثم شعار فُلك. يُفضّل JPG أو PNG بمقاس 1200 × 630 بكسل.',$settings['share_image']??'',$default,'social');
  echo '<h2>الصيانة</h2><label><input type="checkbox" name="maintenance" '.checked(!empty($settings['maintenance']),true,false).'> عرض صفحة صيانة للزوار</label><label>رسالة الزوار<textarea name="message">'.esc_textarea($settings['message']??'').'</textarea></label><h2>محركات البحث ومشاركة الروابط</h2><p>كل التبويبات بتعرض اسم الموقع فقط. عنوان المشاركة بيظهر عند إرسال رابط الصفحة.</p>';
  foreach(['home'=>'الرئيسية',$c=>'البرنامج','guide_'.$c=>'دليل الدورة'] as $key=>$title){
   echo '<details><summary>'.$title.'</summary>';
   $defaults=ff_meta_defaults($key,$v);
   $saved=ff_saved_meta($settings,$key);
   foreach(['title'=>'عنوان المشاركة','description'=>'وصف الصفحة والمشاركة'] as $k=>$label)echo '<label>'.$label.'<input name="seo['.$key.']['.$k.']" type="text" placeholder="'.esc_attr($defaults[$k]).'" value="'.esc_attr($saved[$k]??'').'"></label>';
   ff_image_setting('seo['.$key.'][image]','صورة مخصصة لهذه الصفحة','اتركها فارغة لاستخدام صورة المشاركة العامة.',$settings['pages'][$key]['image']??'',ff_share_default($settings)?:$default,'page');
   echo '</details>';
  }
 }
 ff_save_button();echo '</form>';
}

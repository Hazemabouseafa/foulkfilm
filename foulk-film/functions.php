<?php
defined('ABSPATH')||exit;
require_once __DIR__.'/display.php';
require_once __DIR__.'/routes.php';
require_once __DIR__.'/analytics.php';
require_once __DIR__.'/presentation.php';
function ff_read($name){return file_get_contents(__DIR__.'/'.$name);}
function ff_schema(){static $s; return $s??=json_decode(ff_read('data.json'),true);}
function ff_site(){
 $v=array_replace(ff_schema()['values'],get_option('foulk_site',[]));
 if(!isset($v['worldCountries'])){
  $names=[];
  foreach(range(51,63) as $i)$names[]=$v['B'.$i]??'';
  $v['worldCountries']=implode("
",array_unique(array_filter($names)));
 }
 return $v;
}
function ff_courses(){
 $courses=get_option('foulk_courses',['masterclass'=>[]]);
 $site=ff_site();
 // Snapshot the old shared schedule before either editor saves its own changes.
 foreach($courses as &$row){
  $v=array_replace($site,$row);
  $row+=['guideDemo'=>$v['demo'],'guideProjectLegend'=>$v['M22'],
   'guideProjectFrom'=>$v['from'],'guideProjectTo'=>$v['to'],
   'projectFrom'=>$v['from'],'projectTo'=>$v['to']];
 }
 unset($row);
 return $courses;
}
function ff_reviews(){return get_option('foulk_reviews',json_decode(ff_read('reviews.json'),true));}
add_action('after_setup_theme',function(){
 if(get_option('ff_drive_v48'))return;
 $old=json_decode(ff_read('previous.json'),true);
 $upgrade=function($row)use($old){
  foreach($old as $key=>$value)if(isset($row[$key])&&$row[$key]===$value)unset($row[$key]);
  return $row;
 };
 $site=get_option('foulk_site',[]);$courses=ff_courses();
 if($site)update_option('foulk_site',$upgrade($site));
 if(isset($courses['masterclass'])){$courses['masterclass']=$upgrade($courses['masterclass']);update_option('foulk_courses',$courses);}
 update_option('ff_drive_v48',1);
});
// Preserve closed registration on upgrades, then use only the selected mode and dates.
add_action('after_setup_theme',function(){
 if(get_option('ff_registration_modes_v1'))return;
 $courses=ff_courses();
 $site=ff_site();
 $changed=false;
 foreach($courses as $id=>$course){
  $v=array_replace($site,$course);
  if(($v['taken']??4)>=($v['total']??10)&&$v['mode']!=='closed'){
   $courses[$id]['mode']='closed';
   $changed=true;
  }
 }
 if(!$changed||update_option('foulk_courses',$courses))update_option('ff_registration_modes_v1',1);
},11);
function ff_at($t){return new DateTimeImmutable($t,new DateTimeZone('Africa/Cairo'));}
function ff_open($v){
 if($v['mode']==='auto')return time()>=ff_at($v['start'])->getTimestamp()&&time()<ff_at($v['deadline'])->getTimestamp();
 return $v['mode']==='open';
}
function ff_lines($v){return array_values(array_filter(array_map('trim',explode("\n",$v)),'strlen'));}
function ff_json($v){return wp_json_encode($v,JSON_UNESCAPED_UNICODE|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT);}
function ff_text($s,$v){
 return preg_replace_callback('/\{\{(\w+)\}\}/',fn($m)=>esc_attr($v[$m[1]]??''),$s);
}
function ff_config($v,$guide=false){
 $slot=function($d,$from,$to){return ['date'=>$d,'start'=>ff_at("$d $from")->format('c'),'end'=>ff_at("$d $to")->format('c')];};
 $date=$guide?$v['guideDemo']:$v['demo'];
 $show=$slot($date,$v[$guide?'guideProjectFrom':'projectFrom'],$v[$guide?'guideProjectTo':'projectTo']);
 if(!$guide)$show['title']=$v['projectTitle'];
 $ss=[];foreach(ff_lines($v['sessions']) as $i=>$d)$ss[]=$slot($d,$v['from'],$v['to'])+['num'=>$i+1];
 return ['cohort'=>$v['cohort'],'open'=>ff_open($v),'auto'=>$v['mode']==='auto','deadline'=>ff_at($v['deadline'])->format('c'),'home'=>home_url('/'),'whatsapp'=>$v['wa'],'prices'=>['eg'=>['value'=>$v['eg'],'note'=>$v['egNote'],'url'=>$v['egUrl']],'intl'=>['value'=>$v['usd'],'note'=>$v['intlNote'],'url'=>$v['intlUrl']]],'sessions'=>$ss,'show'=>$show,'demo'=>$date];
}
function ff_first_paint(){
 ?>
 <script>
 if(performance.getEntriesByType('navigation')[0]?.type==='reload'){
   if(location.hash)history.replaceState(history.state,'',location.pathname+location.search);
   const restore=history.scrollRestoration;
   history.scrollRestoration='manual';
   addEventListener('pageshow',()=>{
     scrollTo({top:0,left:0,behavior:'instant'});
     requestAnimationFrame(()=>{history.scrollRestoration=restore});
   },{once:true});
 }
 </script>
 <?php
 foreach([400,700] as $weight){
  $font=get_theme_file_uri("fonts/ibm-plex-sans-arabic-arabic-$weight-normal.woff2");
  echo '<link rel="preload" as="font" type="font/woff2" crossorigin href="'.esc_url($font).'">';
 }
}
function ff_teacher_photo($v){
 $url=trim($v['photo']??'');
 if(!$url){
  return trim($v['teacher']??'')==='علي حجازي'?get_theme_file_uri('ali-hegazy-clean.webp'):'';
 }
 // A pasted WordPress thumbnail URL may refer to a larger attachment.
 $original=preg_replace('~-\d+x\d+(?=\.[a-z0-9]+$)~i','',$url);
 if($original!==$url){
  $id=attachment_url_to_postid($original);
  if($id)return wp_get_attachment_image_url($id,'full')?:$url;
 }
 return $url;
}
function ff_render(){
 $v=ff_site();$courses=ff_courses();$route=get_query_var('ff_document');$guide=$route==='guide'||isset($_GET['foulk_guide']);$key=$route?'masterclass':sanitize_key($_GET['foulk_guide']??$_GET['foulk_course']??'');
 if($route&&get_query_var('ff_key'))$key=get_query_var('ff_key');
 $detail=isset($courses[$key]);$open=[];
 foreach($courses as $id=>$c){$course=array_replace($v,$c);if(ff_open($course))$open[$id]=ff_display($course);}
 $v=ff_display($detail?array_replace($v,$courses[$key]):$v);
 $tpl=$detail?($guide?'G':'M'):($open&&$v['layout']==='A'?'A':'B');
 $s=str_replace('{{site_footer}}',ff_read('footer.tpl'),ff_read($tpl.'.tpl'));$v['home']=home_url('/');$v['open']=$open?'true':'false';
 ff_analytics_client($detail?($guide?'guide':$key):'home',$detail&&ff_open($v));
 if($detail)$s=str_replace('{{classHeader}}',ff_read('class-header.tpl'),$s);
 $logo=$v['logo']?:get_theme_file_uri('foulk.svg');

 $s=str_replace('{{brand_image}}','<img class="ff-brand-image" alt="" style="display:block;width:100%;height:100%;object-fit:contain;pointer-events:none" src="'.esc_url($logo).'">',$s);
 wp_enqueue_style('ff-plex',get_theme_file_uri('fonts/plex.css'),[],'2.3.0');
 wp_enqueue_style('ff-motion',get_theme_file_uri('motion.css'),['ff-plex'],'2.6.4');
 if(!$detail)wp_enqueue_script('ff-gsap',get_theme_file_uri('gsap.js'),[],'3.13.0',['in_footer'=>true,'strategy'=>'defer']);
 wp_enqueue_script('ff-scroll',get_theme_file_uri('reveal.js'),$detail?[]:['ff-gsap'],'2.3.0',['in_footer'=>true,'strategy'=>'defer']);
 if($detail){
  if(!ff_open($v)){
   $v['book']=$v['join'];$v['cohortLabel']=$v['closedLabel'];
   if(!$guide)$s=str_replace('</head>','<style>#ffBuy .cd-title,#ffBuy .cd-grid,#ffBuy .buy-meta{display:none}</style></head>',$s);
  }
  if(!$guide){
   $photo=ff_teacher_photo($v);
   $s=preg_replace_callback('~\{\{photo\}\}(.*?)\{\{endphoto\}\}~s',fn($m)=>$photo?esc_url($photo):$m[1],$s);
  }
  $axes='';foreach(ff_lines($v['axes']) as $t)$axes.='<li>'.esc_html($t).'</li>';
  $faq='';foreach(ff_lines($v['faq']) as $t){[$q,$a]=array_pad(explode('|',$t,2),2,'');$faq.='<details><summary>'.esc_html(trim($q)).'</summary><p>'.esc_html(trim($a)).'</p></details>';}
  $s=str_replace('{{calendarTime}}',ff_read('calendar-time.js'),$s);
  $cfg=ff_config($v,$guide);
  $cfg['cohort']=preg_replace('/^الدورة\s+/u','',$v['cohort']);
  if($guide){
   $lessons=ff_lines($v['lessons']);
   foreach($cfg['sessions'] as $i=>&$slot){
    $topics=array_map('trim',explode('|',$lessons[$i]??''));
    $slot['title']=esc_html(array_shift($topics)?:'المحاضرة '.($i+1));
    $slot['topics']=array_map('esc_html',$topics);
   }unset($slot);
   $cfg['show']+=['title'=>esc_html($v['extraTitle']),'topics'=>[esc_html($v['extraTopic'])]];
   unset($cfg['prices']);
  }
  $s=strtr($s,['{{axes}}'=>$axes,'{{faq}}'=>$faq,'{{cfg}}'=>ff_json($cfg)]);
 }else{
  $s=preg_replace_callback('~\{\{cards\}\}(.*?)\{\{endcards\}\}~s',function($m)use($open){
   $html='';
   foreach($open as $id=>$c){
    $c['detail']=ff_program_url($id);
    $card=$m[1];
    if(!empty($c['website'])){
     $card=str_replace('<span>{{teacher}}</span>','<a class="ff-teacher-link" href="{{website}}" target="_blank" rel="noopener noreferrer">{{teacher}}</a>',$card);
    }
    $html.=($html?'<div style="height:24px"></div>':'').ff_text($card,$c);
   }
   return $html;
  },$s);
  foreach(['msg1','msg2','msg3'] as $k)$s=str_replace('{{'.$k.'}}',ff_json($v[$k]),$s);
  $s=preg_replace_callback('~\{\{worldTags\}\}(.*?)\{\{endWorldTags\}\}~s',function($m)use($v){
   $tags='';
   foreach(ff_lines($v['worldCountries']) as $country)$tags.=str_replace('{{countryName}}',esc_html($country),$m[1]);
   return $tags;
  },$s);
  if(trim($v['countryHint']??'')==='')$v['countryHint']=$v['B30'];
  if(trim($v['cityLabel'])==='')$v['cityLabel']=ff_schema()['values']['cityLabel'];
  if(trim($v['cityPlaceholder'])==='')$v['cityPlaceholder']=$v['cityLabel'];
  $s=str_replace('{{review_script}}',ff_read('reviews.tpl'),$s);
  $reviews=ff_reviews();foreach($reviews as $i=>&$r){$r['num']=$i+1;$r['total']=count($reviews);}unset($r);
  $s=strtr($s,['{{reviews}}'=>ff_json($reviews),'{{endpoint}}'=>ff_json(rest_url('foulk/v1/waitlist')),'{{subtitle}}'=>ff_json($open?$v['available']:$v['none']),'{{countries}}'=>ff_json(ff_lines($v['countries']))]);
 }
 $s=ff_presentation(ff_text($s,$v),$v,$detail?$key:'home',$guide);
 add_action('wp_head','ff_first_paint',0);
 ob_start();wp_head();$head=ob_get_clean();
 ob_start();wp_footer();$foot=ob_get_clean();
 echo str_replace(['</head>','</body>'],[$head.'</head>',$foot.'</body>'],$s);
}
add_filter('show_admin_bar','__return_false');
add_action('after_setup_theme',function(){remove_action('wp_head','wp_generator');remove_action('wp_head','print_emoji_detection_script',7);});
add_action('template_redirect',function(){
 if(get_query_var('ff_document')||isset($_GET['foulk_course'])||isset($_GET['foulk_guide'])||is_front_page()){
 nocache_headers();remove_action('wp_head','rel_canonical');
 add_action('wp_enqueue_scripts',function(){foreach(['wp-block-library','global-styles','classic-theme-styles'] as $k)wp_dequeue_style($k);},999);
 }
},1);
add_action('init',function(){register_post_type('ff_interest',['public'=>false,'show_ui'=>false,'supports'=>['title']]);});
add_action('rest_api_init',function(){
 register_rest_route('foulk/v1','/waitlist',['methods'=>'POST','permission_callback'=>'__return_true','callback'=>function($req){
 $d=$req->get_json_params();if(!is_array($d))return new WP_Error('invalid','Invalid data',['status'=>400]);
 foreach(['name','country','whatsapp'] as $k){if(!is_string($d[$k]??null)||!trim($d[$k])||strlen($d[$k])>240)return new WP_Error('invalid','Invalid field',['status'=>400]);$fields[$k]=sanitize_text_field($d[$k]);}
 $email=is_string($d['email']??null)?trim($d['email']):'';
 if(strlen($email)>240||!is_email($email)||!filter_var($email,FILTER_VALIDATE_EMAIL)||!preg_match('/\.[a-z]{2,63}$/iD',$email))
  return new WP_Error('invalid_email','راجع البريد الإلكتروني واكتبه بصيغة صحيحة مثل name@example.com',['status'=>400]);
 $fields['email']=$email;
 if(!preg_match('/^[+0-9٠-٩۰-۹() \-]{7,32}$/u',$fields['whatsapp']))return new WP_Error('invalid','Invalid contact',['status'=>400]);
 $city=is_string($d['city']??null)?sanitize_text_field($d['city']):'';
 if($city===''||!preg_match('/^.{1,100}$/usD',$city))return new WP_Error('invalid_city','اكتب مدينة الإقامة.',['status'=>400]);
 $fields['city']=$city;
 $note=$d['note']??'';
 if(!is_string($note)||strlen($note)>2000)return new WP_Error('invalid','Invalid field',['status'=>400]);
 $fields['note']=sanitize_textarea_field($note);
 $key='ff_limit_'.wp_hash($_SERVER['REMOTE_ADDR']??'');$count=(int)get_transient($key);if($count>=12)return new WP_Error('limit','Retry later',['status'=>429]);
 set_transient($key,$count+1,60);
 $fields['cohort']=array_replace(ff_site(),ff_courses()['masterclass'])['cohort'];
 $hash=wp_hash(strtolower($fields['email']));if(!get_posts(['post_type'=>'ff_interest','post_status'=>'private','meta_key'=>'_ff_hash','meta_value'=>$hash,'numberposts'=>1])){
 $id=wp_insert_post(['post_type'=>'ff_interest','post_status'=>'private','post_title'=>'Foulk','meta_input'=>['_ff_hash'=>$hash,'_ff_data'=>$fields]],true);
 if(is_wp_error($id))return new WP_Error('failed','Save failed',['status'=>500]);}
 return ['success'=>true];
 }]);
});
if(is_admin())require __DIR__.'/admin.php';

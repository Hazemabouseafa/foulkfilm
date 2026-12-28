<?php
defined('ABSPATH')||exit;
function ff_staff(){
 return current_user_can('manage_options')||current_user_can('ff_content')||current_user_can('ff_registration');
}
add_action('init',function(){
 foreach(['ff_content'=>'محرر فُلك','ff_registration'=>'مسؤول التسجيل'] as $role=>$label){
  if(!get_role($role))add_role($role,$label,['read'=>true,$role=>true]);
 }
});
function ff_paths(){return get_option('ff_paths',[]);}
function ff_path($id,$guide=false){
 $p=ff_paths()[$id]??[];
 return $guide?($p['guide']??''):($p['slug']??'');
}
function ff_share_default($settings){
 return ($settings['share_image']??'')?:($settings['pages']['home']['image']??'');
}
function ff_meta_defaults($page,$v){
 $brand=trim($v['brandName']??'')?:'فُلك فيلم';
 $home=$page==='home';
 $program=$page==='masterclass'?'ماستر كلاس صناعة الأفلام الوثائقية':($v['courseName']??'');
 $heading=str_starts_with($page,'guide_')?'دليل المشاركين':$program;
 return [
  'title'=>$home?$brand.' | رحلة لتطوير مهارات صناع الأفلام':($heading?$heading.' | '.$brand:$brand),
  'description'=>$home?'مساحة للتعلّم والتطوير، تساعد صناع الأفلام على صقل أدواتهم الفنية، واستكشاف أساليب جديدة للتعبير عن أفكارهم وحكاياتهم من خلال الأفلام.':''
 ];
}
function ff_saved_meta($settings,$page){
 $row=$settings['pages'][$page]??[];
 // Carry legacy page titles over to sharing unless a specific sharing title exists.
 if(isset($row['meta_title'])){
  $brand=trim(ff_site()['brandName']??'')?:'فُلك فيلم';
  $old=trim($row['meta_title']);
  if(empty($row['title'])||$row['title']===$brand)$row['title']=$old===$brand?'':$old;
  unset($row['meta_title']);
 }
 return $row;
}
function ff_presentation($html,$v,$key,$guide){
 $settings=get_option('ff_settings',[]);
 if(!empty($settings['maintenance'])&&!ff_staff()){
  status_header(503);nocache_headers();header('Retry-After: 3600');
  echo '<!doctype html><html dir="rtl" lang="ar"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>فُلك فيلم</title><body style="background:#fafaf8;display:grid;place-content:center;text-align:center;height:92vh;font:18px/2 sans-serif"><div><img width="76" alt="فلك فيلم" src="'.esc_url(get_theme_file_uri('foulk.svg')).'"><h1>نعود قريبًا</h1><p>'.esc_html($settings['message']?:'نعمل على تحديث الموقع.').'</p></div></body></html>';exit;
 }
 $page=$guide?'guide_'.$key:$key;
 $seo=array_replace(ff_meta_defaults($page,$v),array_filter(ff_saved_meta($settings,$page),fn($value)=>$value!==''));
 $brand=trim(ff_site()['brandName']??'')?:'فُلك فيلم';
 $html=preg_replace_callback('~<title>.*?</title>~s',fn()=>'<title>'.esc_html($brand).'</title>',$html,1);
 $url=$key==='home'?home_url('/'):ff_program_url($key,$guide);
 $custom=($seo['image']??'')?:ff_share_default($settings);
 $image=$custom?:get_theme_file_uri('foulk-share.png');
 $icon=($settings['favicon']??'')?:get_theme_file_uri('foulk.svg');
 remove_action('wp_head','wp_site_icon',99);
 $meta='<link rel="icon" href="'.esc_url($icon).'">';
 if(!empty($settings['favicon']))$meta.='<link rel="apple-touch-icon" href="'.esc_url($icon).'">';
 $og=['site_name'=>$brand,'type'=>'website','url'=>$url,'title'=>($seo['title']??'')?:$brand,
      'description'=>$seo['description']??'','image'=>$image,'image:alt'=>$brand];
 if(str_starts_with($image,'https://'))$og['image:secure_url']=$image;
 if(!$custom)$og+=['image:width'=>1200,'image:height'=>630,'image:type'=>'image/png'];
 foreach($og as $name=>$value)if($value!=='')$meta.='<meta property="og:'.$name.'" content="'.esc_attr($value).'">';
 if($og['description']!==''){
  $meta.='<meta name="description" content="'.esc_attr($og['description']).'">';
  $meta.='<meta name="twitter:description" content="'.esc_attr($og['description']).'">';
 }
 $meta.='<meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="'.esc_attr($og['title']).'"><meta name="twitter:image" content="'.esc_url($image).'">';
 // Put social metadata ahead of the large inline styles on all page types.
 $html=preg_replace_callback('~</title>~i',fn($m)=>$m[0].$meta,$html,1,$inserted);
 if($inserted)$meta='';
 $preview=isset($_GET['ff_preview'])&&ff_staff();
 $theme=get_option('ff_design',[]);
 $options=$key==='home'?[]:(ff_courses()[$key]['options']??[]);
 if($theme||$preview||$options){
  $config=['theme'=>$theme,'options'=>$options,'preview'=>$preview];
  $meta.='<script>window.ffStyle='.ff_json($config).'</script><script defer src="'.esc_url(get_theme_file_uri('appearance.js')).'?v=2.4.2"></script>';
 }
 return $meta?str_replace('</head>',$meta.'</head>',$html):$html;
}

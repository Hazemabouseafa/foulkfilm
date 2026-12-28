<?php
defined('ABSPATH')||exit;

function ff_home_url(){
 return home_url('/'.(ff_paths()['_home']??''));
}
function ff_course_paths($id,$pair,$course){
 $slug=$pair['slug']??'';
 $guide=$pair['guide']??'';
 if($id==='masterclass'){
  $slug=$slug?:'docclass';
  $number=trim(preg_replace('/^الدورة\s*/u','',$course['cohort']??ff_site()['cohort']));
  $number=strtr($number,array_combine(preg_split('//u','٠١٢٣٤٥٦٧٨٩',-1,PREG_SPLIT_NO_EMPTY),range(0,9)));
  $guide=$guide?:$slug.'-'.sanitize_title($number);
 }
 return ['slug'=>$slug,'guide'=>$guide];
}
function ff_route_map($paths,$courses){
 $map=['home'=>$paths['_home']??''];
 foreach($courses as $id=>$course){
  foreach(ff_course_paths($id,$paths[$id]??[],$course) as $type=>$slug)$map[$id.':'.$type]=$slug;
 }
 return array_filter($map,'strlen');
}
function ff_program_url($id,$guide=false){
 $pair=ff_course_paths($id,ff_paths()[$id]??[],ff_courses()[$id]??[]);
 if($slug=$pair[$guide?'guide':'slug'])return home_url('/'.$slug);
 return add_query_arg($guide?'foulk_guide':'foulk_course',$id,home_url('/'));
}
function ff_request_path(){
 $uri=wp_parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
 $base=trailingslashit(wp_parse_url(home_url('/'),PHP_URL_PATH));
 return is_string($uri)&&str_starts_with($uri,$base)?trim(substr($uri,strlen($base)),'/'):null;
}
add_action('parse_request',function($wp){
 $path=ff_request_path();
 if($path===null||$path===''||str_contains($path,'/'))return;
 $paths=ff_paths();$courses=ff_courses();
 $owner=array_search($path,ff_route_map($paths,$courses),true);
 if($owner===false){
  $alias=$paths['_aliases'][$path]??[];
  $owner=$alias['owner']??($path==='docclass'?'masterclass:slug':'');
  if(isset($alias['cohort'])){
   $id=explode(':',$owner)[0];
   if($alias['cohort']!==($courses[$id]['cohort']??ff_site()['cohort']))$owner='';
  }
 }
 if($owner==='home'){$wp->query_vars=['ff_document'=>'home'];return;}
 if($owner){
  [$id,$type]=explode(':',$owner);
  if(isset($courses[$id])){
   $wp->query_vars=['ff_document'=>$type==='guide'?'guide':'course','ff_key'=>$id];return;
  }
 }
 if(preg_match('/^docclass-[0-9]+$/D',$path)||isset($paths['_aliases'][$path]))$wp->query_vars=['error'=>'404','ff_document'=>'missing'];
});

add_action('template_redirect',function(){
 $route=get_query_var('ff_document');
 if($route==='missing'){
  status_header(404);nocache_headers();
  wp_die('دليل هذه الدورة غير متاح.','فُلك فيلم',['response'=>404,'link_url'=>ff_home_url(),'link_text'=>'العودة إلى الرئيسية']);
 }
 $legacy=$_GET['foulk_guide']??$_GET['foulk_course']??null;
 if(!$route&&$legacy===null&&ff_request_path()===''&&is_front_page()&&!empty(ff_paths()['_home']))$route='home';
 if(!$route&&(!is_string($legacy)||!isset(ff_courses()[$legacy])))return;
 $guide=$route?$route==='guide':isset($_GET['foulk_guide']);
 $url=$route==='home'?ff_home_url():ff_program_url(get_query_var('ff_key')?:$legacy,$guide);
 $path=wp_parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
 $target=wp_parse_url($url,PHP_URL_PATH);
 $queryRoute=wp_parse_url($url,PHP_URL_QUERY);
 if($path!==$target||($legacy!==null&&!$queryRoute)){
  $extra=array_diff_key(wp_unslash($_GET),array_flip(['foulk_guide','foulk_course']));
  nocache_headers();
  wp_safe_redirect($extra?add_query_arg($extra,$url):$url,302);
  exit;
 }
 remove_action('template_redirect','redirect_canonical');
 remove_action('wp_head','rel_canonical');
 add_action('wp_head',static function()use($url){echo '<link rel="canonical" href="'.esc_url($url).'">';});
},0);


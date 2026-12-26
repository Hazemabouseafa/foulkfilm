<?php
defined('ABSPATH')||exit;

function ff_doc_path($guide=false){
 $slug=ff_path('masterclass')?:'docclass';
 if(!$guide)return $slug;
 if(ff_path('masterclass',true))return ff_path('masterclass',true);
 $v=array_replace(ff_site(),ff_courses()['masterclass']??[]);
 $number=trim(preg_replace('/^الدورة\s*/u','',$v['cohort']));
 $number=strtr($number,array_combine(preg_split('//u','٠١٢٣٤٥٦٧٨٩',-1,PREG_SPLIT_NO_EMPTY),range(0,9)));
 return $slug.'-'.sanitize_title($number);
}

function ff_program_url($id,$guide=false){
 if($id==='masterclass')return home_url('/'.ff_doc_path($guide));
 if($slug=ff_path($id,$guide))return home_url('/'.$slug);
 return add_query_arg($guide?'foulk_guide':'foulk_course',$id,home_url('/'));
}

// Resolve both paths without storing a cohort number in the rewrite cache.
add_action('parse_request',function($wp){
 $uri=wp_parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
 $base=trailingslashit(wp_parse_url(home_url('/'),PHP_URL_PATH));
 if(!is_string($uri)||!str_starts_with($uri,$base))return;
 $path=trim(substr($uri,strlen($base)),'/');
 if(!$path)return;
 foreach(ff_paths() as $id=>$pair){
  if($id==='masterclass'||!isset(ff_courses()[$id]))continue;
  foreach(['slug','guide'] as $field)if($path===($pair[$field]??'')){
   $wp->query_vars=['ff_document'=>$field==='guide'?'guide':'course','ff_key'=>$id];return;
  }
 }
 if(in_array($path,[ff_doc_path(),ff_doc_path(true)],true)){
  $wp->query_vars=['ff_document'=>$path===ff_doc_path()?'course':'guide'];return;
 }
 if($path!=='docclass'&&!str_starts_with($path,'docclass-'))return;
 $guide=$path!=='docclass';
 if($guide&&rawurldecode($path)!==rawurldecode(ff_doc_path(true))){
  if(preg_match('/^docclass-[0-9]+$/D',$path)){
   $wp->query_vars=['error'=>'404','ff_document'=>'missing'];
  }
  return;
 }
 $wp->query_vars=['ff_document'=>$guide?'guide':'course'];
});

add_action('template_redirect',function(){
 $route=get_query_var('ff_document');
 if($route==='missing'){
  status_header(404);nocache_headers();
  wp_die('دليل هذه الدورة غير متاح.','فُلك فيلم',['response'=>404,'link_url'=>home_url('/'),'link_text'=>'العودة إلى الرئيسية']);
 }
 $legacy=$_GET['foulk_guide']??$_GET['foulk_course']??null;
 if(!$route&&$legacy!=='masterclass')return;
 $guide=$route?$route==='guide':isset($_GET['foulk_guide']);
 $url=ff_program_url(get_query_var('ff_key')?:'masterclass',$guide);
 $path=wp_parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
 if(!$route||isset($_GET['foulk_course'])||isset($_GET['foulk_guide'])||str_ends_with($path,'/')){
  $extra=array_diff_key(wp_unslash($_GET),array_flip(['foulk_guide','foulk_course']));
  nocache_headers();
  wp_safe_redirect($extra?add_query_arg($extra,$url):$url,$guide?302:301);
  exit;
 }
 remove_action('template_redirect','redirect_canonical');
 remove_action('wp_head','rel_canonical');
 add_action('wp_head',static function()use($url){echo '<link rel="canonical" href="'.esc_url($url).'">';});
},0);


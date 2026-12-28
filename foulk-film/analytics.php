<?php
defined('ABSPATH')||exit;
function ff_events_table(){
 global $wpdb;
 $table=$wpdb->prefix.'foulk_events';
 if((int)get_option('ff_events_schema')>=3)return $table;
 if(!get_option('ff_events_schema')){
  $charset=$wpdb->get_charset_collate();
  $wpdb->query("CREATE TABLE IF NOT EXISTS $table (
   id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
   event_day date NOT NULL,
   visitor varchar(64) NOT NULL,
   page_key varchar(64) NOT NULL,
   action_key varchar(32) NOT NULL,
   PRIMARY KEY (id),
   KEY event_day (event_day),
   KEY visitor (visitor)
  ) $charset");
  if($wpdb->last_error)return $table;
 }
 if(!$wpdb->get_var("SHOW COLUMNS FROM $table LIKE 'location'")){
  $wpdb->query("ALTER TABLE $table ADD COLUMN location varchar(190) NOT NULL DEFAULT ''");
  if($wpdb->last_error)return $table;
 }
 foreach(['ref_host','device','browser','target'] as $field){
  if(!$wpdb->get_var("SHOW COLUMNS FROM $table LIKE '$field'")){
   $wpdb->query("ALTER TABLE $table ADD COLUMN $field varchar(190) NOT NULL DEFAULT ''");
   if($wpdb->last_error)return $table;
  }
 }
 update_option('ff_events_schema',3);

 return $table;
}
function ff_event_location($zone){
 // Prefer country/city headers from the edge. Never store the visitor's IP.
 $code=strtoupper((string)($_SERVER['HTTP_CF_IPCOUNTRY']??''));
 if(preg_match('/^[A-Z]{2}$/D',$code)&&$code!=='XX'){
  $city=sanitize_text_field(rawurldecode($_SERVER['HTTP_CF_IPCITY']??''));
  return $code.'|'.(strlen($city)<130?str_replace('|','',$city):'').'|edge';
 }
 if(!is_string($zone)||!in_array($zone,timezone_identifiers_list(DateTimeZone::ALL_WITH_BC),true))return '';
 try{$info=(new DateTimeZone($zone))->getLocation();}catch(Exception $e){return '';}
 $country=$info['country_code']??'';
 return preg_match('/^[A-Z]{2}$/D',$country)?$country.'||zone':'';
}
function ff_analytics_client($page,$open){
 if(ff_staff())return;
 $links=[];
 if($page==='home')foreach(ff_courses() as $id=>$course){
  if(ff_open(array_replace(ff_site(),$course)))$links[$id]=ff_program_url($id);
 }
 $config=['endpoint'=>rest_url('foulk/v1/event'),'page'=>$page,'open'=>$open,'links'=>$links,'nonce'=>wp_create_nonce('wp_rest')];
 wp_enqueue_script('ff-analytics',get_theme_file_uri('analytics.js'),[],'2.6.0',['in_footer'=>true,'strategy'=>'defer']);
 wp_add_inline_script('ff-analytics','window.ffAnalytics='.ff_json($config).';','before');
}
add_action('rest_api_init',function(){
 register_rest_route('foulk/v1','/event',[
  'methods'=>'POST',
  'permission_callback'=>static function($request){
   return !ff_staff() && wp_verify_nonce((string)$request->get_param('_wpnonce'),'wp_rest')!==false;
  },
  'callback'=>static function($request){
   global $wpdb;
   $page=$request['page'];$event=$request['event'];$visitor=$request['visitor'];
   if(!is_string($visitor)||!preg_match('/^[a-f0-9]{32}$/D',$visitor)||!is_string($page)||!is_string($event))return new WP_Error('bad_event','Invalid event',['status'=>400]);
   $allowed=['view'];
   if($page==='home')$allowed=array_merge($allowed,['details']);
   elseif(isset(ff_courses()[$page]))$allowed=array_merge($allowed,['book','dock','pay_eg','pay_intl','out_whatsapp','wait_book','wait_dock','jump']);
   elseif($page!=='guide')$allowed=[];
   if(!in_array($event,$allowed,true))return new WP_Error('invalid_action','Invalid action',['status'=>400]);
   $hash=hash_hmac('sha256',$visitor,wp_salt('auth'));
   $table=ff_events_table();
   $day=wp_date('Y-m-d');
   $row=['visitor'=>$hash,'event_day'=>$day,'page_key'=>$page,'action_key'=>$event];
   if($event==='view'){
    $row['location']=ff_event_location($request['zone']);
    $row['ref_host']=substr(sanitize_text_field(wp_parse_url(is_string($request['ref'])?$request['ref']:'',PHP_URL_HOST)?:''),0,180);
    $ua=$_SERVER['HTTP_USER_AGENT']??'';
    $row['browser']=match(true){
     (bool)preg_match('/Edg/i',$ua)=>'Edge',(bool)preg_match('/Firefox|FxiOS/i',$ua)=>'Firefox',
     (bool)preg_match('/Chrome|CriOS/i',$ua)=>'Chrome',str_contains($ua,'Safari')=>'Safari',default=>'آخر'};
    $row['device']=preg_match('/iPad|Tablet|Android(?!.*Mobile)/i',$ua)?'جهاز لوحي':(wp_is_mobile()?'هاتف':'كمبيوتر');
   }
   if($event==='details')$row['target']=is_string($request['target'])&&isset(ff_courses()[$request['target']])?$request['target']:'masterclass';

   $ok=$wpdb->insert($table,$row);
   if(!$ok)return new WP_Error('unavailable','Storage unavailable',['status'=>503]);
   return new WP_REST_Response(null,204);
  }
 ]);
});

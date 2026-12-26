<?php
defined('ABSPATH')||exit;
function ff_events_table(){
 global $wpdb;
 $table=$wpdb->prefix.'foulk_events';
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
  if(!$wpdb->last_error)update_option('ff_events_schema',1);
 }
 return $table;
}
function ff_analytics_client($page,$open){
 if(current_user_can('manage_options'))return;
 $config=['endpoint'=>rest_url('foulk/v1/event'),'page'=>$page,'open'=>$open,'master'=>ff_program_url('masterclass'),'nonce'=>wp_create_nonce('wp_rest')];
 wp_enqueue_script('ff-analytics',get_theme_file_uri('analytics.js'),[],'1.13.0',true);
 wp_add_inline_script('ff-analytics','window.ffAnalytics='.ff_json($config).';','before');
}
add_action('rest_api_init',function(){
 register_rest_route('foulk/v1','/event',[
  'methods'=>'POST',
  'permission_callback'=>static function($request){
   return !current_user_can('manage_options') && wp_verify_nonce((string)$request->get_param('_wpnonce'),'wp_rest')!==false;
  },
  'callback'=>static function($request){
   global $wpdb;
   $page=$request['page'];$event=$request['event'];$visitor=$request['visitor'];
   if(!is_string($visitor)||!preg_match('/^[a-f0-9]{32}$/D',$visitor)||!is_string($page)||!is_string($event))return new WP_Error('bad_event','Invalid event',['status'=>400]);
   $allowed=['view'];
   if($page==='home')$allowed=array_merge($allowed,['details','wait_submit']);
   elseif(isset(ff_courses()[$page]))$allowed=array_merge($allowed,['book','dock','form_eg','form_intl','wait_book','wait_dock','jump']);
   elseif($page!=='guide')$allowed=[];
   if(!in_array($event,$allowed,true))return new WP_Error('invalid_action','Invalid action',['status'=>400]);
   $hash=hash_hmac('sha256',$visitor,wp_salt('auth'));
   $table=ff_events_table();
   $day=wp_date('Y-m-d');
   $ok=$wpdb->insert($table,['visitor'=>$hash,'event_day'=>$day,'page_key'=>$page,'action_key'=>$event]);
   if(!$ok)return new WP_Error('unavailable','Storage unavailable',['status'=>503]);
   if(get_option('ff_events_cleanup')!==$day){
    $cutoff=current_datetime()->modify('-364 days')->format('Y-m-d');
    $wpdb->query($wpdb->prepare("DELETE FROM $table WHERE event_day < %s",$cutoff));
    update_option('ff_events_cleanup',$day);
   }
   return new WP_REST_Response(null,204);
  }
 ]);
});
function ff_analytics_panel($course){
 if(!current_user_can('manage_options'))return;
 global $wpdb;
 $table=ff_events_table();
 $periods=[1=>'اليوم',7=>'٧ أيام',30=>'٣٠ يومًا',365=>'سنة'];
 $period=absint($_GET['days']??30);
 if(!isset($periods[$period]))$period=30;
 $from=current_datetime()->modify('-'.($period-1).' days')->format('Y-m-d');
 $rows=$wpdb->get_results($wpdb->prepare("SELECT page_key,action_key,COUNT(*) AS hits,COUNT(DISTINCT visitor) AS people FROM $table WHERE event_day >= %s GROUP BY page_key, action_key",$from));
 $by=[];
 foreach($rows as $row)$by[$row->page_key][$row->action_key]=[(int)$row->hits,(int)$row->people];
 $unique=static function($where)use($wpdb,$table,$from){
  return (int)$wpdb->get_var($wpdb->prepare("SELECT COUNT(DISTINCT visitor) FROM $table WHERE event_day >= %s AND $where",$from));
 };
 $site=$unique("action_key='view'");
 $clickers=$unique("page_key='masterclass' AND action_key IN ('book','dock')");
 $mc=$by['masterclass']??[];
 [$views,$visitors]=$mc['view']??[0,0];
 $clicks=($mc['book'][0]??0)+($mc['dock'][0]??0);
 $pageviews=array_sum(array_map(fn($p)=>$p['view'][0]??0,$by));
 $conversion=(int)$wpdb->get_var($wpdb->prepare("SELECT COUNT(DISTINCT v.visitor) FROM $table v WHERE v.event_day >= %s AND v.page_key='masterclass' AND v.action_key='view' AND EXISTS (SELECT 1 FROM $table a WHERE a.visitor=v.visitor AND a.event_day >= %s AND a.page_key='masterclass' AND a.action_key IN ('book','dock'))",$from,$from));
 $rate=$visitors?round(100*$conversion/$visitors,1).'%':'—';
 $metrics=[['زوار الموقع',$site,$pageviews.' مشاهدة لكل الصفحات'],['زوار الماستر كلاس',$visitors,$views.' مشاهدة لصفحة البرنامج'],['ضغطات سجّلوا الآن',$clicks,$clickers.' زائر ضغط على التسجيل'],['نسبة الضغط',$rate,'من زوار الماستر كلاس']];
 $actions=[
  ['home','details','التفاصيل والتسجيل من الرئيسية'],
  ['masterclass','jump','الانتقال لقسم التسجيل'],
  ['masterclass','book','سجّلوا الآن من بداية الصفحة'],
  ['masterclass','dock','سجّلوا الآن من الشريط السفلي'],
  ['masterclass','form_eg','متابعة التسجيل من مصر'],
  ['masterclass','form_intl','متابعة التسجيل من خارج مصر'],
  ['masterclass','wait_book','قائمة الانتظار من بداية الصفحة'],
  ['masterclass','wait_dock','قائمة الانتظار من الشريط السفلي'],
  ['home','wait_submit','ضغطات إرسال نموذج الانتظار']
 ];
 ?>
 <style>
 .ff-report{background:white;margin:22px 0;padding:20px;border-radius:14px;border:1px solid #d8e3dd}
 .ff-report header,.ff-report nav{display:flex;align-items:center;flex-wrap:wrap;gap:6px}
 .ff-report header{justify-content:space-between}
 .ff-report h2{margin:0}.ff-report nav a{font-size:14px;text-decoration:none;color:#125448;padding:5px 11px;border-radius:8px}
 .ff-report nav a[aria-current]{background:#115c49;color:white}
 .ff-metrics{display:grid;grid-template-columns:repeat(4,1fr);margin:18px 0;gap:10px}
 .ff-metrics>div{background:#f3f7f4;padding:15px;border-radius:10px;font-size:14px}
 .ff-metrics b{font-size:29px;display:block;direction:ltr;text-align:right;color:#116c51}
 .ff-report summary{cursor:pointer;font-weight:bold;font-size:15px}
 .ff-report table{width:100%;font-size:14px;border-collapse:collapse;text-align:right;margin:14px 0}
 .ff-report th,.ff-report td{padding:8px;border-bottom:1px solid #dee6e2}.ff-report small{color:#475f56}
 @media(max-width:850px){.ff-metrics{grid-template-columns:repeat(2,1fr)}.ff-report{padding:12px}.ff-metrics>div{padding:10px}}
 </style>
 <section class="ff-report" id="visits">
 <header><h2>زيارات الموقع والتسجيل</h2><nav aria-label="فترة الإحصائيات">
 <?php foreach($periods as $days=>$label):?>
 <a href="<?=esc_url(add_query_arg('days',$days,ff_link('',$course)).'#visits')?>" <?=$period===$days?'aria-current="page"':''?>><?=esc_html($label)?></a>
 <?php endforeach;?></nav></header>
 <div class="ff-metrics"><?php foreach($metrics as [$label,$value,$sub]):?>
 <div><?=esc_html($label)?><b><?=esc_html($value)?></b><small><?=esc_html($sub)?></small></div>
 <?php endforeach;?></div>
 <details><summary>تفاصيل الضغطات حسب الزر</summary>
 <table><thead><tr><th>المصدر</th><th>الضغطات</th><th>الزوار</th></tr></thead><tbody>
 <?php foreach($actions as [$key,$event,$label]):[$hits,$people]=$by[$key][$event]??[0,0];?>
 <tr><td><?=esc_html($label)?></td><td><?=$hits?></td><td><?=$people?></td></tr>
 <?php endforeach;?></tbody></table>
 <small>يُحسب كل متصفح مرة واحدة لكل فترة، وتُستبعد زيارات المدير. الضغطات تشمل التكرار ولا تعني اكتمال الدفع. التوقيت حسب إعدادات ووردبريس.</small></details></section>
 <?php
}

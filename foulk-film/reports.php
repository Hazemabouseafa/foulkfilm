<?php
defined('ABSPATH')||exit;
// Boundaries use the monotonic event ID, so resets never mutate old rows.
function ff_periods($c){return get_option('ff_periods_'.$c,[]);}
function ff_mark_period($c,$reason){
 global $wpdb;
 $table=ff_events_table();
 $id=$wpdb->get_var("SELECT MAX(id) FROM $table");
 if($wpdb->last_error)wp_die('تعذّر قراءة سجل الزيارات.');
 $list=ff_periods($c);
 $last=(int)($list[count($list)-1]['end']??0);
 $query=$wpdb->prepare("SELECT COUNT(DISTINCT CASE WHEN action_key='view' THEN visitor END) visitors,
  SUM(CASE WHEN action_key IN ('book','dock') THEN 1 ELSE 0 END) clicks,
  SUM(CASE WHEN action_key IN ('pay_eg','pay_intl') THEN 1 ELSE 0 END) payment_clicks
  FROM $table WHERE id > %d AND id <= %d AND page_key=%s",$last,(int)$id,$c);
 $summary=$wpdb->get_row($query);
 if(!$summary||$wpdb->last_error)wp_die('تعذّر حفظ ملخص الفترة.');
 $list[]=['end'=>(int)$id,'time'=>current_time('mysql'),'user'=>wp_get_current_user()->display_name,'reason'=>$reason,'cohort'=>array_replace(ff_site(),ff_courses()[$c])['cohort'],'visitors'=>(int)$summary->visitors,'clicks'=>(int)$summary->clicks,'payment_clicks'=>(int)$summary->payment_clicks];
 if(!update_option('ff_periods_'.$c,$list,false))wp_die('تعذّر حفظ الفترة.');
}
function ff_range($c,$compact=false){
 global $wpdb;
 $periods=ff_periods($c);$n=count($periods);
 $p=$compact?$n:($_GET['period']??$n);
 $p=$p==='all'?'all':min(absint($p),$n);
 $sql='1=1';
 if($p!=='all'){
  $sql.=' AND id > '.(int)($periods[$p-1]['end']??0);
  if($p<$n)$sql.=' AND id <= '.(int)$periods[$p]['end'];
 }
 $days=$compact?'30':sanitize_key($_GET['days']??'all');
 $today=current_datetime();$end=$today->format('Y-m-d');
 $start='';$until='';
 if(in_array($days,['1','7','30','365','yesterday'],true)){
  $start=$today->modify('-'.($days==='yesterday'?1:(int)$days-1).' days')->format('Y-m-d');
  $until=$days==='yesterday'?$start:$end;
 }elseif($days==='custom'){
  $start=sanitize_text_field($_GET['from']??'');$until=sanitize_text_field($_GET['to']??'');
  foreach([$start,$until] as $date)if(!preg_match('/^\d{4}-\d{2}-\d{2}$/D',$date)||!strtotime($date)||gmdate('Y-m-d',strtotime($date))!==$date)wp_die('اختر تاريخ بداية ونهاية صحيحين.');
  if($start>$until)wp_die('تاريخ البداية بعد النهاية.');
 }else $days='all';
 if($start)$sql.=$wpdb->prepare(' AND event_day BETWEEN %s AND %s',$start,$until);
 return compact('sql','periods','n','p','days','start','until');
}
function ff_numbers($c,$where){
 global $wpdb;$t=ff_events_table();
 $key=$wpdb->prepare('page_key=%s',$c);
 $target=$wpdb->prepare('target=%s',$c).($c==='masterclass'?" OR target=''":'');
 $visitors=fn($cond)=>(int)$wpdb->get_var("SELECT COUNT(DISTINCT visitor) FROM $t WHERE $where AND $cond");
 $site=$visitors("action_key='view'");
 $home=$visitors("page_key='home' AND action_key='view'");
 $views=$visitors("$key AND action_key='view'");
 $both=function($first,$second)use($wpdb,$where,$t){
  return (int)$wpdb->get_var("SELECT COUNT(*) FROM (SELECT visitor FROM $t WHERE $where GROUP BY visitor HAVING SUM(CASE WHEN $first THEN 1 ELSE 0 END)>0 AND SUM(CASE WHEN $second THEN 1 ELSE 0 END)>0) matched");
 };
 $rate=fn($n,$total)=>$total?round(100*$n/$total,1).'%':'—';
 $clicked=$both("$key AND action_key='view'","$key AND action_key IN ('pay_eg','pay_intl')");
 $transition=$both("page_key='home' AND action_key='view'","action_key='details' AND ($target)");
 $rows=$wpdb->get_results("SELECT action_key,COUNT(*) hits,COUNT(DISTINCT visitor) people FROM $t WHERE $where AND ($key OR (action_key='details' AND ($target)) OR action_key='wait_submit') GROUP BY action_key",OBJECT_K);
 $clicks=(int)($rows['pay_eg']->hits??0)+(int)($rows['pay_intl']->hits??0);
 $metrics=['زوار الموقع'=>$site,'زوار البرنامج'=>$views,'ضغطات رابط الدفع'=>$clicks,'نسبة الضغط على رابط الدفع'=>$rate($clicked,$views),'من الرئيسية للبرنامج'=>$rate($transition,$home)];
 $daily=$wpdb->get_results("SELECT event_day,COUNT(DISTINCT visitor) visitors,COUNT(*) views FROM $t WHERE $where AND action_key='view' GROUP BY event_day ORDER BY event_day");
 $sets=[];
 foreach(['location'=>'الموقع التقريبي','ref_host'=>'مصدر الزيارة','device'=>'الأجهزة','browser'=>'المتصفحات'] as $field=>$label){
  $sets[$label]=[];
  $items=$wpdb->get_results("SELECT $field category, COUNT(DISTINCT visitor) people, COUNT(*) hits FROM $t WHERE $where AND action_key='view' GROUP BY $field ORDER BY people DESC");
  foreach($items as $i){
   $text=$i->category;
   if($field==='location')$text=implode(' · ',array_filter(array_slice(explode('|',$text),0,2)));
   $sets[$label][]=[$text?:($field==='ref_host'?'مباشر أو غير معروف':'غير محدد'),$i->people,$i->hits];
  }
 }
 $groups=[
  'ضغطات روابط الدفع'=>['pay_eg'=>'رابط الدفع من مصر','pay_intl'=>'رابط الدفع من خارج مصر'],
  'التفاعل مع التسجيل'=>['details'=>'تفاصيل البرنامج من الرئيسية','jump'=>'الانتقال للتسجيل','book'=>'فتح التسجيل من الزر الرئيسي','dock'=>'فتح التسجيل من الشريط السفلي','out_whatsapp'=>'الانتقال إلى واتساب'],
  'الوصول إلى نموذج الانتظار'=>['wait_book'=>'من أعلى الصفحة','wait_dock'=>'من الشريط السفلي']
 ];
 foreach(['form_eg'=>'متابعة من مصر','form_intl'=>'متابعة من الخارج','wait_submit'=>'ضغط زر الانتظار'] as $k=>$label){
  if(isset($rows[$k]))$groups['ضغطات سابقة غير مصنفة'][$k]=$label;
 }
 foreach($groups as $group=>$actions)foreach($actions as $k=>$label)$sets[$group][]=[$label,$rows[$k]->people??0,$rows[$k]->hits??0];
 return compact('metrics','sets','daily');
}
function ff_report_download($c){
 check_admin_referer('ff_report');
 $r=ff_range($c);$data=ff_numbers($c,$r['sql']);
 $rows=[['التصنيف','البند','الزوار أو القيمة','المرات','البرنامج','الفترة','التاريخ']];
 $suffix=[array_replace(ff_site(),ff_courses()[$c])['courseName'],$r['p']==='all'?'كل الفترات':'فترة '.($r['p']+1),$r['start']?$r['start'].' / '.$r['until']:'كل التواريخ'];
 foreach($data['metrics'] as $k=>$v)$rows[]=array_merge(['ملخص',$k,$v,''],$suffix);
 foreach($data['daily'] as $day)$rows[]=array_merge(['الزيارات',$day->event_day,$day->visitors,$day->views],$suffix);
 foreach($data['sets'] as $name=>$items)foreach($items as $item)$rows[]=array_merge([$name],$item,$suffix);
 ff_export_excel($rows);
}
function ff_reports($c,$compact=false){
 global $wpdb;
 $r=ff_range($c,$compact);extract($r);
 $data=ff_numbers($c,$sql);
 $active=array_replace(ff_site(),ff_courses()[$c])['cohort'];
 if(!$compact){
 echo '<form class="ff-filter" method="get"><input type="hidden" name="page" value="foulk"><input type="hidden" name="section" value="stats"><input type="hidden" name="course" value="'.esc_attr($c).'"><select name="period" aria-label="سجل الفترات">';
 echo '<option value="'.$n.'" '.selected($p,$n,false).'>الحالية · '.esc_html($active).'</option>';
 foreach(array_reverse($periods,true) as $i=>$row)echo '<option value="'.$i.'" '.selected($p,$i,false).'>'.esc_html($row['cohort'].' · حتى '.$row['time'].' #'.($i+1)).'</option>';
 echo '<option value="all" '.selected($p,'all',false).'>كل الفترات</option></select><select name="days" aria-label="التاريخ">';
 foreach(['all'=>'كل التواريخ',1=>'اليوم','yesterday'=>'أمس',7=>'آخر ٧ أيام',30=>'آخر ٣٠ يومًا',365=>'آخر سنة','custom'=>'فترة مخصصة'] as $id=>$label)echo '<option value="'.$id.'" '.selected($days,$id,false).'>'.$label.'</option>';
 echo '</select><span data-dates><input type="date" aria-label="من" name="from" value="'.esc_attr($start).'"> <input type="date" aria-label="إلى" name="to" value="'.esc_attr($until).'"></span><button class="button button-primary">عرض</button> ';
 echo '<a class="button" href="'.esc_url(wp_nonce_url(add_query_arg(['period'=>$p,'days'=>$days,'from'=>$start,'to'=>$until],ff_link('report',$c)),'ff_report')).'">تنزيل Excel</a></form>';
 }
 echo '<section class="pane ff-data"><div class="ff-line"><h2>'.($compact?'آخر ٣٠ يومًا من الفترة الحالية':'ملخص الفترة').'</h2>';
 if($compact)ff_a('stats',$c,'التقرير الكامل');
 echo '</div><div class="ff-metrics">';
 $metrics=$data['metrics'];
 if($compact)unset($metrics['من الرئيسية للبرنامج']);
 foreach($metrics as $key=>$value)echo '<div>'.esc_html($key).'<strong dir="ltr">'.esc_html($value).'</strong></div>';
 echo '</div>';
 $points=[];foreach($data['daily'] as $d)$points[$d->event_day]=(int)$d->visitors;
 $end=$until?:array_key_last($points);$begin=$start?:array_key_first($points);
 if($points){
  $max=max($points);
  echo '<div class="ff-line"><b>زوار الموقع يوميًا</b><output aria-live="polite">أعلى يوم · '.$max.' زائر</output></div><div class="bars" dir="ltr">';
  $count=(int)((strtotime($end)-strtotime($begin))/86400)+1;$step=max(1,ceil($count/90));
  $peaks=[];
  foreach($points as $date=>$num){
   $slot=(int)floor((strtotime($date)-strtotime($begin))/(86400*$step));
   $peaks[$slot]=max($num,$peaks[$slot]??0);
  }
  for($i=0;$i<$count;$i+=$step){
   $day=gmdate('Y-m-d',strtotime($begin)+$i*86400);$value=$peaks[(int)($i/$step)]??0;
   $tip=$day.' · '.$value.($step>1?' أعلى عدد يومي خلال '.$step.' أيام':' زائر');
   echo '<button type="button" title="'.esc_attr($tip).'" aria-label="'.esc_attr($tip).'" style="--height:'.round(100*$value/$max,2).'%"></button>';
  }
  echo '</div><div class="ff-line" dir="ltr"><small>'.$begin.'</small><small>'.$end.'</small></div>';
 }else echo '<p class="ff-empty">لا توجد زيارات مسجّلة في الفترة المختارة.</p>';
 if($compact){
  $t=ff_events_table();echo '<div class="ff-line">';
  foreach([1=>'اليوم',7=>'آخر ٧ أيام',30=>'آخر ٣٠ يومًا'] as $d=>$label){
   $day=current_datetime()->modify('-'.($d-1).' days')->format('Y-m-d');
   echo '<span>'.$label.' · '.(int)$wpdb->get_var($wpdb->prepare("SELECT COUNT(DISTINCT visitor) FROM $t WHERE $sql AND action_key='view' AND event_day >= %s",$day)).'</span>';
  }
  echo '</div><small>ضغطات رابط الدفع لا تؤكد الدفع. أكثر المواقع زيارة · '.esc_html(implode('، ',array_column(array_slice($data['sets']['الموقع التقريبي'],0,3),0))?:'لا توجد بيانات').'</small></section>';return;
 }
 echo '<small>تُحسب كل ضغطة على رابط الدفع الخارجي بعد الموافقة. النسبة تحسب الزائر مرة واحدة. فتح نافذة التسجيل وواتساب لا يدخلان في هذا العداد. الانتقال يُحسب من زوار الرئيسية الذين ضغطوا رابط البرنامج. الضغط لا يثبت الدفع. الزيارات العامة تشمل الموقع كله ضمن الفترة المختارة.</small></section>';
 foreach($data['sets'] as $name=>$items){
  echo '<details class="pane"><summary>'.$name.'</summary><table><thead><tr><th>التفصيل</th><th>الزوار</th><th>المرات</th></tr></thead><tbody>';
  foreach($items as [$text,$unique,$hits])echo '<tr><td>'.esc_html($text).'</td><td>'.intval($unique).'</td><td>'.intval($hits).'</td></tr>';
  echo '</tbody></table></details>';
 }
 echo '<section class="pane"><h2>سجل الفترات</h2>';
 if(!$periods)echo '<p>لم يتم تصفير العدادات من قبل.</p>';
 foreach(array_reverse($periods,true) as $index=>$row){
  echo '<div class="ff-line"><a href="'.esc_url(add_query_arg('period',$index,ff_link('stats',$c))).'">'.esc_html($row['cohort'].' · '.$row['reason']).'</a>';
  if(isset($row['visitors']))echo '<span>'.intval($row['visitors']).' زائر للبرنامج · '.intval($row['clicks']).' ضغطة تسجيل'.(isset($row['payment_clicks'])?' · '.intval($row['payment_clicks']).' ضغطة على رابط الدفع':'').'</span>';
  echo '<small>'.esc_html($row['user'].' · '.$row['time']).'</small></div>';
 }
 if(ff_access('reset')){
  ff_form('reset',$c,'',false);
  echo '<p>يبدأ العد من الصفر للبرنامج المحدد، وتبقى الفترات السابقة وطلبات الانتظار محفوظة.</p><button class="button" data-confirm="بدء فترة جديدة الآن مع الاحتفاظ بالسجل السابق؟">تصفير العدادات وحفظ الفترة</button></form>';
 }
 echo '</section>';
}

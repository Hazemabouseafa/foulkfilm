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
function ff_audience_pages($c){
 return ['all'=>'كل الموقع','home'=>'الرئيسية',$c=>'صفحة البرنامج','guide'=>'دليل المشاركين'];
}
function ff_numbers($c,$where,$compact=false){
 global $wpdb;$t=ff_events_table();
 $pages=ff_audience_pages($c);
 $scope=$compact?'all':sanitize_key($_GET['audience']??'all');
 if(!isset($pages[$scope]))$scope='all';
 $audience=$where.($scope==='all'?'':$wpdb->prepare(' AND page_key=%s',$scope));
 $key=$wpdb->prepare('page_key=%s',$c);
 $target=$wpdb->prepare('target=%s',$c).($c==='masterclass'?" OR target=''":'');
 $pay="$key AND action_key IN ('pay_eg','pay_intl')";
 $book="$key AND action_key IN ('book','dock')";
 $view="action_key='view'";
 $summary=$wpdb->get_row("SELECT COUNT(DISTINCT CASE WHEN $view THEN visitor END) site_count,
  COUNT(DISTINCT CASE WHEN $view AND page_key='home' THEN visitor END) home_count,
  COUNT(DISTINCT CASE WHEN $view AND $key THEN visitor END) program_count,
  COUNT(DISTINCT CASE WHEN $book THEN visitor END) opened,
  COUNT(DISTINCT CASE WHEN $pay THEN visitor END) payers,
  COUNT(DISTINCT CASE WHEN $key AND action_key IN ('wait_book','wait_dock') THEN visitor END) waiting
  FROM $t WHERE $where");
 $site=(int)$summary->site_count;$home=(int)$summary->home_count;$views=(int)$summary->program_count;
 $matched=$wpdb->get_row("SELECT SUM(saw*paid) clicked,SUM(landed*details) transitioned FROM (
  SELECT visitor, MAX(CASE WHEN $view AND $key THEN 1 ELSE 0 END) saw,
  MAX(CASE WHEN $pay THEN 1 ELSE 0 END) paid,
  MAX(CASE WHEN $view AND page_key='home' THEN 1 ELSE 0 END) landed,
  MAX(CASE WHEN action_key='details' AND ($target) THEN 1 ELSE 0 END) details
  FROM $t WHERE $where GROUP BY visitor) matched");
 $rate=fn($n,$total)=>$total?round(100*$n/$total,1).'%':'—';
 $clicked=(int)$matched->clicked;$transition=(int)$matched->transitioned;
 $rows=$wpdb->get_results("SELECT action_key,COUNT(*) hits,COUNT(DISTINCT visitor) people FROM $t WHERE $where AND ($key OR (action_key='details' AND ($target)) OR action_key='wait_submit') GROUP BY action_key",OBJECT_K);
 $clicks=(int)($rows['pay_eg']->hits??0)+(int)($rows['pay_intl']->hits??0);
 $metrics=['زوار الموقع'=>$site,'زوار البرنامج'=>$views,'فتحوا التسجيل'=>(int)$summary->opened,'ضغطوا للدفع'=>(int)$summary->payers];
 $more=['ضغطات التسجيل'=>(int)($rows['book']->hits??0)+(int)($rows['dock']->hits??0),'ضغطات رابط الدفع'=>$clicks,'نسبة الضغط على رابط الدفع'=>$rate($clicked,$views),'من الرئيسية للبرنامج'=>$rate($transition,$home),'انتقلوا لنموذج الانتظار'=>(int)$summary->waiting];
 $daily=$wpdb->get_results("SELECT event_day,COUNT(DISTINCT CASE WHEN $view THEN visitor END) visitors,
  SUM(CASE WHEN $view THEN 1 ELSE 0 END) views,
  COUNT(DISTINCT CASE WHEN $view AND $key THEN visitor END) program_visitors,
  SUM(CASE WHEN $book THEN 1 ELSE 0 END) registrations,
  SUM(CASE WHEN $pay THEN 1 ELSE 0 END) payments
  FROM $t WHERE $where AND ($view OR ($book) OR ($pay)) GROUP BY event_day ORDER BY event_day");
 $sets=[];
 if(!$compact){
  $names=['home'=>'الرئيسية','guide'=>'دليل المشاركين'];
  foreach(ff_courses() as $id=>$course)$names[$id]=$course['courseName']??ff_site()['courseName'];
  $sets['صفحات الموقع']=[];
  foreach($wpdb->get_results("SELECT page_key,COUNT(DISTINCT visitor) people,COUNT(*) hits FROM $t WHERE $where AND $view GROUP BY page_key ORDER BY people DESC") as $page){
   $sets['صفحات الموقع'][]=[$names[$page->page_key]??$page->page_key,$page->people,$page->hits];
  }
 }
 $dimensions=['location'=>'الموقع التقريبي','ref_host'=>'مصدر الزيارة','device'=>'الأجهزة','browser'=>'المتصفحات'];
 foreach($dimensions as $field=>$label){
  if($compact&&$field!=='location')continue;
  $sets[$label]=[];
  $items=$wpdb->get_results("SELECT $field category, COUNT(DISTINCT visitor) people, COUNT(*) hits FROM $t WHERE $audience AND action_key='view' GROUP BY $field ORDER BY people DESC,hits DESC".($compact?' LIMIT 3':''));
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
 return compact('metrics','more','sets','daily','scope','dimensions','groups','pages');
}
function ff_report_download($c){
 check_admin_referer('ff_report');
 $r=ff_range($c);$data=ff_numbers($c,$r['sql']);
 $rows=[['التصنيف','البند','الزوار أو القيمة','المرات','البرنامج','الفترة','التاريخ']];
 $suffix=[array_replace(ff_site(),ff_courses()[$c])['courseName'],$r['p']==='all'?'كل الفترات':'فترة '.($r['p']+1),$r['start']?$r['start'].' / '.$r['until']:'كل التواريخ'];
 foreach($data['metrics']+$data['more'] as $k=>$v)$rows[]=array_merge(['ملخص',$k,$v,''],$suffix);
 foreach($data['daily'] as $day){
  $rows[]=array_merge(['زيارات الموقع',$day->event_day,$day->visitors,$day->views],$suffix);
  $rows[]=array_merge(['زوار البرنامج',$day->event_day,$day->program_visitors,''],$suffix);
  $rows[]=array_merge(['ضغطات التسجيل',$day->event_day,'',$day->registrations],$suffix);
  $rows[]=array_merge(['ضغطات الدفع',$day->event_day,'',$day->payments],$suffix);
 }
 foreach($data['sets'] as $name=>$items){
  if(in_array($name,$data['dimensions'],true))$name.=' · '.$data['pages'][$data['scope']];
  foreach($items as $item)$rows[]=array_merge([$name],$item,$suffix);
 }
 ff_export_excel($rows);
}
function ff_reports($c,$compact=false){
 global $wpdb;
 $r=ff_range($c,$compact);extract($r);
 $data=ff_numbers($c,$sql,$compact);
 $active=array_replace(ff_site(),ff_courses()[$c])['cohort'];
 if(!$compact){
 echo '<form class="ff-filter ff-report-filter" method="get"><input type="hidden" name="page" value="foulk"><input type="hidden" name="section" value="stats"><input type="hidden" name="course" value="'.esc_attr($c).'"><input type="hidden" name="audience" value="'.esc_attr($data['scope']).'"><select name="period" aria-label="سجل الفترات">';
 echo '<option value="'.$n.'" '.selected($p,$n,false).'>الحالية · '.esc_html($active).'</option>';
 foreach(array_reverse($periods,true) as $i=>$row)echo '<option value="'.$i.'" '.selected($p,$i,false).'>'.esc_html($row['cohort'].' · حتى '.$row['time'].' #'.($i+1)).'</option>';
 echo '<option value="all" '.selected($p,'all',false).'>كل الفترات</option></select><select name="days" aria-label="التاريخ">';
 foreach(['all'=>'كل التواريخ',1=>'اليوم','yesterday'=>'أمس',7=>'آخر ٧ أيام',30=>'آخر ٣٠ يومًا',365=>'آخر سنة','custom'=>'فترة مخصصة'] as $id=>$label)echo '<option value="'.$id.'" '.selected($days,$id,false).'>'.$label.'</option>';
 echo '</select><span data-dates><input type="date" aria-label="من" name="from" value="'.esc_attr($start).'"> <input type="date" aria-label="إلى" name="to" value="'.esc_attr($until).'"></span><button class="button button-primary">عرض</button> ';
 echo '<a class="button" href="'.esc_url(wp_nonce_url(add_query_arg(['audience'=>$data['scope'],'period'=>$p,'days'=>$days,'from'=>$start,'to'=>$until],ff_link('report',$c)),'ff_report')).'">تنزيل Excel</a></form>';
 }
 echo '<section class="pane ff-data"><div class="ff-line"><h2>'.($compact?'آخر ٣٠ يومًا من الفترة الحالية':'ملخص الفترة').'</h2>';
 if($compact)ff_a('stats',$c,'التقرير الكامل');
 echo '</div><div class="ff-metrics">';
 $metrics=$data['metrics'];

 foreach($metrics as $key=>$value)echo '<div>'.esc_html($key).'<strong dir="ltr">'.esc_html($value).'</strong></div>';
 echo '</div>';
 if(!$compact){
  echo '<div class="ff-rates">';
  foreach($data['more'] as $label=>$value)echo '<span>'.esc_html($label).' <b dir="ltr">'.esc_html($value).'</b></span>';
  echo '</div><p class="ff-caption">الأرقام الكبيرة تعدّ كل زائر مرة واحدة خلال الفترة. الزائر الواحد ممكن يضغط أكتر من مرة. الضغط على رابط الدفع لا يؤكد إتمام الدفع.</p>';
 }
 $points=[];foreach($data['daily'] as $day)$points[$day->event_day]=$day;
 if(!$points)echo '<p class="ff-empty">لا توجد زيارات أو ضغطات في الفترة المختارة.</p>';
 else{
  $series=['visitors'=>'زوار الموقع','program_visitors'=>'زوار البرنامج','registrations'=>'ضغطات التسجيل','payments'=>'ضغطات الدفع'];
  if(!$compact){
   echo '<div class="ff-line"><h3>النشاط اليومي</h3><select data-series aria-label="عرض الرسم حسب">';
   foreach($series as $field=>$label)echo '<option value="'.$field.'">'.$label.'</option>';
   echo '</select></div>';
  }
  $end=$until?:array_key_last($points);$begin=$start?:array_key_first($points);
  foreach($series as $field=>$label){
   if($compact&&$field!=='visitors')continue;
   ff_daily_chart($points,$begin,$end,$field,$label);
  }
  if(!$compact){
   echo '<details><summary>الأرقام يومًا بيوم</summary><div class="ff-scroll"><table><thead><tr><th>التاريخ</th><th>زوار الموقع</th><th>المشاهدات</th><th>زوار البرنامج</th><th>ضغطات التسجيل</th><th>ضغطات الدفع</th></tr></thead><tbody>';
   foreach(array_reverse($points) as $day)echo '<tr><td dir="ltr">'.esc_html($day->event_day).'</td><td>'.(int)$day->visitors.'</td><td>'.(int)$day->views.'</td><td>'.(int)$day->program_visitors.'</td><td>'.(int)$day->registrations.'</td><td>'.(int)$day->payments.'</td></tr>';
   echo '</tbody></table></div></details>';
  }
 }
 if($compact){
  $t=ff_events_table();echo '<div class="ff-line">';
  foreach([1=>'اليوم',7=>'آخر ٧ أيام',30=>'آخر ٣٠ يومًا'] as $d=>$label){
   $day=current_datetime()->modify('-'.($d-1).' days')->format('Y-m-d');
   echo '<span>'.$label.' · '.(int)$wpdb->get_var($wpdb->prepare("SELECT COUNT(DISTINCT visitor) FROM $t WHERE $sql AND action_key='view' AND event_day >= %s",$day)).'</span>';
  }
  echo '</div><small>ضغطات رابط الدفع لا تؤكد الدفع. أكثر المواقع زيارة · '.esc_html(implode('، ',array_column(array_slice($data['sets']['الموقع التقريبي'],0,3),0))?:'لا توجد بيانات').'</small></section>';return;
 }
 echo '</section><section class="pane ff-report"><h2>التسجيل والدفع</h2><p class="ff-caption">نسبة الضغط على الدفع من زوار البرنامج، ونسبة الانتقال من زوار الرئيسية. تُحسب النسب للزوار اللي شاهدوا الصفحة وضغطوا خلال نفس الفترة.</p>';
 foreach($data['groups'] as $name=>$actions)ff_report_table($name,$data['sets'][$name],true,$name==='ضغطات روابط الدفع');
 echo '<small>الانتقال لنموذج الانتظار لا يعني إرسال الطلب. الطلبات المكتملة موجودة في قائمة الانتظار.</small></section>';
 echo '<section class="pane ff-report"><h2>الصفحات والجمهور</h2>';
 ff_report_table('صفحات الموقع',$data['sets']['صفحات الموقع'],false,true);
 echo '<form method="get" action="#ff-audience" id="ff-audience" class="ff-filter">';
 foreach(['page'=>'foulk','section'=>'stats','course'=>$c,'days'=>$days,'period'=>$p,'from'=>$start,'to'=>$until] as $k=>$v)echo '<input type="hidden" name="'.$k.'" value="'.esc_attr($v).'">';
 echo '<label for="ff-scope">تفاصيل جمهور</label><select id="ff-scope" name="audience">';
 foreach($data['pages'] as $key=>$label)echo '<option value="'.esc_attr($key).'" '.selected($key,$data['scope'],false).'>'.$label.'</option>';
 echo '</select><button class="button">عرض الجمهور</button></form>';
 foreach($data['dimensions'] as $name)ff_report_table($name,$data['sets'][$name],false,$name==='الموقع التقريبي');
 echo '<small>الموقع تقريبي حسب بيانات الشبكة أو المنطقة الزمنية. قد يظهر الزائر في أكثر من صف، وتُحسب إعادة تحميل الصفحة كمشاهدة جديدة.</small></section>';
 echo '<details class="pane"><summary>سجل الفترات والتصفير</summary>';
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
 echo '</details>';
}
function ff_daily_chart($points,$begin,$end,$field,$label){
 $values=array_map(fn($day)=>(int)$day->$field,$points);
 $max=max($values);$peak=array_search($max,$values,true);
 echo '<div data-chart="'.$field.'"'.($field==='visitors'?'':' hidden').'><div class="ff-line"><b>'.$label.'</b><output aria-live="polite">'.($max?'أعلى يوم · '.$peak.' · '.$max:'لا يوجد نشاط').'</output></div>';
 if($max){
  $count=(int)((strtotime($end)-strtotime($begin))/86400)+1;
  $step=max(1,(int)ceil($count/75));$peaks=[];
  foreach($values as $date=>$num){
   $slot=(int)floor((strtotime($date)-strtotime($begin))/(86400*$step));
   if(!isset($peaks[$slot])||$num>$peaks[$slot][1])$peaks[$slot]=[$date,$num];
  }
  echo '<div class="bars" dir="ltr">';
  for($i=0;$i<$count;$i+=$step){
   [$day,$value]=$peaks[intdiv($i,$step)]??[gmdate('Y-m-d',strtotime($begin)+$i*86400),0];
   $tip=$day.' · '.$value;
   echo '<button type="button" title="'.esc_attr($tip).'" aria-label="'.esc_attr($tip).'" style="--height:'.round(100*$value/$max,2).'%"></button>';
  }
  echo '</div><div class="ff-line" dir="ltr"><small>'.$begin.'</small><small>'.$end.'</small></div>';
  if($step>1)echo '<small>كل عمود يعرض أعلى قيمة يومية خلال '.$step.' أيام.</small>';
 }
 echo '</div>';
}
function ff_report_table($name,$items,$clicks=false,$open=false){
 echo '<details'.($name==='الموقع التقريبي'?' data-location':'').($open?' open':'').'><summary>'.esc_html($name).'</summary>';
 if(!$items){echo '<p class="ff-caption">لا توجد بيانات لهذه الفترة.</p></details>';return;}
 $total=array_sum(array_column($items,2));
 echo '<div class="ff-scroll"><table><thead><tr><th>التفصيل</th><th>الزوار</th><th>'.($clicks?'الضغطات':'المشاهدات').'</th>'.($clicks?'':'<th>حصة المشاهدات</th>').'</tr></thead><tbody>';
 foreach($items as [$text,$unique,$hits]){
  $share=$total?round(100*$hits/$total,1):0;
  echo '<tr><td><bdi>'.esc_html($text).'</bdi></td><td>'.(int)$unique.'</td><td>'.(int)$hits.'</td>';
  if(!$clicks)echo '<td><span class="ff-share" dir="ltr" style="--part:'.$share.'%">'.$share.'%</span></td>';
  echo '</tr>';
 }
 echo '</tbody></table></div></details>';
}

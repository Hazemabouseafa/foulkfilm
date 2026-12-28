<?php
defined('ABSPATH')||exit;
function ff_display($v){
 $defaults=ff_schema()['values'];
 if(trim($v['guideExtraLabel']??'')==='')$v['guideExtraLabel']=$v['extraTitle'];
 if(trim($v['classLocalTime']??'')==='')$v['classLocalTime']=$defaults['classLocalTime'];
 $v['B11']=$v['B34'];$v['join']=$v['B25'];$v['Mnew15']=$v['Mnew1'];
 if($v['B12']===$defaults['B12'])$v['B12']=$v['B37'].' صانع أفلام · '.$v['B39'].' دولة';
 if($v['B50']===$defaults['B50'])$v['B50']=str_replace('13',$v['B39'],$v['B50']);
 if($v['trainingHours']!==$defaults['trainingHours']||isset($v['hoursUnified']))$v['B41']=$v['trainingHours'];
 $name=$v['courseName'];
 if(trim(implode(' ',array_filter([$v['M2'],$v['M3'],$v['M4']])))!==$name){
  $words=preg_split('/\s+/u',$name);$step=max(1,ceil(count($words)/3));
  [$v['M2'],$v['M3'],$v['M4']]=array_pad(array_map(fn($w)=>implode(' ',$w),array_chunk($words,(int)$step)),3,'');
 }
 $v['mtitle']=$name.' — فُلك فيلم';$v['guideTitle']=$v['Gnew1'].' — '.$name.' | فُلك فيلم';
 $v['Mnew3']=wp_parse_url($v['website'],PHP_URL_HOST)?:'';
 $v['cohortLabel']=$v['B15'].' · '.$v['cohort'];
 $v['B16']=$v['Gnew8']=$v['live'];
 $dates=ff_lines($v['sessions']);if(!$dates)return $v;
 $months=explode(' ','يناير فبراير مارس أبريل مايو يونيو يوليو أغسطس سبتمبر أكتوبر نوفمبر ديسمبر');
 $days=explode(' ','الأحد الإثنين الثلاثاء الأربعاء الخميس الجمعة السبت');
 $short=fn($t)=>$t->format('j').' '.$months[$t->format('n')-1];
 $day=fn($t)=>$days[$t->format('w')];
 $first=ff_at($dates[0]);$last=ff_at(end($dates));$demo=ff_at($v['demo']);$deadline=ff_at($v['deadline']);
 $v['A5']=$short($deadline).' '.$deadline->format('Y');$v['lastLabel']=$v['A4'].' '.$short($deadline);
 $v['B21']=($first->format('Y-m')===$last->format('Y-m')?$first->format('j'):$short($first)).' – '.$short($last).' (عرض المشاريع: '.$short($demo).')';
 $clock=fn($t)=>$t->format('g:i').' '.($t->format('H')<12?'ص':'م');
 $start=ff_at('2000-01-01 '.$v['from']);$end=ff_at('2000-01-01 '.$v['to']);
 $v['Gnew6']=$clock($start).' – '.$clock($end);$v['time']=$v['Gnew6'].' بتوقيت مصر';
 $v['Gnew18']='مواعيد المحاضرات '.$v['time'].'، '.str_replace('تبدأ المحاضرات من 7 إلى 10 مساءً بتوقيت مصر؛ ','',$v['Gnew18']);
 $n=count($dates);$hours=round(($end->getTimestamp()-$start->getTimestamp())*$n/3600,2);
 $count=$n===1?'محاضرة واحدة':($n===2?'محاضرتان':$n.($n<=10?' محاضرات':' محاضرة'));
 $v['B19']=$count.' ('.$hours.' ساعة)';
 $v['Gnew25']=trim($v['scheduleHeading']??'')?:'الجدول والمواعيد ('.$count.' + يوم عرض المشاريع)';
 $v['Gnew4']=implode(' و',array_unique(array_map(fn($date)=>$day(ff_at($date)),$dates)));
 return $v;
}

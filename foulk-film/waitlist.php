<?php
defined('ABSPATH')||exit;

function ff_excel_link($c){
 return wp_nonce_url(ff_link('excel',$c),'ff_excel');
}
function ff_export_rows(){
 yield ['الاسم','البريد الإلكتروني','واتساب','الدولة','تاريخ التسجيل'];
 foreach(ff_list() as $p){
  $r=get_post_meta($p->ID,'_ff_data',true);
  if(!is_array($r))continue;
  yield [$r['name']??'',$r['email']??'',$r['whatsapp']??'',$r['country']??'',$p->post_date];
 }
}
function ff_export_excel(){
 check_admin_referer('ff_excel');
 if(!current_user_can('manage_options'))wp_die('غير مصرح');
 if(!class_exists('ZipArchive'))wp_die('فعّل إضافة PHP Zip لتصدير Excel، أو استخدم CSV من صفحة طلبات الانتظار.');
 $file=wp_tempnam('foulk.xlsx');
 if(!$file)wp_die('تعذّر إنشاء ملف مؤقت.');
 register_shutdown_function(static function()use($file){wp_delete_file($file);});
 $zip=new ZipArchive();
 if($zip->open($file,ZipArchive::CREATE|ZipArchive::OVERWRITE)!==true)wp_die('تعذّر إنشاء ملف Excel.');
 $ns='http://schemas.openxmlformats.org';
 $rel=$ns.'/officeDocument/2006/relationships';
 $main=$ns.'/spreadsheetml/2006/main';
 $zip->addFromString('[Content_Types].xml','<Types xmlns="'.$ns.'/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/></Types>');
 foreach(['_rels/.rels'=>['officeDocument','xl/workbook.xml'],'xl/_rels/workbook.xml.rels'=>['worksheet','worksheets/sheet1.xml']] as $path=>[$type,$target]){
  $zip->addFromString($path,'<Relationships xmlns="'.$ns.'/package/2006/relationships"><Relationship Id="rId1" Type="'.$rel.'/'.$type.'" Target="'.$target.'"/></Relationships>');
 }
 $zip->addFromString('xl/workbook.xml','<workbook xmlns="'.$main.'" xmlns:r="'.$rel.'"><sheets><sheet name="قائمة الانتظار" sheetId="1" r:id="rId1"/></sheets></workbook>');
 $xml='<worksheet xmlns="'.$main.'"><sheetViews><sheetView rightToLeft="1" workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews><cols>';
 foreach([30,40,24,20,25] as $i=>$width){$n=$i+1;$xml.='<col min="'.$n.'" max="'.$n.'" width="'.$width.'" customWidth="1"/>';}
 $xml.='</cols><sheetData>';
 foreach(ff_export_rows() as $i=>$row){
  $n=$i+1;$xml.='<row r="'.$n.'">';
  foreach($row as $j=>$cell){
   // Inline strings preserve phone numbers and prevent formula interpretation.
   $text=htmlspecialchars((string)$cell,ENT_XML1|ENT_DISALLOWED|ENT_SUBSTITUTE,'UTF-8');
   $xml.='<c r="'.chr(65+$j).$n.'" t="inlineStr"><is><t xml:space="preserve">'.$text.'</t></is></c>';
  }
  $xml.='</row>';
 }
 $zip->addFromString('xl/worksheets/sheet1.xml',$xml.'</sheetData><autoFilter ref="A1:E'.$n.'"/></worksheet>');
 if(!$zip->close())wp_die('تعذّر تجهيز ملف Excel.');
 nocache_headers();
 header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
 header('Content-Disposition: attachment; filename="foulk-waitlist-'.wp_date('Y-m-d').'.xlsx"');
 readfile($file);exit;
}

function ff_registration_panel($c,$v){
 $open=ff_open($v);$full=$v['taken']>=$v['total'];
 $count=(int)(wp_count_posts('ff_interest')->private??0);
 $others=false;
 foreach(ff_courses() as $id=>$course)if($id!==$c&&ff_open(array_replace(ff_site(),$course)))$others=true;
 ?>
 <style>
 .ff-quick{display:grid;grid-template-columns:1.6fr 1fr;gap:14px;margin:18px 0;font:15px/1.7 Tahoma,Arial;color:#123c31}
 .ff-quick section{background:white;border:1px solid #d5e1dc;padding:22px;border-radius:14px;min-width:0}
 .ff-quick h3{font-size:18px;margin:0 0 12px;line-height:1.6;color:inherit}
 .ff-quick .state{display:inline-block;background:#fff1c8;padding:4px 12px;border-radius:18px;font-weight:bold}
 .ff-quick .active{background:#d7f5e6;color:#07533e}
 .ff-quick p{font:inherit;font-size:14px;margin:9px 0 16px}
 .ff-quick form{margin:0;display:flex;align-items:center;gap:14px;flex-wrap:wrap}
 .ff-quick .action{display:inline-flex;align-items:center;justify-content:center;gap:9px;background:#116c51;color:white;border:0;padding:12px 18px;border-radius:9px;cursor:pointer;font:bold 15px Tahoma,Arial;text-decoration:none}
 .ff-quick .stop{background:#942f27}
 .ff-quick .action:hover{filter:brightness(.9)}
 .ff-quick .action:disabled{background:#646d69;cursor:default}
 .ff-quick .action:focus-visible{outline:3px solid #d7a113;outline-offset:3px}
 .ff-quick .links{display:flex;flex-wrap:wrap;gap:14px;align-items:center}
 .ff-quick .count{font-size:30px;line-height:1.3;font-weight:bold;color:#116c51}
 #ff_overview .ff-quick{grid-template-columns:1fr}
 @media(max-width:800px){.ff-quick{grid-template-columns:1fr}.ff-quick section{padding:16px}}
 </style>
 <div class="ff-quick" dir="rtl">
 <section>
 <h3><?=esc_html($v['courseName'])?></h3>
 <span class="state <?=$open?'active':''?>"><?=$open?'التسجيل مفتوح':($full?'اكتملت المقاعد':'التسجيل مغلق')?></span>
 <?=intval($v['taken'])?> من <?=intval($v['total'])?> مقاعد محجوزة
 <p><?=$open?'بطاقة البرنامج والحجز متاحان على الموقع.':($others?'هذا البرنامج مغلق. تظهر قائمة الانتظار عند إغلاق كل البرامج.':'نموذج تسجيل البيانات ظاهر على الصفحة الرئيسية.')?>
 <?php if($full)echo 'راجع المقاعد قبل إعادة الفتح.';
 if($v['mode']==='auto')echo ' الجدولة مفعّلة. التغيير هنا يحوّل التسجيل إلى الوضع اليدوي.';?></p>
 <form method="post" action="<?=esc_url(ff_link('switch',$c))?>">
 <?php wp_nonce_field('ff_switch_'.$c);?>
 <input type="hidden" name="ff_save" value="1">
 <button class="action <?=$open?'stop':''?>" type="submit" name="mode" value="<?=$open?'closed':'open'?>" <?php disabled($full&&!$open);?>><span aria-hidden="true" class="dashicons dashicons-<?=$open?'lock':'unlock'?>"></span><?=$open?'إغلاق التسجيل':'فتح التسجيل'?></button>
 <a href="<?=esc_url(ff_link('enroll',$c))?>">المقاعد والجدولة</a>
 </form>
 <?php if(!$v['egUrl']||!$v['intlUrl'])echo '<p>يُستخدم واتساب عند غياب <a href="'.esc_url(ff_link('price',$c)).'">رابط دفع</a>.</p>';?>
 </section>
 <section>
 <h3><span class="dashicons dashicons-groups" aria-hidden="true"></span> قائمة الانتظار</h3>
 <div class="count"><?=$count?></div>
 <p>إجمالي الطلبات المحفوظة على الموقع</p>
 <div class="links"><a class="action" href="<?=esc_url(ff_link('people',$c))?>">عرض الطلبات</a>
 <a class="ff-excel" href="<?=esc_url(ff_excel_link($c))?>"><span class="dashicons dashicons-download" aria-hidden="true"></span> تحميل Excel</a></div>
 </section></div>
 <?php
}


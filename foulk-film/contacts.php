<?php
defined('ABSPATH')||exit;

function ff_export_rows(){
 yield ['Timestamp','Name','Email Address','Phone Number','Country','City','Note'];
 foreach(array_reverse(ff_list()) as $post){
  $r=get_post_meta($post->ID,'_ff_data',true);
  if(!is_array($r))continue;
  yield [$post->post_date,$r['name']??'',$r['email']??'',$r['whatsapp']??'',$r['country']??'',$r['city']??'',$r['note']??''];
 }
}

function ff_contacts_sheet($zip,$main,$rows,$report=false){
 $styles='<styleSheet xmlns="'.$main.'">
 <numFmts count="1"><numFmt numFmtId="164" formatCode="yyyy-mm-dd hh:mm:ss"/></numFmts>
 <fonts count="2"><font><sz val="11"/><color rgb="FF163E35"/><name val="Calibri"/></font>
 <font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font></fonts>
 <fills count="4"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill>
 <fill><patternFill patternType="solid"><fgColor rgb="FF11634E"/><bgColor indexed="64"/></patternFill></fill>
 <fill><patternFill patternType="solid"><fgColor rgb="FFECF5F1"/><bgColor indexed="64"/></patternFill></fill></fills>
 <borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>
 <cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>
 <cellXfs count="8">
 <xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
 <xf numFmtId="0" fontId="1" fillId="2" borderId="0" xfId="0" applyFont="1" applyFill="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>';
 foreach([0,3] as $fill){
  foreach([49,164,49] as $i=>$format){
   $align=$i===0?'wrapText="1"':($i===1?'horizontal="center"':'horizontal="left" readingOrder="1"');
   $styles.='<xf numFmtId="'.$format.'" fontId="0" fillId="'.$fill.'" borderId="0" xfId="0" applyNumberFormat="1" applyAlignment="1" applyFill="1"><alignment vertical="center" '.$align.'/></xf>';
  }
 }
 $zip->addFromString('xl/styles.xml',$styles.'</cellXfs><cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles></styleSheet>');
 $xml='<worksheet xmlns="'.$main.'"><sheetViews><sheetView workbookViewId="0" showGridLines="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews><cols>';
 $widths=[25,32,42,25,22,23,52];
 foreach($widths as $i=>$width){$n=$i+1;$xml.='<col min="'.$n.'" max="'.$n.'" width="'.$width.'" customWidth="1"/>';}
 $xml.='</cols><sheetData>';
 $n=0;
 foreach($rows as $row){
  $n++;$cells='';$lines=1;
  foreach($row as $j=>$value){
   $ref=chr(65+$j).$n;
   $style=$n%2===0?2:5;
   if(!$report&&$n>1&&$j===0&&($stamp=strtotime($value.' UTC'))!==false){
    $cells.='<c r="'.$ref.'" s="'.($style+1).'"><v>'.($stamp/86400+25569).'</v></c>';
    continue;
   }
   if($report&&$n>1&&is_numeric($value)){$cells.='<c r="'.$ref.'" s="'.$style.'"><v>'.floatval($value).'</v></c>';continue;}
   $value=(string)$value;
   $height=0;
   foreach(explode("\n",$value) as $line){
    $height+=max(1,ceil(preg_match_all('/./u',$line)/($widths[$j]*.78)));
   }
   $lines=max($lines,$height);
   $text=htmlspecialchars($value,ENT_XML1|ENT_DISALLOWED|ENT_SUBSTITUTE,'UTF-8');
   $cells.='<c r="'.$ref.'" s="'.($n===1?1:$style+($j===3?2:0)).'" t="inlineStr"><is><t xml:space="preserve">'.$text.'</t></is></c>';
  }
  $xml.='<row r="'.$n.'" ht="'.($n===1?33:min(409,10+18*$lines)).'" customHeight="1">'.$cells.'</row>';
 }
 $zip->addFromString('xl/worksheets/sheet1.xml',$xml.'</sheetData><autoFilter ref="A1:G'.$n.'"/><pageSetup orientation="landscape" fitToWidth="1" fitToHeight="0"/></worksheet>');
}

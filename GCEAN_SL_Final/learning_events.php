<?php
if(!isset($uid,$p)){
    http_response_code(404);
    exit;
}
$events=$p==='events';
$table=$events?'events':'resources';
$search=trim($_GET['q']??'');
$category=trim($_GET['category']??'');
$detail=(int)($_GET['id']??0);
$view=$_GET['view']??'all';
$base='portal.php?p='.$p;?>
<?php
if($events):?><p><a class="btn outline" href="<?=$base?>">Explore events</a> <a class="btn outline" href="<?=$base?>&view=registered">My Registered Events</a> <a class="btn outline" href="<?=$base?>&view=history">Participation History</a></p><?php
endif;?>
<?php
if($detail): $r=q("SELECT * FROM $table WHERE id=?",[$detail])->fetch();
if($r&&$events&&$role==='Volunteer'&&$r['category']!=='Volunteering'&&!preg_match('/volunteer|outreach/i',$r['title']))$r=false;
if($r&&!$events&&in_array($r['category'],['Volunteer Development','Mentor Development'])&&$r['category']!==$role.' Development')$r=false;?><a href="<?=$base?>">← Back to list</a><?php
if($r):?><section class="panel detail"><span class="tag"><?=h($r['category'])?></span><h2><?=h($r['title'])?></h2><div class="lesson-body"><?=h($r['body'])?></div><?php
require 'item_action.php';?></section><?php
else:?><p>Item not found.</p><?php
endif;?>
<?php
else:?><form class="search"><input type="hidden" name="p" value="<?=$p?>"><input type="hidden" name="view" value="<?=h($view)?>"><label>Search <?=h($pages[$p])?><input name="q" value="<?=h($search)?>"></label><label>Category<select name="category"><option value="">All categories</option><?php
foreach(rows("SELECT DISTINCT category FROM $table ORDER BY category") as $c):?><option <?=$category===$c['category']?'selected':''?>><?=h($c['category'])?></option><?php
endforeach;?></select></label><button>Search</button></form><?php
$sql="SELECT t.* FROM $table t WHERE (title LIKE ? OR category LIKE ? OR body LIKE ?)";
$args=array_fill(0,3,'%'.$search.'%');
if($events&&$role==='Volunteer')$sql.=" AND (category='Volunteering' OR title LIKE '%volunteer%' OR title LIKE '%outreach%')";
if(!$events&&$role!=='Student'){
    $sql.=' AND (category=? OR category NOT IN (\'Volunteer Development\',\'Mentor Development\'))';
    $args[]=$role.' Development';
}
if(!$events&&$role==='Student')$sql.=" AND category NOT IN ('Volunteer Development','Mentor Development')";
if($category!==''){
    $sql.=' AND category=?';
    $args[]=$category;
}
if($events&&in_array($view,['registered','history'])){
    $sql.=' AND EXISTS(SELECT 1 FROM registrations r WHERE r.event_id=t.id AND r.user_id=? AND '.($view==='history'?"(r.status='Attended' OR t.event_date<CURDATE())":"r.status='Registered' AND t.event_date>=CURDATE()").')';
    $args[]=$uid;
}
$items=rows($sql.' ORDER BY id',$args);?><div class="cards"><?php
foreach($items as $r):?><section class="panel" id="r<?=$r['id']?>"><span class="tag"><?=h($r['category'])?></span><h2><?=h($r['title'])?></h2><p><?=h(mb_strimwidth(preg_replace('/^What is it\?\s*/','',$r['body']),0,95,''))?>…</p><a class="btn outline" href="<?=$base?>&id=<?=$r['id']?>"><?=$events?'Event details':'Read lesson'?> →</a><?php
require 'item_action.php';?></section><?php
endforeach;?></div><?php
if(!$items):?><p>No matching items yet.</p><?php
endif;
endif;?>

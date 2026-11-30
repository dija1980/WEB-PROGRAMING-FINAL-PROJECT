<?php
if(!isset($uid,$p)){
    http_response_code(404);
    exit;
}
if($events):?><p><?=h($r['event_date'])?> · <?=h($r['location'])?></p><?php
$status=q('SELECT status FROM registrations WHERE user_id=? AND event_id=?',[$uid,$r['id']])->fetchColumn();
if($status){
    echo '<p>'.h($status).'</p>';
    if($status==='Registered'&&$r['event_date']>=date('Y-m-d'))act('cancel','Cancel registration',$r['id']);
}
elseif($r['event_date']>=date('Y-m-d'))act('register','Register for event',$r['id']);
else echo 'Event closed';
else:if(n('SELECT COUNT(*) FROM progress WHERE user_id=? AND resource_id=?',[$uid,$r['id']]))echo '<p>✓ Completed</p>';
elseif($detail)act('complete','Mark as completed',$r['id']);
endif;?>

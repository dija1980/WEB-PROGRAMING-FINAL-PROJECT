<?php
require 'config.php';
require_login();
try{
    $u=q('SELECT * FROM users WHERE id=? AND active=1',[$_SESSION['user_id']])->fetch();
}
catch(Throwable $e){
    exit('Import database.sql in phpMyAdmin first.');
}
if(!$u){
    session_destroy();
    go('login.php');
}
$uid=(int)$u['id'];
$admin=$u['role']==='Administrator';
$role=$u['role'];
$pages=['dashboard'=>'Overview','profile'=>'My Profile'];
$pages+=match($role){
    'Administrator'=>['admin'=>'Administration','members'=>'Member Directory'],'Volunteer'=>['events'=>'Volunteer Opportunities','resources'=>'Learning Centre','progress'=>'My Activities','community'=>'Community Forum','mentorship'=>'Become a Mentor'],'Mentor'=>['mentorship'=>'Mentorship Requests & Connections','resources'=>'Learning Centre','events'=>'Events & Workshops','community'=>'Community Forum'],default=>['events'=>'Events & Workshops','resources'=>'Learning Centre','safe'=>'Her Safe Space','progress'=>'Training Progress','community'=>'Community Forum','mentorship'=>'My Mentorship']
}
;
$pages['settings']='Account Settings';
$p=$_GET['p']??'dashboard';
if(!isset($pages[$p])){
    http_response_code(403);
    exit('This module is not available to your account.');
}
$err='';
if($_SERVER['REQUEST_METHOD']==='POST'&&!($p==='safe'&&($_POST['action']??'')==='safe_search')){
    verify_token();
    $a=$_POST['action']??'';
    $id=(int)($_POST['id']??0);
    $body=trim($_POST['body']??'');
    try{
        $allowed=['profile'=>['profile'],'settings'=>['age','password'],'events'=>['register','cancel'],'resources'=>['complete'],'community'=>['post'],'mentorship'=>$role==='Mentor'?['accept','decline']:($role==='Volunteer'?['mentor_apply']:['mentor_apply','mentor']),'admin'=>['mentor_review','save_event','save_resource','delete_event','delete_resource','delete_post','user','attend']];
        if(!in_array($a,$allowed[$p]??[],true))throw new Exception('Permission denied.');
        switch($a){
            case 'age':$age=filter_var($_POST['age']??null,FILTER_VALIDATE_INT);
            if($age===false||$age<1||$age>120)throw new Exception('Enter a valid age.');
            q('UPDATE users SET age=? WHERE id=?',[$age,$uid]);
            break;
            case 'mentor_apply':if(($u['age']??0)<18||!in_array($u['role'],['Student','Volunteer'])||!$body||strlen($body)>2000)throw new Exception('Adult applicants only; enter your experience.');
            q('INSERT INTO mentor_applications(user_id,body) VALUES(?,?)',[$uid,$body]);
            break;
            case 'profile':$name=trim($_POST['full_name']);
            if(!$name||strlen($name)>100)throw new Exception('Enter a valid name.');
            $f=$_FILES['photo']??null;
            if($f&&$f['error']!==UPLOAD_ERR_NO_FILE){
                if($f['error']!==UPLOAD_ERR_OK||$f['size']>2000000)throw new Exception('Upload an image under 2 MB.');
                $type=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']);
                if(!in_array($type,['image/jpeg','image/png','image/webp']))throw new Exception('Use JPG, PNG or WebP.');
                q('UPDATE users SET photo=?,photo_type=? WHERE id=?',[file_get_contents($f['tmp_name']),$type,$uid]);
            }
            q('UPDATE users SET full_name=?,interest=?,bio=? WHERE id=?',[$name,$_POST['interest'],$_POST['bio'],$uid]);
            break;
            case 'register':if($role==='Volunteer'&&!n("SELECT COUNT(*) FROM events WHERE id=? AND (category='Volunteering' OR title LIKE '%volunteer%' OR title LIKE '%outreach%')",[$id]))throw new Exception('Choose a volunteering opportunity.');
            q('INSERT IGNORE INTO registrations(user_id,event_id) SELECT ?,id FROM events WHERE id=? AND event_date>=CURDATE()',[$uid,$id]);
            break;
            case 'cancel':q("DELETE FROM registrations WHERE user_id=? AND event_id=? AND status='Registered'",[$uid,$id]);
            break;
            case 'complete':if(!n("SELECT COUNT(*) FROM resources WHERE id=? AND (category NOT IN ('Volunteer Development','Mentor Development') OR category=?)",[$id,$role.' Development']))throw new Exception('Lesson unavailable.');
            q('INSERT IGNORE INTO progress VALUES(?,?)',[$uid,$id]);
            break;
            case 'post':if(!$body||strlen($body)>2000)throw new Exception('Write a message first.');
            q('INSERT INTO posts(user_id,body,parent_id,category) VALUES(?,?,?,?)',[$uid,$body,$id?:null,$id?(q('SELECT category FROM posts WHERE id=?',[$id])->fetchColumn()?:'General discussion'):($_POST['category']??'General discussion')]);
            break;
            case 'mentor':if(!$body||$id===$uid||!n("SELECT COUNT(*) FROM users WHERE id=? AND role='Mentor' AND age>=18 AND active=1",[$id]))throw new Exception('Choose an available mentor and enter a goal.');
            q('INSERT INTO mentorship(user_id,mentor_id,goal) VALUES(?,?,?)',[$uid,$id,$body]);
            break;
            case 'accept':case 'decline':q('UPDATE mentorship SET status=? WHERE id=? AND mentor_id=? AND status=\'Pending\' ',[$a==='accept'?'Accepted':'Declined',$id,$uid]);
            break;
            case 'password':if(!password_verify($_POST['old'],$u['password_hash'])||strlen($_POST['new'])<8)throw new Exception('Check current password and use at least 8 characters.');
            q('UPDATE users SET password_hash=? WHERE id=?',[password_hash($_POST['new'],PASSWORD_DEFAULT),$uid]);
            break;
            default:if(!$admin)throw new Exception('Permission denied.');
            switch($a){
                case 'mentor_review':$app=q("SELECT * FROM mentor_applications WHERE id=? AND status='Pending'",[$id])->fetch();
                if($app){
                    $status=($_POST['decision']??'')==='Approve'?'Approved':'Rejected';
                    db()->beginTransaction();
                    q('UPDATE mentor_applications SET status=? WHERE id=?',[$status,$id]);
                    if($status==='Approved')q("UPDATE users SET role='Mentor' WHERE id=? AND age>=18 AND role IN ('Student','Volunteer')",[$app['user_id']]);
                    db()->commit();
                }
                break;
                case 'save_event':case 'save_resource':$t=$a==='save_event'?'events':'resources';
                $title=trim($_POST['title']);
                if(!$title||!$body)throw new Exception('Title and description required.');
                $args=[$title,$_POST['category'],$body];
                $cols='title=?,category=?,body=?';
                if($t==='events'){
                    $cols.=',event_date=?,location=?';
                    $args[]=$_POST['event_date'];
                    $args[]=$_POST['location'];
                }
                if($id){
                    $args[]=$id;
                    q("UPDATE $t SET $cols WHERE id=?",$args);
                }
                else q("INSERT INTO $t SET $cols",$args);
                break;
                case 'delete_event':case 'delete_resource':case 'delete_post':$t=['delete_event'=>'events','delete_resource'=>'resources','delete_post'=>'posts'][$a];
                q("DELETE FROM $t WHERE id=?",[$id]);
                break;
                case 'user':if($id===$uid)throw new Exception('Cannot modify your own administrator account.');
                if($_POST['role']==='Mentor'&&!n("SELECT COUNT(*) FROM users u JOIN mentor_applications a ON a.user_id=u.id WHERE u.id=? AND u.age>=18 AND a.status='Approved'",[$id]))throw new Exception('Mentors must be adults.');
                if(!in_array($_POST['role'],['Student','Volunteer','Mentor','Administrator']))throw new Exception('Invalid role.');
                q('UPDATE users SET role=?,active=? WHERE id=?',[$_POST['role'],(int)$_POST['active']?1:0,$id]);
                break;
                case 'attend':q("UPDATE registrations SET status='Attended' WHERE user_id=? AND event_id=?",[$id,(int)$_POST['event_id']]);
                break;
                default:throw new Exception('Unknown action.');
            }
        }
        $_SESSION['flash']='Changes saved.';
        go('portal.php?p='.$p);
    }
    catch(PDOException $e){
        $err='Unable to save. This record may already exist.';
    }
    catch(Exception $e){
        $err=$e->getMessage();
    }
}
if($admin&&$p==='admin'&&isset($_GET['csv'])){
    header('Content-Type: text/csv');
    header('Content-Disposition: attachment; filename="engagement.csv"');
    $f=fopen('php://output','w');
    fputcsv($f,['Event','Registrations','Attended']);
    foreach(rows('SELECT e.title,COUNT(r.user_id) total,SUM(CASE WHEN r.status=\'Attended\' THEN 1 ELSE 0 END) attended FROM events e LEFT JOIN registrations r ON e.id=r.event_id GROUP BY e.id,e.title') as $r)fputcsv($f,array_map(fn($v)=>preg_match('/^[=+@-]/',(string)$v)?"'".$v:$v,$r));
    exit;
}
head($pages[$p]);?><main id="main" class="workspace"><aside><div class="identity"><img src="photo.php?id=<?=$uid?>" alt="Profile picture"><b><?=h($u['full_name'])?></b><small><?=h($u['role'])?></small></div><?php
foreach($pages as $k=>$l):?><a class="<?=$p===$k?'selected':''?>" href="portal.php?p=<?=$k?>"><?=h($l)?></a><?php
endforeach;?><form method="post" action="logout.php"><?php
csrf();?><button>Log out</button></form></aside><article><div class="section-title"><small>GCEAN-SL / <?=h(strtoupper($role))?> PORTAL</small><h1><?=h($pages[$p])?></h1></div><?php
if($err||isset($_SESSION['flash'])){
    echo '<p class="alert" role="status">'.h($err?:$_SESSION['flash']).'</p>';
    unset($_SESSION['flash']);
}?>
<?php
if($p==='dashboard'): require 'role_dashboard.php';?>
<?php
elseif($p==='profile'):?><section class="panel"><form method="post" enctype="multipart/form-data"><?php
csrf();?><input type="hidden" name="action" value="profile"><?php
field('Full name','full_name','text',$u['full_name']);?><label>Interest<select name="interest"><?php
foreach(['Education','Technology','Leadership'] as $i)echo '<option '.($i===$u['interest']?'selected':'').'>'.$i.'</option>';?></select></label><label>About me<textarea name="bio"><?=h($u['bio'])?></textarea></label><label>Profile picture (max 2 MB)<input type="file" name="photo" accept="image/jpeg,image/png,image/webp"></label><button>Save profile</button></form></section>
<?php
elseif($p==='safe'): require 'safe.php';?>
<?php
elseif($p==='events'||$p==='resources'): require 'learning_events.php';?>
<?php
elseif($p==='progress'): $total=n('SELECT COUNT(*) FROM resources');
$done=n('SELECT COUNT(*) FROM progress WHERE user_id=?',[$uid]);?><section class="panel"><h2><?=$done?> of <?=$total?> lessons completed</h2><progress max="<?=max(1,$total)?>" value="<?=$done?>"></progress><p><?=$total?round(100*$done/$total):0?>% complete</p><?php
foreach(rows('SELECT r.title,p.user_id FROM resources r LEFT JOIN progress p ON r.id=p.resource_id AND p.user_id=?',[$uid]) as $r)echo '<p>'.($r['user_id']?'✓ ':'○ ').h($r['title']).'</p>';?><a class="btn" href="portal.php?p=resources">Continue learning</a></section><h2>Event participation</h2><?php
foreach(rows('SELECT e.title,r.status FROM registrations r JOIN events e ON e.id=r.event_id WHERE r.user_id=?',[$uid]) as $r)echo '<p>'.h($r['title']).' — '.h($r['status']).'</p>';?>
<?php
elseif($p==='community'):?><section class="panel"><h2>Start a discussion</h2><p>Discuss education, opportunities and everyday life. Use Her Safe Space for sensitive questions.</p><p>Be respectful. Do not share private contact information.</p><form method="post"><?php
csrf();?><input type="hidden" name="action" value="post"><label>Category<select name="category"><?php
foreach(["Health and wellbeing","Academic support","Career and opportunities","Girls’ empowerment","Technology","General discussion","Website feedback"] as $cat)echo "<option>".h($cat)."</option>";?></select></label><label>Your message<textarea name="body" required maxlength="2000"></textarea></label><button>Publish discussion</button></form></section><?php
foreach(rows('SELECT p.*,u.full_name FROM posts p JOIN users u ON u.id=p.user_id WHERE parent_id IS NULL ORDER BY id DESC') as $r):?><section class="panel"><span class="tag"><?=h($r['category'])?></span> <b><?=h($r['full_name'])?></b><small> · <?=h($r['created_at'])?></small><p><?=nl2br(h($r['body']))?></p><?php
foreach(rows('SELECT p.*,u.full_name FROM posts p JOIN users u ON u.id=p.user_id WHERE parent_id=? ORDER BY id',[$r['id']]) as $reply):?><blockquote><b><?=h($reply['full_name'])?></b><p><?=h($reply['body'])?></p></blockquote><?php
endforeach;?><form method="post"><?php
csrf();?><input type="hidden" name="action" value="post"><input type="hidden" name="id" value="<?=$r['id']?>"><label>Reply<textarea name="body" required></textarea></label><button>Reply</button></form></section><?php
endforeach;?>
<?php
elseif($p==='mentorship'):?><?php
if($role!=='Mentor'):?><section class="panel"><h2>Become a mentor</h2><?php
$application=q('SELECT status FROM mentor_applications WHERE user_id=?',[$uid])->fetchColumn();
if($application):?><p>Application: <?=h($application)?></p><?php
elseif(($u['age']??0)>=18 && in_array($u['role'],['Student','Volunteer'])):?><form method="post"><?php
csrf();?><input type="hidden" name="action" value="mentor_apply"><label>Experience and motivation<textarea name="body" required maxlength="2000"></textarea></label><button>Submit application</button></form><?php
else:?><p>Mentor applications are for adults aged 18 and above. Set your age in Account Settings if missing.</p><?php
endif;?></section><?php
endif;
if($role==='Student'):?><h2>Available mentors</h2><?php
$mentors=rows("SELECT id,full_name,bio,interest FROM users WHERE role='Mentor' AND age>=18 AND active=1 AND id<>?",[$uid]);
if(!$mentors)echo '<p>No approved mentors yet. An administrator can approve a mentor account.</p>';
foreach($mentors as $m):?><section class="panel"><h3><?=h($m['full_name'])?></h3><p><?=h($m['interest'])?> · <?=h($m['bio'])?></p><form method="post"><?php
csrf();?><input type="hidden" name="action" value="mentor"><input type="hidden" name="id" value="<?=$m['id']?>"><label>Your learning goal<textarea name="body" required></textarea></label><button>Request mentorship</button></form></section><?php
endforeach;
endif;
if($role!=='Volunteer'):?><h2>My connections</h2><?php
foreach(rows('SELECT m.*,a.full_name student,b.full_name mentor FROM mentorship m JOIN users a ON a.id=m.user_id JOIN users b ON b.id=m.mentor_id WHERE m.user_id=? OR m.mentor_id=?',[$uid,$uid]) as $r):?><section class="panel"><b><?=h($r['student'])?> → <?=h($r['mentor'])?></b><p><?=h($r['goal'])?> · <?=h($r['status'])?></p><?php
if($r['mentor_id']==$uid&&$r['status']==='Pending'){
    act('accept','Accept',$r['id']);
    act('decline','Decline',$r['id']);
}?></section><?php
endforeach;?>
<?php
endif;
elseif($p==='members'):?><div class="cards"><?php
foreach(rows('SELECT id,full_name,role,bio,interest FROM users WHERE active=1') as $r):?><section class="panel"><img class="avatar" src="photo.php?id=<?=$r['id']?>" alt="Member profile picture"><h3><?=h($r['full_name'])?></h3><p><?=h($r['role'])?> · <?=h($r['interest'])?></p><p><?=h($r['bio'])?></p></section><?php
endforeach;?></div>
<?php
elseif($p==='settings'):?><section class="panel"><form method="post"><?php
csrf();?><input type="hidden" name="action" value="age"><?php
field('Your age (private)','age','number',(string)($u['age']??''));?><button>Save age</button></form></section><section class="panel"><form method="post"><?php
csrf();?><input type="hidden" name="action" value="password"><?php
field('Current password','old','password');
field('New password','new','password');?><button>Change password</button></form><button type="button" onclick="document.body.classList.toggle('large')">Toggle larger text</button><button type="button" onclick="document.body.classList.toggle('contrast')">Toggle high contrast</button></section>
<?php
elseif($p==='admin'):?><div class="stats"><?php
foreach(['Members'=>'users','Events'=>'events','Registrations'=>'registrations','Lessons completed'=>'progress','Discussions'=>'posts'] as $l=>$t)echo '<div><b>'.n('SELECT COUNT(*) FROM '.$t).'</b><small>'.$l.'</small></div>';?></div><h2 id="analytics">Engagement analytics</h2><a class="btn" href="portal.php?p=admin&csv=1">Download event report CSV</a><?php
foreach(rows('SELECT e.id,e.title,COUNT(r.user_id) total,SUM(CASE WHEN r.status=\'Attended\' THEN 1 ELSE 0 END) attended FROM events e LEFT JOIN registrations r ON e.id=r.event_id GROUP BY e.id,e.title') as $r):?><p><?=h($r['title'])?> — <?=$r['attended']?> / <?=$r['total']?> attended</p><progress max="<?=max(1,$r['total'])?>" value="<?=$r['attended']?>"></progress><?php
endforeach;?><h2 id="applications">Mentor applications</h2><?php
foreach(rows('SELECT a.*,u.full_name FROM mentor_applications a JOIN users u ON u.id=a.user_id ORDER BY a.id DESC') as $app):?><section class="panel"><b><?=h($app['full_name'])?></b><p><?=h($app['body'])?> · <?=h($app['status'])?></p><?php
if($app['status']==='Pending'):?><form method="post"><?php
csrf();?><input type="hidden" name="action" value="mentor_review"><input type="hidden" name="id" value="<?=$app['id']?>"><button name="decision" value="Approve">Approve</button> <button name="decision" value="Reject">Reject</button></form><?php
endif;?></section><?php
endforeach;?><h2 id="members">Manage members</h2><?php
foreach(rows('SELECT id,full_name,email,role,active FROM users') as $r):?><section class="panel"><b><?=h($r['full_name'])?></b> · <?=h($r['email'])?><?php
if($r['id']!=$uid):?><form method="post"><?php
csrf();?><input type="hidden" name="action" value="user"><input type="hidden" name="id" value="<?=$r['id']?>"><label>Role<select name="role"><?php
foreach(['Student','Volunteer','Mentor','Administrator'] as $role)echo '<option '.($role===$r['role']?'selected':'').'>'.$role.'</option>';?></select></label><label>Status<select name="active"><option value="1" <?=$r['active']?'selected':''?>>Active</option><option value="0" <?=!$r['active']?'selected':''?>>Disabled</option></select></label><button>Update member</button></form><?php
endif;?></section><?php
endforeach;?>
<?php
foreach(['events'=>'event','resources'=>'resource'] as $t=>$sing):?><h2 id="<?=h($t)?>">Manage <?=h($t)?></h2><?php
$edit=(int)($_GET['edit_'.$sing]??0);
$r=$edit?q("SELECT * FROM $t WHERE id=?",[$edit])->fetch():[];?><section class="panel"><h3><?=$edit?'Edit':'Create'?> <?=h($sing)?></h3><form method="post"><?php
csrf();?><input type="hidden" name="action" value="save_<?=$sing?>"><input type="hidden" name="id" value="<?=$edit?>"><?php
field('Title','title','text',$r['title']??'');
field('Category','category','text',$r['category']??'');?><label>Description / learning content<textarea name="body" required><?=h($r['body']??'')?></textarea></label><?php
if($t==='events'){
    field('Date','event_date','date',$r['event_date']??'');
    field('Location','location','text',$r['location']??'');
}?><button>Save <?=h($sing)?></button></form></section><?php
foreach(rows("SELECT * FROM $t") as $r):?><section class="panel"><b><?=h($r['title'])?></b> <a href="portal.php?p=admin&edit_<?=$sing?>=<?=$r['id']?>">Edit</a> <?php
act('delete_'.$sing,'Delete',$r['id']);?></section><?php
endforeach;
endforeach;?><h2 id="attendance">Attendance management</h2><?php
foreach(rows('SELECT r.*,u.full_name,e.title FROM registrations r JOIN users u ON u.id=r.user_id JOIN events e ON e.id=r.event_id') as $r):?><section class="panel"><?=h($r['full_name'])?> · <?=h($r['title'])?> · <?=h($r['status'])?><form method="post"><?php
csrf();?><input type="hidden" name="action" value="attend"><input type="hidden" name="id" value="<?=$r['user_id']?>"><input type="hidden" name="event_id" value="<?=$r['event_id']?>"><button>Mark attended</button></form></section><?php
endforeach;?><h2 id="moderation">Moderate discussions</h2><?php
foreach(rows('SELECT * FROM posts ORDER BY id DESC') as $r):?><section class="panel"><p><?=h($r['body'])?></p><?php
act('delete_post','Remove message',$r['id']);?></section><?php
endforeach;
endif;?></article></main><?php
foot();?>

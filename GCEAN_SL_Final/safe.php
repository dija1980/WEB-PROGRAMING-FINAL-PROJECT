<?php
if(!isset($uid,$p)){
    http_response_code(404);
    exit;
}
if(($u['age']??0)<10):?><section class="panel"><h2>For ages 10 and above</h2><p>Her Safe Space is available to members aged ten and above. Existing members can enter their age in Account Settings.</p><a class="btn" href="portal.php?p=settings">Account Settings</a></section><?php
else: $question='';
$matches=[];
$asked=false;
if($_SERVER['REQUEST_METHOD']==='POST'&&isset($_POST['question'])){
    verify_token();
    $asked=true;
    $question=trim(substr($_POST['question'],0,1000));
    $text=strtolower($question);
    $knowledge=json_decode(file_get_contents(__DIR__.'/knowledge.json'),true);
    foreach($knowledge as $entry){
        $score=0;
        foreach(explode(' ',$entry['keywords']) as $word)if(strlen($word)>2&&preg_match('/\b'.preg_quote($word,'/').'\b/i',$text))$score++;
        if($score)$matches[]=[$score,$entry];
    }
    usort($matches,fn($a,$b)=>$b[0]<=>$a[0]);
}?>
<?php
if($asked):?><section class="panel detail" id="safe-answer" tabindex="-1"><h2>Educational guidance</h2><?php
if(preg_match('/suicid|kill myself|self.harm|immediate danger|rape|assault/i',$question)):?><p>If you are in danger or might hurt yourself, contact a trusted adult or healthcare professional immediately and seek local emergency assistance. You deserve support.</p><?php
endif;?><?php
if($matches):foreach(array_slice($matches,0,1) as $match):?><h3><?=h($match[1]['title'])?></h3><div class="lesson-body"><?=h($match[1]['body'])?></div><a href="portal.php?p=resources&q=<?=urlencode($match[1]['title'])?>">Related lesson →</a><?php
endforeach;
else:?><p>We could not find a reliable answer. Try a specific topic or speak to a trusted adult, teacher or healthcare professional.</p><?php
endif;?></section><?php
endif;?><?php
if($asked):?><script>document.getElementById("safe-answer").focus();document.getElementById("safe-answer").scrollIntoView({block:"start"});</script><?php
endif;?><div class="welcome"><div><small>ASK FREELY · LEARN CONFIDENTLY</small><h2>There is no shame in asking.</h2><p>Your body, education, emotions and future matter.</p></div><img src="assets/images/community.jpg" alt="Girls supporting one another"></div><section class="panel"><p>Private educational search. Questions are not saved by this application or posted to the forum. Do not include names or identifying details. This is a curated knowledge base, not a doctor or AI chat service.</p><form method="post"><?php
csrf();?><input type="hidden" name="action" value="safe_search"><label>Your personal question<textarea name="question" required maxlength="1000" placeholder="What would you like to understand?"><?=h($question)?></textarea></label><button>Get guidance</button></form><p>Try:</p><?php
foreach(["Why do I have white discharge?","What is puberty?","How can I manage stress?"] as $example):?><form method="post" class="inline"><?php
csrf();?><input type="hidden" name="action" value="safe_search"><button name="question" value="<?=h($example)?>"><?=h($example)?></button></form><?php
endforeach;?></section><p>For ages 10–12, start with puberty and personal safety. Older members can explore relationships, reproductive health and career guidance. Essential safety information is available to all eligible members.</p><?php
endif;?>

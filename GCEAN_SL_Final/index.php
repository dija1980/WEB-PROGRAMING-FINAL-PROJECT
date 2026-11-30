<?php
require 'config.php';
head('Home');?> <main id="main"><section class="hero"><div class="hero-copy"><small>EDUCATE · EMPOWER · ADVOCATE</small><h1>Her potential.<br><em>Our purpose.</em><br>Endless possibilities.</h1><p>A community-driven platform empowering girls in Sierra Leone through education, skills development, mentorship and meaningful opportunities.</p><a class="btn" href="signup.php">Join Our Community →</a> <a class="btn outline" href="about.php">Learn More</a></div><div class="hero-image"><img src="assets/images/hero.jpg" alt="Three smiling students holding notebooks, including a student with albinism"></div></section><section class="features" id="programmes"><?php
foreach(['resources'=>['✦','Education Support','Access learning materials and academic guidance.'],'mentorship'=>['♧','Mentorship','Connect with experienced role models.'],'events'=>['▦','Events & Workshops','Join skills training and awareness programmes.'],'community'=>['♡','Community','Engage, share ideas and grow together.']] as $k=>$f):?><a class="feature" href="login.php"><b><?=$f[0]?></b><div><h3><?=$f[1]?></h3><p><?=$f[2]?></p></div></a><?php
endforeach;?></section><section class="about" id="about"><img src="assets/images/community.jpg" alt="Group of smiling schoolgirls"><div><h2>About GCEAN-SL</h2><p>An academic platform inspired by girls’ education, empowerment and equal opportunities in Sierra Leone.</p><p>Our mission is to make learning, mentorship and community participation accessible.</p><a class="btn outline" href="about.php">Read more</a> <a class="btn" href="login.php">Become a member →</a></div><div class="stats"><?php
try{
    foreach(['Members'=>'users','Resources'=>'resources','Events'=>'events'] as $l=>$t)echo '<div><b>'.n('SELECT COUNT(*) FROM '.$t).'</b><small>'.$l.'</small></div>';
}
catch(Throwable $e){
    echo 'Statistics available after database setup.';
}?></div></section></main><?php
foot();?>

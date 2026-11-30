<?php
require 'config.php';
$signup=basename($_SERVER['SCRIPT_NAME'])==='signup.php';
$error='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    verify_token();
    try{
        $email=trim($_POST['email']);
        $pw=$_POST['password'];
        if($signup){
            $age=filter_var($_POST['age']??null,FILTER_VALIDATE_INT);
            if($age===false||$age<1||$age>120)throw new Exception('Enter a valid age.');
            $name=trim($_POST['full_name']);
            $role=$_POST['role'];
            if(!$name||!filter_var($email,FILTER_VALIDATE_EMAIL)||strlen($pw)<8||!in_array($role,['Student','Volunteer']))throw new Exception('Enter valid details and at least eight password characters.');
            q('INSERT INTO users(full_name,email,password_hash,role,interest,age) VALUES(?,?,?,?,?,?)',[$name,$email,password_hash($pw,PASSWORD_DEFAULT),$role,$_POST['interest'],$age]);
            go('login.php?created=1');
        }
        else{
            $u=q('SELECT * FROM users WHERE email=? AND active=1',[$email])->fetch();
            if(!$u||!password_verify($pw,$u['password_hash']))throw new Exception('Invalid email or password.');
            session_regenerate_id(true);
            $_SESSION['user_id']=$u['id'];
            go('portal.php');
        }
    }
    catch(PDOException $e){
        $error='Database unavailable or email already registered.';
    }
    catch(Exception $e){
        $error=$e->getMessage();
    }
}
head($signup?'Register':'Login');?> <main id="main" class="auth"><div><img src="assets/images/hero.jpg" alt="Students together"></div><section class="panel"><h1><?=$signup?'Join our community':'Welcome back'?></h1><?php
if($error||isset($_GET['created']))echo '<p role="alert">'.h($error?:'Account created. Please log in.').'</p>';?><form method="post"><?php
csrf();
if($signup){
    field('Full name','full_name');
    field('How old are you?','age','number');?><label>Role<select name="role"><option>Student</option><option>Volunteer</option></select></label><p>Students learn and receive support. Volunteers contribute through outreach and advocacy. Adult mentors apply after registration.</p><label>Interest<select name="interest"><option>Education</option><option>Technology</option><option>Leadership</option></select></label><?php
}
field('Email','email','email');
field('Password (8 characters minimum)','password','password');?><button><?=$signup?'Create account':'Log in'?></button></form><a href="<?=$signup?'login.php':'signup.php'?>"><?=$signup?'Already registered? Log in':'Create an account'?></a></section></main><p class="auth-motto">Every girl deserves a chance.</p><?php
foot();?>

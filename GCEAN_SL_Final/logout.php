<?php
require 'config.php';
if($_SERVER['REQUEST_METHOD']!=='POST'){
    http_response_code(405);
    exit;
}
verify_token();
$_SESSION=[];
setcookie(session_name(),'',time()-3600,'/');
session_destroy();
go('login.php');
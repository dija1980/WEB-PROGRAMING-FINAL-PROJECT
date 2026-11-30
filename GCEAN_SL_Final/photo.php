<?php
require 'config.php';
require_login();
$u=q('SELECT photo,photo_type FROM users WHERE id=? AND active=1',[(int)$_GET['id']])->fetch();
if(!$u||!$u['photo']){
    header('Content-Type: image/svg+xml');
    readfile('assets/gcean-original-emblem.svg');
    exit;
}
header('Content-Type: '.$u['photo_type']);
header('X-Content-Type-Options: nosniff');
echo $u['photo'];
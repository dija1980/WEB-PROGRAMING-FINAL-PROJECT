<?php
declare(strict_types=1);
ini_set('session.use_strict_mode', '1');
ini_set('session.use_only_cookies', '1');
if (session_status() === PHP_SESSION_NONE) {
    session_set_cookie_params([
        'httponly' => true,
        'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
        'samesite' => 'Lax',
        'path' => '/',
    ]);
    session_start();
}
const DB_HOST = '127.0.0.1';
const DB_NAME = 'gcean_final';
const DB_USER = 'root';
const DB_PASS = '';
function db(): PDO
{
    static $pdo = null;
    if ($pdo === null) {
        $pdo = new PDO(
            'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4',
            DB_USER,
            DB_PASS,
            [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES => false,
            ]
        );
    }
    return $pdo;
}
function h(?string $value): string
{
    return htmlspecialchars($value ?? '', ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}
function token(): string
{
    return $_SESSION['csrf'] ??= bin2hex(random_bytes(32));
}
function verify_token(): void
{
    if (!hash_equals(token(), (string) ($_POST['csrf'] ?? ''))) {
        http_response_code(403);
        exit('Your form expired. Go back, refresh and try again.');
    }
}
function signed_in(): bool
{
    return isset($_SESSION['user_id']);
}
function require_login(): void
{
    if (!signed_in()) {
        header('Location: login.php');
        exit;
    }
}
function q($s,$a=[]){
    $x=db()->prepare($s);
    $x->execute($a);
    return $x;
}
function rows($s,$a=[]){
    return q($s,$a)->fetchAll();
}
function n($s,$a=[]){
    return (int)q($s,$a)->fetchColumn();
}
function go($s){
    header('Location: '.$s);
    exit;
}
function csrf(){
    echo '<input type="hidden" name="csrf" value="'.h(token()).'">';
}
function field($l,$k,$t='text',$v=''){
    echo '<label>'.h($l).'<input required name="'.$k.'" type="'.$t.'" value="'.h($v).'"></label>';
}
function act($a,$l,$id=0){
    echo '<form method="post" class="inline">';
    csrf();
    echo '<input type="hidden" name="action" value="'.$a.'"><input type="hidden" name="id" value="'.$id.'"><button>'.h($l).'</button></form>';
}
function head($t){?><!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title><?=h($t)?> | GCEAN-SL</title><link rel="stylesheet" href="assets/style.css"><body><a class="skip" href="#main">Skip to content</a><div class="top">EDUCATION WITHOUT BARRIERS <span>Freetown, Sierra Leone · Academic demonstration</span></div><header><a class="brand" href="index.php"><img src="assets/gcean-original-emblem.svg" alt=""><div><b>GCEAN-SL</b><small>Girl Child Education Advocacy Network<br>Sierra Leone</small></div></a><nav><a href="index.php">Home</a><a href="about.php">About Us</a><a href="index.php#programmes">Programmes</a><a href="login.php">Events</a><a href="login.php">Resources</a><?php
    if(signed_in()):?><a class="btn" href="login.php">Dashboard</a><?php
    else:?><a class="btn outline" href="login.php">Log In</a><a class="btn" href="signup.php">Join Now</a><?php
    endif;?></nav></header><?php
}
function foot(){
    echo '<footer><b>GCEAN-SL</b><p>Learning opens doors. Every girl deserves a chance.</p><small>Independent academic demonstration · Illustrative images · DCOMP207</small></footer></body></html>';
}
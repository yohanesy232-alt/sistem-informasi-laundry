<?php
if(session_status()===PHP_SESSION_NONE) session_start();
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function redirect($u){header('Location: '.$u);exit;}
function csrf_token(){if(empty($_SESSION['csrf_token']))$_SESSION['csrf_token']=bin2hex(random_bytes(32));return $_SESSION['csrf_token'];}
function csrf_field(){return '<input type="hidden" name="csrf_token" value="'.e(csrf_token()).'">';}
function verify_csrf(){if($_SERVER['REQUEST_METHOD']!=='POST'||!hash_equals($_SESSION['csrf_token']??'',$_POST['csrf_token']??'')){http_response_code(403);exit('Permintaan tidak valid.');}}
function require_login(){if(empty($_SESSION['user']))redirect('/laundry/index.php');}
function require_admin(){require_login();if($_SESSION['user']['level']!=='admin'){http_response_code(403);exit('Akses ditolak.');}}
function flash($m,$t='success'){$_SESSION['flash']=['message'=>$m,'type'=>$t];}
function show_flash(){if(!empty($_SESSION['flash'])){$f=$_SESSION['flash'];unset($_SESSION['flash']);echo '<div class="alert alert-'.e($f['type']).'">'.e($f['message']).'</div>';}}

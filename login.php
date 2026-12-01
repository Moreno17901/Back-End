<?php require_once __DIR__.'/../config.php';
if($_SERVER['REQUEST_METHOD']!=='POST')respond(false,'POST required',null,405);$d=body_json();$email=strtolower(trim($d['email']??''));$pw=$d['password']??'';
$q=$pdo->prepare('SELECT id,full_name,email,password,role FROM users WHERE email=?');$q->execute([$email]);$u=$q->fetch();if(!$u||!password_verify($pw,$u['password']??''))respond(false,'Invalid email or password.',null,401);
session_regenerate_id(true);$_SESSION['user']=['id'=>(int)$u['id'],'full_name'=>$u['full_name'],'email'=>$u['email'],'role'=>$u['role']];respond(true,'Login successful.', $_SESSION['user']);

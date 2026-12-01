<?php
require_once __DIR__.'/../config.php';
if($_SERVER['REQUEST_METHOD']!=='POST') respond(false,'POST required',null,405);
$d=body_json();
$name=trim($d['full_name']??'');
$email=strtolower(trim($d['email']??''));
$pw=$d['password']??'';
if(!$name||!filter_var($email,FILTER_VALIDATE_EMAIL)||strlen($pw)<8) respond(false,'Enter a name, valid email, and password of at least 8 characters.',null,400);
$q=$pdo->prepare('SELECT id FROM users WHERE email=?');
$q->execute([$email]);
if($q->fetch()) respond(false,'Email already registered.',null,409);
$q=$pdo->prepare("INSERT INTO users(full_name,email,password,role) VALUES(?,?,?,'student')");
$q->execute([$name,$email,password_hash($pw,PASSWORD_DEFAULT)]);
respond(true,'Account created. You can now log in.');

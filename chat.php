<?php require_once __DIR__.'/../config.php';require_login();if($_SERVER['REQUEST_METHOD']!=='POST')respond(false,'POST required',null,405);$d=body_json();$message=trim($d['message']??'');if(!$message)respond(false,'Please enter a message.',null,400);
// AI provider integration intentionally not configured yet. Avoid exposing API keys in frontend.
respond(true,'AI endpoint placeholder. Connect a server-side AI provider key and service before enabling chatbot replies.',['reply'=>'I can help you navigate Foundry. The AI service is not configured yet.']);

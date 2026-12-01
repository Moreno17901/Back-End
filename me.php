<?php require_once __DIR__.'/../config.php'; if(empty($_SESSION['user']))respond(false,'Not logged in.',null,401);respond(true,'Current user.',$_SESSION['user']);

<?php
require_once __DIR__ . '/../includes/turnstile.php';

/**
 * Tela de entrada (Cloudflare Turnstile). Ao confirmar o desafio, libera a sessão para o site.
 */
function handleCaptcha() {
    $erro = null;
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $verificacao = turnstileAtivo()
            ? turnstileValidar($_POST['cf-turnstile-response'] ?? '', $_SERVER['REMOTE_ADDR'] ?? null)
            : ['ok' => true, 'motivo' => ''];
        if ($verificacao['ok']) {
            $_SESSION['captcha_ok'] = true;
            redirecionar('home');
        }
        $erro = $verificacao['motivo'];
    }
    require __DIR__ . '/../views/captcha/index.php';
}

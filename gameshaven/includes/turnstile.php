<?php
/**
 * Cloudflare Turnstile (verificação de robô).
 * O widget coloca o token no formulário (campo cf-turnstile-response). O servidor confere o
 * token com a chave secreta no endpoint siteverify, antes de processar o formulário.
 */
function turnstileConfig() {
    return require __DIR__ . '/../config/turnstile.php';
}

function turnstileAtivo() {
    $cfg = turnstileConfig();
    return !empty($cfg['ativo'])
        && trim((string) $cfg['sitekey']) !== ''
        && trim((string) $cfg['secret']) !== '';
}

/** HTML do widget (script da Cloudflare + caixa do desafio). Vazio se a verificação estiver desligada. */
function turnstileWidget() {
    if (!turnstileAtivo()) {
        return '';
    }
    $chave = htmlspecialchars((string) turnstileConfig()['sitekey'], ENT_QUOTES, 'UTF-8');
    return '<script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>'
         . '<div class="cf-turnstile" data-sitekey="' . $chave . '"></div>';
}

/**
 * Confere o token com a Cloudflare. Retorna ['ok' => bool, 'motivo' => string].
 * Os tokens são de uso único e expiram.
 */
function turnstileValidar($token, $ip = null) {
    $cfg = turnstileConfig();
    $token = trim((string) $token);
    if ($token === '') {
        return ['ok' => false, 'motivo' => 'Confirme que você não é um robô e tente novamente.'];
    }

    $corpo = ['secret' => $cfg['secret'], 'response' => $token];
    if ($ip !== null && $ip !== '') {
        $corpo['remoteip'] = $ip;
    }

    $ch = curl_init($cfg['endpoint']);
    curl_setopt_array($ch, [
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => json_encode($corpo),
        CURLOPT_HTTPHEADER => ['Content-Type: application/json'],
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => (int) $cfg['timeout'],
        CURLOPT_SSL_VERIFYPEER => (bool) $cfg['verificar_certificado'],
        CURLOPT_SSL_VERIFYHOST => $cfg['verificar_certificado'] ? 2 : 0,
    ]);
    $resposta = curl_exec($ch);
    $http = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    if ($resposta === false || $http !== 200) {
        return ['ok' => false, 'motivo' => 'Não foi possível verificar agora. Tente novamente.'];
    }
    $json = json_decode((string) $resposta, true);
    if (is_array($json) && !empty($json['success'])) {
        return ['ok' => true, 'motivo' => ''];
    }
    return ['ok' => false, 'motivo' => 'Verificação inválida ou expirada. Tente novamente.'];
}

<?php
/**
 * Cloudflare Turnstile: verificação de robô no login, no cadastro e na entrada do site.
 *
 *
 * A chave secreta fica só no servidor.
 */
return [
    'ativo' => true,                       // false desliga, mesmo com as chaves preenchidas
    'sitekey' => '0x4AAAAAAGaPUz7EaUaoraS3',                       // chave do site (pública)
    'secret' => '0x4AAAAAAGaPUy-SAGn_8kOy9Q82cdKTFzA',                        // chave secreta (privada)
    'endpoint' => 'https://challenges.cloudflare.com/turnstile/v0/siteverify',
    'verificar_certificado' => true,
    'timeout' => 10,
];

<?php
/* Tela de entrada com Cloudflare Turnstile. Espera: $erro (ou null). */
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>GamesHaven - Verificação de segurança</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/auth.css">
</head>
<body>
<div class="wrapper">
<div class="conteudo pagina centro" style="padding-top:60px;">
    <h1 class="titulo-pagina">Verificação de segurança</h1>
    <p class="subtitulo">Confirme que você é uma pessoa para entrar na GamesHaven.</p>

    <?php if (!empty($erro)): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>

    <div class="painel" style="max-width:420px; margin:0 auto;">
        <form method="post" action="index.php?page=captcha">
            <?= turnstileWidget() ?>
            <button type="submit" class="btn" style="margin-top:14px;">Continuar</button>
        </form>
        <p><small>Verificação feita pela Cloudflare Turnstile.</small></p>
    </div>
</div>
</div>
</body>
</html>

<?php
/* Primeiro acesso do admin provisório. Espera: $erro, $email. */
$paginaAtual = 'primeiro_acesso';
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Primeiro acesso</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/auth.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina centro" style="padding-top:40px;">
    <h1 class="titulo-pagina">Configure sua conta de administrador</h1>
    <p class="subtitulo">Por segurança, antes de usar o painel você precisa trocar a senha provisória e cadastrar um e-mail real.</p>

    <?php if (!empty($erro)): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>

    <div class="painel" style="max-width:520px; margin:0 auto;">
        <form method="post" action="index.php?page=primeiro_acesso">
            <label>E-mail da conta *</label>
            <input type="email" name="email" value="<?= esc($email) ?>" placeholder="seu.email@exemplo.com" required>

            <label>Nova senha *</label>
            <input type="password" name="senha" id="senha" autocomplete="new-password" required>
            <?php $idCampo = 'senha'; require __DIR__ . '/../partials/_forca_senha.php'; ?>

            <label>Confirme a nova senha *</label>
            <input type="password" name="confirmar_senha" autocomplete="new-password" required>

            <button type="submit" class="btn" style="margin-top:14px;">Salvar e entrar</button>
        </form>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

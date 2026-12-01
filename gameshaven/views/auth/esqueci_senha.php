<?php
/* Pedido de redefinição de senha. Espera: $erro, $enviado, $email. */
$paginaAtual = 'esqueci_senha';
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Esqueci minha senha</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/auth.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina centro" style="padding-top:40px;">
    <h1 class="titulo-pagina">Esqueci minha senha</h1>
    <p class="subtitulo">Informe o e-mail da sua conta. Nossa equipe analisa o pedido e envia uma senha provisória para você.</p>

    <?php if (!empty($erro)): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>

    <?php if (!empty($enviado)): ?>
        <div class="sucesso">Pedido recebido. Se o e-mail estiver cadastrado, a equipe entrará em contato por ele em breve.</div>
        <p><a href="index.php?page=login" style="text-decoration:underline;">Voltar para o login</a></p>
    <?php else: ?>
        <div class="painel" style="max-width:480px; margin:0 auto;">
            <form method="post" action="index.php?page=esqueci_senha">
                <label>E-mail da conta</label>
                <input type="email" name="email" value="<?= esc($email ?? '') ?>" required>
                <button type="submit" class="btn" style="margin-top:14px;">Enviar pedido</button>
            </form>
        </div>
        <p style="margin-top:18px;"><a href="index.php?page=login" style="text-decoration:underline;">Voltar para o login</a></p>
    <?php endif; ?>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

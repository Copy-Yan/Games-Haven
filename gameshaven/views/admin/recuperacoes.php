<?php
/* Pedidos de recuperação de senha. Espera: $pendentes, $recentes, $erro, $sucesso, $mensagemTexto, $mailto. */
$paginaAtual = 'admin_recuperacoes';
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Recuperação de senha</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/admin.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina">
    <h1 class="titulo-pagina">Recuperação de senha</h1>
    <p class="subtitulo"><a href="index.php?page=admin" style="text-decoration:underline;">&larr; Voltar ao painel</a></p>

    <?php if (!empty($erro)): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>
    <?php if (!empty($sucesso)): ?><div class="sucesso"><?= esc($sucesso) ?></div><?php endif; ?>

    <?php if (!empty($mensagemTexto)): ?>
    <div class="painel" style="margin-bottom:22px;">
        <h3 style="margin-top:0;">Mensagem para o usuário</h3>
        <p style="font-size:13px; color:var(--text-muted);">Envie pelo seu e-mail. Esta senha não aparece de novo.</p>
        <textarea readonly rows="9" style="width:100%; font-family:monospace;" onclick="this.select()"><?= esc($mensagemTexto) ?></textarea>
        <p style="margin-top:12px;">
            <a class="btn small" href="<?= esc($mailto) ?>">Abrir no meu e-mail</a>
        </p>
    </div>
    <?php endif; ?>

    <h3 class="secao-titulo">Pedidos pendentes</h3>
    <div class="nota-tabela-wrap">
    <table class="tabela">
        <thead><tr><th>Pedido em</th><th>Usuário</th><th>Apelido</th><th>E-mail</th><th>Conta criada em</th><th>Ações</th></tr></thead>
        <tbody>
        <?php foreach ($pendentes as $p): ?>
            <tr>
                <td><?= formatarData($p['criado_em']) ?></td>
                <td><?= esc($p['nome_usuario']) ?></td>
                <td><?= esc($p['nickname']) ?></td>
                <td><?= esc($p['email']) ?></td>
                <td><?= formatarData($p['conta_criada']) ?></td>
                <td>
                    <form method="post" action="index.php?page=admin_recuperacoes" style="display:inline;">
                        <input type="hidden" name="id" value="<?= (int) $p['id_pedido'] ?>">
                        <button type="submit" name="acao" value="atender" class="btn small">Atender (gerar senha)</button>
                    </form>
                    <form method="post" action="index.php?page=admin_recuperacoes" style="display:inline;">
                        <input type="hidden" name="id" value="<?= (int) $p['id_pedido'] ?>">
                        <button type="submit" name="acao" value="cancelar" class="btn small outline">Cancelar</button>
                    </form>
                </td>
            </tr>
        <?php endforeach; ?>
        <?php if (!$pendentes): ?>
            <tr><td colspan="6" class="vazio">Nenhum pedido pendente.</td></tr>
        <?php endif; ?>
        </tbody>
    </table>
    </div>

    <h3 class="secao-titulo" style="margin-top:28px;">Últimos pedidos tratados</h3>
    <div class="nota-tabela-wrap">
    <table class="tabela">
        <thead><tr><th>Pedido em</th><th>Usuário</th><th>E-mail</th><th>Situação</th><th>Tratado em</th></tr></thead>
        <tbody>
        <?php foreach ($recentes as $r): ?>
            <tr>
                <td><?= formatarData($r['criado_em']) ?></td>
                <td><?= esc($r['nome_usuario']) ?></td>
                <td><?= esc($r['email']) ?></td>
                <td><?= $r['status'] === 'atendido' ? 'Atendido' : 'Cancelado' ?></td>
                <td><?= $r['atendido_em'] ? formatarData($r['atendido_em']) : '-' ?></td>
            </tr>
        <?php endforeach; ?>
        <?php if (!$recentes): ?>
            <tr><td colspan="5" class="vazio">Nenhum pedido tratado ainda.</td></tr>
        <?php endif; ?>
        </tbody>
    </table>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

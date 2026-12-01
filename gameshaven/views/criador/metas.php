<?php
/* Metas do criador: criar meta e acompanhar. Espera: $metas, $valores, $erro, $sucesso. */
$paginaAtual = 'criador';
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Minhas metas</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/metas.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina">
    <h1 class="titulo-pagina">Minhas metas de doações</h1>
    <p class="subtitulo"><a href="index.php?page=criador" style="text-decoration:underline;">&larr; Voltar ao painel do criador</a></p>

    <?php if ($sucesso): ?><div class="sucesso"><?= esc($sucesso) ?></div><?php endif; ?>
    <?php if ($erro): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>

    <div class="meta-aviso">Quando a meta for atingida, você pode criar um jogo no painel de adicionar jogo. Cada meta libera um jogo.</div>

    <div class="meta-form-caixa">
        <h3 style="margin-top:0;">Nova meta</h3>
        <form method="post" action="index.php?page=criador_metas">
            <label>Título da meta *</label>
            <input type="text" name="titulo" value="<?= esc($valores['titulo']) ?>" maxlength="100" placeholder="Ex.: Meu próximo jogo de plataforma" required>
            <label>Descrição</label>
            <textarea name="descricao" maxlength="250" placeholder="Conte aos apoiadores o que você quer criar."><?= esc($valores['descricao']) ?></textarea>
            <label>Valor da meta (R$) *</label>
            <input type="text" name="valor_meta" value="<?= esc($valores['valor_meta']) ?>" placeholder="500,00" required>
            <button type="submit" class="btn">Criar meta</button>
        </form>
    </div>

    <h3 class="secao-titulo" style="margin-top:28px;">Suas metas</h3>
    <div class="metas-grade">
        <?php foreach ($metas as $m):
            $pct = $m['valor_meta'] > 0 ? min(100, round(($m['arrecadado'] / $m['valor_meta']) * 100)) : 0;
            $situacao = ['aberta' => 'Aberta', 'atingida' => 'Atingida: pode criar um jogo', 'usada' => 'Usada: jogo criado'][$m['status']];
        ?>
        <div class="meta-card">
            <span class="meta-situacao <?= esc($m['status']) ?>"><?= esc($situacao) ?></span>
            <h3><?= esc($m['titulo']) ?></h3>
            <p><?= esc($m['descricao'] ?: 'Sem descrição.') ?></p>
            <div class="meta-progresso"><span style="width:<?= (int) $pct ?>%;"></span></div>
            <div class="meta-valores">
                <span><strong><?= formatarPreco($m['arrecadado']) ?></strong> de <?= formatarPreco($m['valor_meta']) ?></span>
                <span><?= (int) $pct ?>%</span>
            </div>
            <?php if ($m['status'] === 'aberta'): ?>
                <div class="meta-acoes"><a href="index.php?page=metas" class="btn small outline">Ver na página pública</a></div>
            <?php endif; ?>
        </div>
        <?php endforeach; ?>
        <?php if (!$metas): ?>
            <p style="color:var(--text-muted);">Você ainda não criou metas.</p>
        <?php endif; ?>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

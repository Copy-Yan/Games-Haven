<?php $paginaAtual = 'metas'; $erroFlash = mensagemFlash('erro'); $sucesso = mensagemFlash('sucesso'); ?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Metas de criadores</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/metas.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina">
    <h1 class="titulo-pagina">Metas de criadores</h1>
    <p class="subtitulo">Apoie um criador até a meta dele. Quando a meta é atingida, o criador libera a criação de um novo jogo.</p>
    <?php if ($sucesso): ?><div class="sucesso"><?= esc($sucesso) ?></div><?php endif; ?>
    <?php if ($erroFlash): ?><div class="erro"><?= esc($erroFlash) ?></div><?php endif; ?>

    <div class="meta-aviso">Doações para uma meta não dão desconto em jogos. O valor ajuda o criador a chegar à meta e liberar um novo jogo.</div>

    <div class="metas-grade">
        <?php foreach ($metas as $m):
            $pct = $m['valor_meta'] > 0 ? min(100, round(($m['arrecadado'] / $m['valor_meta']) * 100)) : 0;
        ?>
        <div class="meta-card">
            <span class="meta-situacao">Aberta</span>
            <h3><?= esc($m['titulo']) ?></h3>
            <span class="meta-criador">por <?= esc($m['criador_nome']) ?></span>
            <p><?= esc($m['descricao'] ?: 'Sem descrição.') ?></p>
            <div class="meta-progresso"><span style="width:<?= (int) $pct ?>%;"></span></div>
            <div class="meta-valores">
                <span><strong><?= formatarPreco($m['arrecadado']) ?></strong> de <?= formatarPreco($m['valor_meta']) ?></span>
                <span><?= (int) $pct ?>%</span>
            </div>
            <div class="meta-acoes">
                <?php if (estaLogado()): ?>
                    <a href="index.php?page=meta_doar&id=<?= (int) $m['id_metas'] ?>" class="btn small">Apoiar esta meta</a>
                <?php else: ?>
                    <a href="index.php?page=login" class="btn small outline">Entre para apoiar</a>
                <?php endif; ?>
            </div>
        </div>
        <?php endforeach; ?>
        <?php if (!$metas): ?>
            <p style="color:var(--text-muted);">Nenhuma meta aberta no momento.</p>
        <?php endif; ?>
    </div>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

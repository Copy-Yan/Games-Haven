<?php
/* Doação para uma meta. Espera: $meta, $metodo, $valorPadrao, $usuario, $endereco, $erro. */
$paginaAtual = 'metas';
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
<title>GamesHaven - Apoiar meta</title>
<link rel="stylesheet" href="public/css/base.css">
<link rel="stylesheet" href="public/css/checkout.css">
<link rel="stylesheet" href="public/css/metas.css">
</head>
<body>
<div class="wrapper">
<?php require __DIR__ . '/../../includes/header.php'; ?>
<div class="conteudo pagina">
    <h1 class="titulo-pagina">APOIAR META &#127919;</h1>
    <p class="subtitulo"><a href="index.php?page=metas" style="text-decoration:underline;">&larr; Voltar às metas</a></p>

    <?php if ($erro): ?><div class="erro"><?= esc($erro) ?></div><?php endif; ?>

    <div class="meta-resumo-doacao">
        <strong style="font-size:17px;"><?= esc($meta['titulo']) ?></strong>
        <div style="color:var(--text-muted); font-size:13px;">por <?= esc($meta['criador_nome']) ?> &middot; meta de <?= formatarPreco($meta['valor_meta']) ?> &middot; arrecadado <?= formatarPreco($meta['arrecadado']) ?></div>
    </div>

    <form method="post" action="index.php?page=meta_doar&id=<?= (int) $meta['id_metas'] ?>" class="checkout-form">
        <input type="hidden" name="metodo" value="<?= esc($metodo) ?>">

        <div class="checkout-linha">
            <div class="painel checkout-painel">
                <h3 style="margin-top:0;">&#128100; Dados do Doador</h3>
                <label>Nome Completo</label>
                <input type="text" name="nome_completo" value="<?= esc($usuario['nickname'] ?? '') ?>" required>
                <label>E-mail</label>
                <input type="email" name="email" value="<?= esc($usuario['email'] ?? '') ?>" required>
                <label>Telefone</label>
                <input type="tel" name="telefone">
            </div>

            <?php require __DIR__ . '/../partials/_form_endereco.php'; ?>
        </div>

        <div class="painel checkout-painel checkout-largura-total">
            <h3 style="margin-top:0;">&#128179; Forma de Pagamento</h3>
            <div class="metodos-pagamento">
                <a href="index.php?page=meta_doar&id=<?= (int) $meta['id_metas'] ?>&metodo=cartao+credito" class="metodo-opcao <?= $metodo === 'cartao credito' ? 'selecionado' : '' ?>">Cartão de Crédito</a>
                <a href="index.php?page=meta_doar&id=<?= (int) $meta['id_metas'] ?>&metodo=cartao+debito" class="metodo-opcao <?= $metodo === 'cartao debito' ? 'selecionado' : '' ?>">Cartão de Débito</a>
                <a href="index.php?page=meta_doar&id=<?= (int) $meta['id_metas'] ?>&metodo=pix" class="metodo-opcao <?= $metodo === 'pix' ? 'selecionado' : '' ?>">PIX</a>
            </div>

            <?php if ($metodo === 'pix'): ?>
                <h4>Informações do Pix</h4>
                <label>Chave Pix</label>
                <input type="text" value="pix@gameshaven.com" disabled>
                <label>Nome do Cliente</label>
                <input type="text" name="nome_pix" value="<?= esc($usuario['nickname'] ?? '') ?>">
                <div class="qrcode-caixa">
                    <img src="public/assets/qrcode_pix.jpg" alt="QR Code Pix" class="qrcode-img"><br>
                    ESCANEIE O QR CODE<br>
                    Abra o app do seu banco, escaneie e pague.<br>
                    O pagamento é aprovado em poucos segundos!
                </div>
            <?php else: ?>
                <h4>Informações do Cartão</h4>
                <label>Número do cartão</label>
                <input type="text" name="numero_cartao" placeholder="---- ---- ---- ----" maxlength="19" required>
                <div style="display:flex; gap:16px;">
                    <div style="flex:2;">
                        <label>Nome do Cartão</label>
                        <input type="text" name="nome_cartao" required>
                    </div>
                    <div style="flex:1;">
                        <label>Validade</label>
                        <input type="text" name="validade" placeholder="MM/AAAA" maxlength="7" required>
                    </div>
                    <div style="flex:1;">
                        <label>CVV</label>
                        <input type="text" name="cvv" maxlength="4" required>
                    </div>
                </div>
            <?php endif; ?>
        </div>

        <div class="resumo-pedido checkout-resumo">
            <h3>&#128176; Valor da doação</h3>
            <label style="margin:10px 16px 0; display:block; text-align:left;">Valor (R$)</label>
            <input type="text" name="valor" value="<?= esc($valorPadrao) ?>" class="checkout-campo-valor" required>
            <p style="margin:6px 0 16px; font-size:12px; color:var(--text-muted);">Esta doação ajuda a meta. Ela não dá desconto em jogos.</p>
        </div>

        <div class="checkout-acoes">
            <a href="index.php?page=metas" class="btn outline">&larr; CANCELAR</a>
            <button type="submit" class="btn">&#128274; FINALIZAR DOAÇÃO</button>
        </div>
    </form>
</div>
<?php require __DIR__ . '/../../includes/footer.php'; ?>
</div>
</body>
</html>

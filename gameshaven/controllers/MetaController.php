<?php
require_once __DIR__ . '/../models/MetaDoacao.php';
require_once __DIR__ . '/../models/Doacao.php';
require_once __DIR__ . '/../models/Endereco.php';
require_once __DIR__ . '/../models/NotaFiscal.php';
require_once __DIR__ . '/../includes/endereco.php';

/** Página pública: metas abertas para apoio. */
function handleMetasPublico() {
    $metas = (new MetaDoacao())->listarAbertas();
    require __DIR__ . '/../views/metas/lista.php';
}

/** Doação para uma meta de doações (exige login). */
function handleMetaDoar() {
    exigirLogin();
    $id = (int) ($_GET['id'] ?? 0);
    $metaModelo = new MetaDoacao();
    $meta = $metaModelo->buscarPorId($id);
    if (!$meta || $meta['status'] !== 'aberta') {
        mensagemFlash('erro', 'Esta meta não está mais aberta para doações.');
        redirecionar('metas');
    }

    $erro = null;
    $metodo = $_GET['metodo'] ?? 'pix';
    $valorPadrao = '10,00';
    $usuario = usuarioLogado();
    $enderecoModelo = new Endereco();
    $endereco = $enderecoModelo->buscarPorUsuario($_SESSION['usuario_id']);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $metodo = $_POST['metodo'] ?? 'pix';
        $valorPadrao = $_POST['valor'] ?? $valorPadrao;
        $nome = trim($_POST['nome_completo'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $valor = (float) str_replace(',', '.', $_POST['valor'] ?? '0');
        [$enderecoPost, $erroEndereco] = lerEnderecoPost();
        $endereco = $enderecoPost;

        if ($nome === '' || $email === '') {
            $erro = 'Preencha nome e e-mail do doador.';
        } elseif ($valor <= 0) {
            $erro = 'Informe um valor de doação maior que zero.';
        } elseif ($erroEndereco !== null) {
            $erro = $erroEndereco;
        } elseif (($erroPagamento = validarDadosPagamento($metodo)) !== null) {
            $erro = $erroPagamento;
        } else {
            $enderecoModelo->salvar($_SESSION['usuario_id'], $enderecoPost);
            $idDoacao = (new Doacao())->registrarParaMeta($meta['id_criadores'], $_SESSION['usuario_id'], $id, $valor, $metodo);
            $metaModelo->atualizarSituacao($id);
            (new NotaFiscal())->emitirParaDoacao($idDoacao);
            mensagemFlash('sucesso', 'Doação de ' . formatarPreco($valor) . ' registrada para a meta "' . $meta['titulo'] . '". Obrigado!');
            redirecionar('metas');
        }
    }

    require __DIR__ . '/../views/metas/doar.php';
}

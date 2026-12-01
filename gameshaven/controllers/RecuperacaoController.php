<?php
require_once __DIR__ . '/../includes/recuperacao.php';

/** Endereço do site para a mensagem enviada ao usuário. */
function urlDoSite() {
    $https = !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off';
    $pasta = rtrim(dirname($_SERVER['SCRIPT_NAME'] ?? '/index.php'), '/');
    return ($https ? 'https' : 'http') . '://' . ($_SERVER['HTTP_HOST'] ?? 'localhost') . $pasta;
}

/**
 * "Esqueci minha senha": só registra um pedido pendente para o admin analisar.
 * Não envia nenhum e-mail. A resposta é a mesma existindo ou não a conta.
 */
function handleEsqueciSenha() {
    $erro = null;
    $enviado = false;
    $email = '';

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $email = trim($_POST['email'] ?? '');
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $erro = 'Informe um e-mail válido.';
        } else {
            $db = getConexao();
            $stmt = $db->prepare('SELECT id_usuarios FROM usuarios WHERE email = ?');
            $stmt->execute([$email]);
            if ($usuario = $stmt->fetch()) {
                // Não cria outro pedido se já existe um pendente para a conta.
                $stmt = $db->prepare("SELECT 1 FROM pedidos_recuperacao WHERE id_usuarios = ? AND status = 'pendente'");
                $stmt->execute([$usuario['id_usuarios']]);
                if (!$stmt->fetch()) {
                    $db->prepare('INSERT INTO pedidos_recuperacao (id_usuarios) VALUES (?)')
                       ->execute([$usuario['id_usuarios']]);
                }
            }
            $enviado = true;
        }
    }

    require __DIR__ . '/../views/auth/esqueci_senha.php';
}

/**
 * Painel do admin para os pedidos de recuperação.
 * Ao atender, gera uma senha temporária: ela é mostrada uma única vez e só fica guardada como hash.
 * O admin envia a mensagem pelo próprio e-mail (o botão abre o rascunho pronto).
 */
function handleAdminRecuperacoes() {
    exigirAdmin();
    $db = getConexao();
    $erro = null;
    $sucesso = null;
    $mensagemTexto = null;
    $mailto = null;
    $emailDestino = null;

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $acao = $_POST['acao'] ?? '';
        $id = (int) ($_POST['id'] ?? 0);

        $stmt = $db->prepare(
            'SELECT p.id_pedido, p.status, u.id_usuarios, u.nome_usuario, u.nickname, u.email
             FROM pedidos_recuperacao p JOIN usuarios u ON u.id_usuarios = p.id_usuarios
             WHERE p.id_pedido = ?'
        );
        $stmt->execute([$id]);
        $pedido = $stmt->fetch();

        if (!$pedido || $pedido['status'] !== 'pendente') {
            $erro = 'Este pedido não existe mais ou já foi tratado.';
        } elseif ($acao === 'atender') {
            $senhaTemporaria = gerarSenhaTemporaria();
            // A conta fica marcada para o primeiro acesso: o usuário é obrigado a criar uma senha nova e cadastrar o e-mail.
            $db->prepare('UPDATE usuarios SET senha = ?, precisa_configurar = 1 WHERE id_usuarios = ?')
               ->execute([password_hash($senhaTemporaria, PASSWORD_DEFAULT), $pedido['id_usuarios']]);
            $db->prepare("UPDATE pedidos_recuperacao SET status = 'atendido', atendido_em = NOW() WHERE id_pedido = ?")
               ->execute([$pedido['id_pedido']]);

            $link = urlDoSite() . '/index.php?page=login';
            $mensagemTexto = "Olá, {$pedido['nickname']}!\n\n"
                . "Recebemos seu pedido de redefinição de senha na GamesHaven.\n\n"
                . "Sua senha provisória é: {$senhaTemporaria}\n\n"
                . "Entre em {$link} com o usuário {$pedido['nome_usuario']}. "
                . "Ao entrar, você deverá criar uma nova senha e cadastrar seu e-mail.\n\n"
                . "Se você não pediu isso, avise o suporte.";
            $emailDestino = $pedido['email'];
            $mailto = 'mailto:' . $pedido['email']
                . '?subject=' . rawurlencode('Sua nova senha - GamesHaven')
                . '&body=' . rawurlencode($mensagemTexto);
            $sucesso = 'Senha provisória criada. Ela aparece só agora: copie ou abra o e-mail antes de sair desta página.';
        } elseif ($acao === 'cancelar') {
            $db->prepare("UPDATE pedidos_recuperacao SET status = 'cancelado', atendido_em = NOW() WHERE id_pedido = ?")
               ->execute([$pedido['id_pedido']]);
            $sucesso = 'Pedido cancelado.';
        }
    }

    $pendentes = $db->query(
        "SELECT p.id_pedido, p.criado_em, u.nome_usuario, u.nickname, u.email, u.criado_em AS conta_criada
         FROM pedidos_recuperacao p JOIN usuarios u ON u.id_usuarios = p.id_usuarios
         WHERE p.status = 'pendente' ORDER BY p.criado_em"
    )->fetchAll();
    $recentes = $db->query(
        "SELECT p.id_pedido, p.criado_em, p.status, p.atendido_em, u.nome_usuario, u.nickname, u.email
         FROM pedidos_recuperacao p JOIN usuarios u ON u.id_usuarios = p.id_usuarios
         WHERE p.status <> 'pendente' ORDER BY p.id_pedido DESC LIMIT 20"
    )->fetchAll();

    require __DIR__ . '/../views/admin/recuperacoes.php';
}

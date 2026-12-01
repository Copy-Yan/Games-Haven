<?php
require_once __DIR__ . '/../includes/primeiro_acesso.php';
require_once __DIR__ . '/../includes/senha.php';
require_once __DIR__ . '/../includes/pam.php';

/** Tela obrigatória do admin provisório: nova senha (com as regras) e e-mail real. */
function handlePrimeiroAcesso() {
    exigirLogin();
    $db = getConexao();
    $stmt = $db->prepare('SELECT * FROM usuarios WHERE id_usuarios = ?');
    $stmt->execute([$_SESSION['usuario_id']]);
    $usuario = $stmt->fetch();
    if (!$usuario || (int) $usuario['precisa_configurar'] !== 1) {
        redirecionar('home');
    }

    $erro = null;
    $email = '';
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $senha = $_POST['senha'] ?? '';
        $confirmar = $_POST['confirmar_senha'] ?? '';
        $email = trim($_POST['email'] ?? '');

        if ($senha === '') {
            $erro = 'Informe a nova senha.';
        } elseif ($senha !== $confirmar) {
            $erro = 'As senhas não conferem.';
        } elseif (requisitosSenha($senha)) {
            $erro = mensagemRequisitosSenha(requisitosSenha($senha));
        } elseif (password_verify($senha, $usuario['senha'])) {
            $erro = 'A nova senha não pode ser igual à senha provisória.';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL) || $email === EMAIL_PROVISORIO) {
            $erro = 'Informe um e-mail válido, que você consiga acessar.';
        } else {
            $stmt = $db->prepare('SELECT 1 FROM usuarios WHERE email = ? AND id_usuarios <> ?');
            $stmt->execute([$email, $usuario['id_usuarios']]);
            if ($stmt->fetch()) {
                $erro = 'Este e-mail já está em uso por outra conta.';
            } else {
                $pam = pamValidarSenha($senha);
                if ($pam['status'] === 'invalida') {
                    $erro = 'Senha fora da política de segurança: ' . $pam['mensagem'];
                } elseif ($pam['status'] === 'indisponivel' && !pamPermiteSemValidacao()) {
                    $erro = 'Não foi possível validar a senha agora. Tente novamente em instantes.';
                }
            }
        }

        if (!$erro) {
            $stmt = $db->prepare('UPDATE usuarios SET senha = ?, email = ?, precisa_configurar = 0 WHERE id_usuarios = ?');
            $stmt->execute([password_hash($senha, PASSWORD_DEFAULT), $email, $usuario['id_usuarios']]);
            $_SESSION['usuario'] = $db->query('SELECT * FROM usuarios WHERE id_usuarios = ' . (int) $usuario['id_usuarios'])->fetch();
            mensagemFlash('sucesso', 'Conta configurada com sucesso. Bem-vindo ao painel!');
            redirecionar($usuario['is_admin'] ? 'admin' : 'home');
        }
    }

    require __DIR__ . '/../views/auth/primeiro_acesso.php';
}

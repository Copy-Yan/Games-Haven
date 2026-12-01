<?php
/**
 * Primeiro acesso do admin provisório: enquanto a conta estiver marcada com
 * precisa_configurar = 1, o usuário logado só consegue ver a tela de primeiro
 * acesso (e sair). Assim que trocar a senha e cadastrar um e-mail, a marca cai.
 */
const EMAIL_PROVISORIO = 'admin@pendente.invalido';

function contaPrecisaConfigurar() {
    if (!estaLogado()) return false;
    $stmt = getConexao()->prepare('SELECT precisa_configurar FROM usuarios WHERE id_usuarios = ?');
    $stmt->execute([$_SESSION['usuario_id']]);
    $linha = $stmt->fetch();
    return $linha && (int) $linha['precisa_configurar'] === 1;
}

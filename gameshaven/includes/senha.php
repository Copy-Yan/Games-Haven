<?php
/**
 * Requisitos de criação de senha (valem no cadastro e na troca de senha).
 *
 *  - pelo menos 8 caracteres;
 *  - pelo menos uma letra maiúscula (A-Z);
 *  - pelo menos uma letra minúscula (a-z);
 *  - pelo menos um caractere especial (qualquer símbolo, ex.: ! @ # $ % & *).
 *
 * Esta validação é feita no servidor. A força mostrada no navegador (zxcvbn)
 * é apenas orientação: ela não substitui as regras.
 */

/** Lista de requisitos NÃO atendidos (vazia = senha aceita). */
function requisitosSenha($senha) {
    $erros = [];
    if (contarCaracteres($senha) < 8) $erros[] = 'pelo menos 8 caracteres';
    if (!preg_match('/[A-Z]/', $senha)) $erros[] = 'uma letra maiúscula';
    if (!preg_match('/[a-z]/', $senha)) $erros[] = 'uma letra minúscula';
    if (!preg_match('/[^A-Za-z0-9]/', $senha)) $erros[] = 'um caractere especial (ex.: ! @ # $ %)';
    return $erros;
}

/** Mensagem pronta para o usuário, a partir da lista de requisitos não atendidos. */
function mensagemRequisitosSenha(array $erros) {
    return 'A senha precisa ter: ' . implode(', ', $erros) . '.';
}

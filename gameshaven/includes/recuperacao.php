<?php
/**
 * Senha temporária gerada pelo admin ao atender um pedido de recuperação.
 * Sempre tem maiúscula, minúscula, número e caractere especial (passa nos requisitos de senha).
 */
function gerarSenhaTemporaria($tamanho = 12) {
    $maiusculas = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
    $minusculas = 'abcdefghijkmnopqrstuvwxyz';
    $numeros = '23456789';
    $especiais = '!@#$%&*';
    $todos = $maiusculas . $minusculas . $numeros . $especiais;

    $senha = [
        $maiusculas[random_int(0, strlen($maiusculas) - 1)],
        $minusculas[random_int(0, strlen($minusculas) - 1)],
        $numeros[random_int(0, strlen($numeros) - 1)],
        $especiais[random_int(0, strlen($especiais) - 1)],
    ];
    while (count($senha) < $tamanho) {
        $senha[] = $todos[random_int(0, strlen($todos) - 1)];
    }
    // embaralha (Fisher-Yates com random_int) para as classes não ficarem sempre no início
    for ($i = count($senha) - 1; $i > 0; $i--) {
        $j = random_int(0, $i);
        [$senha[$i], $senha[$j]] = [$senha[$j], $senha[$i]];
    }
    return implode('', $senha);
}

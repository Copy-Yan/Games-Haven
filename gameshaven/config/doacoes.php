<?php
/**
 * Desconto por doação.
 *
 * O usuário ganha, na compra de um jogo, um desconto igual ao valor que já doou
 * para esse jogo. O desconto nunca passa do valor do jogo. Use
 * 'desconto_maximo_percentual' para limitar o desconto a uma parte do preço
 * (100 = até o preço inteiro; 50 = no máximo metade do preço).
 */
return [
    'desconto_maximo_percentual' => 100,
];

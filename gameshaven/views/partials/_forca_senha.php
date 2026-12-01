<?php
/* Requisitos e força da senha (zxcvbn). Espera $idCampo (id do input da senha)
   e, opcionalmente, $opcional = true (campo que pode ficar em branco). */
$sid = $idCampo;
$opcionalSenha = !empty($opcional);
?>
<div class="forca-senha" id="forca-<?= esc($sid) ?>">
    <ul class="requisitos-senha">
        <li data-req="tamanho">Pelo menos 8 caracteres</li>
        <li data-req="maiuscula">Uma letra maiúscula</li>
        <li data-req="minuscula">Uma letra minúscula</li>
        <li data-req="especial">Um caractere especial (ex.: ! @ # $ %)</li>
    </ul>
    <div class="medidor-senha"><div class="barra-senha"></div></div>
    <small class="nivel-senha" aria-live="polite"></small>
    <small class="dica-senha"></small>
</div>
<script src="public/js/vendor/zxcvbn.js"></script>
<script>
(function () {
    var campo = document.getElementById(<?= json_encode((string) $sid) ?>);
    var raiz = document.getElementById(<?= json_encode('forca-' . (string) $sid) ?>);
    var opcional = <?= $opcionalSenha ? 'true' : 'false' ?>;
    if (!campo || !raiz || typeof zxcvbn !== 'function') return;

    var barra = raiz.querySelector('.barra-senha');
    var nivel = raiz.querySelector('.nivel-senha');
    var dica = raiz.querySelector('.dica-senha');
    var itens = {
        tamanho: raiz.querySelector('[data-req="tamanho"]'),
        maiuscula: raiz.querySelector('[data-req="maiuscula"]'),
        minuscula: raiz.querySelector('[data-req="minuscula"]'),
        especial: raiz.querySelector('[data-req="especial"]')
    };
    // Níveis exibidos (Fraca, Média, Forte, Super-forte)
    var NIVEIS = [
        { texto: 'Fraca', cor: '#ff6b6b', largura: '25%' },
        { texto: 'Média', cor: '#ffb347', largura: '50%' },
        { texto: 'Forte', cor: '#00bc5e', largura: '75%' },
        { texto: 'Super-forte', cor: '#a7eff1', largura: '100%' }
    ];

    function requisitos(v) {
        return {
            tamanho: Array.from(v).length >= 8,
            maiuscula: /[A-Z]/.test(v),
            minuscula: /[a-z]/.test(v),
            especial: /[^A-Za-z0-9]/.test(v)
        };
    }
    function todosAtendidos(v) {
        var r = requisitos(v);
        return r.tamanho && r.maiuscula && r.minuscula && r.especial;
    }

    function atualizar() {
        var v = campo.value;
        var r = requisitos(v);
        Object.keys(r).forEach(function (k) {
            itens[k].classList.toggle('ok', r[k]);
            itens[k].classList.toggle('falta', !r[k] && v !== '');
        });
        if (v === '') {
            barra.style.width = '0';
            nivel.textContent = opcional ? 'Deixe em branco para manter a senha atual.' : '';
            dica.textContent = '';
            return;
        }
        var resultado = zxcvbn(v);
        // zxcvbn dá score 0 a 4: 0 e 1 = Fraca; 2 = Média; 3 = Forte; 4 = Super-forte.
        var indice = resultado.score <= 1 ? 0 : resultado.score - 1;
        var n = NIVEIS[indice];
        barra.style.width = n.largura;
        barra.style.background = n.cor;
        nivel.textContent = 'Força da senha: ' + n.texto;
        var sugestao = (resultado.feedback && (resultado.feedback.warning ||
            (resultado.feedback.suggestions || [])[0])) || '';
        dica.textContent = sugestao;
    }

    campo.addEventListener('input', atualizar);
    atualizar();

    if (campo.form) {
        campo.form.addEventListener('submit', function (e) {
            if (opcional && campo.value === '') return;
            if (!todosAtendidos(campo.value)) {
                e.preventDefault();
                nivel.textContent = 'A senha ainda não atende aos requisitos.';
            }
        });
    }
})();
</script>

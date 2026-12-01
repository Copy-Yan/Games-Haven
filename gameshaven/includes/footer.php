<?php
$paginaAtual = $paginaAtual ?? '';
?>

<footer class="site-footer" aria-label="Rodapé">
  <div class="footer-simple">
    <div class="footer-brand">
      
      <span class="footer-brand-name">GamesHaven</span>
    </div>
    <p class="footer-tagline">Sua loja de jogos digitais. Descubra, jogue e compartilhe.</p>
    <div class="footer-links">
        <a href="index.php?page=sobre"<?= urlAtiva('sobre', $paginaAtual); ?>>Sobre</a>
        <a href="index.php?page=suporte"<?= urlAtiva('suporte', $paginaAtual) ?>>Suporte</a>
        <a href="#">Privacidade</a>
        <a href="#">Termos de uso</a>
    </div>
  </div>
  <div class="footer-bottom">
    <span>© 2026 GamesHaven. Todos os direitos reservados.</span>
  </div>
</footer>
<script>
/* Estrelas e quadradinhos aleatórios no fundo da área escura (.conteudo). */
(function () {
  document.querySelectorAll('.conteudo, .area-escura').forEach(function (area) {
    if (area.querySelector('.estrelas')) return;
    var container = document.createElement('div');
    container.className = 'estrelas';
    area.insertBefore(container, area.firstChild);

    var total = 45;    // quantidade de itens
    var estrelas = 14; // o resto são quadradinhos

    for (var i = 0; i < total; i++) {
      var el = document.createElement('div');
      var ehEstrela = i < estrelas;
      el.className = ehEstrela ? 'estrela' : 'ponto';
      if (ehEstrela) {
        el.style.setProperty('--t', (10 + Math.random() * 6) + 'px');
      }
      el.style.left = Math.random() * 100 + '%';
      el.style.top = Math.random() * 100 + '%';
      container.appendChild(el);
    }
  });
})();
</script>
</body>
</html>

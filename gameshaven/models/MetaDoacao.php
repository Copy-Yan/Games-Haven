<?php
/**
 * Metas de doações (tabela metas_doacao). Um criador cria uma meta com um valor
 * alvo; quando as doações chegam a esse valor, a meta fica "atingida" e libera a
 * criação de um jogo no painel de adicionar jogos. Cada meta libera um jogo.
 */
class MetaDoacao {
    private $db;
    public function __construct() { $this->db = getConexao(); }

    /** Soma das doações aprovadas para a meta. */
    private function arrecadadoSql() {
        return '(SELECT COALESCE(SUM(d.valor), 0) FROM doacoes d WHERE d.id_metas = m.id_metas AND d.status = "aprovado")';
    }

    public function criar($idCriador, $titulo, $descricao, $valorMeta) {
        $stmt = $this->db->prepare(
            'INSERT INTO metas_doacao (id_criadores, titulo, descricao, valor_meta, status) VALUES (?, ?, ?, ?, "aberta")'
        );
        $stmt->execute([$idCriador, $titulo, $descricao !== '' ? $descricao : null, $valorMeta]);
        return $this->db->lastInsertId();
    }

    public function buscarPorId($idMeta) {
        $stmt = $this->db->prepare(
            'SELECT m.*, u.nickname AS criador_nome, ' . $this->arrecadadoSql() . ' AS arrecadado
             FROM metas_doacao m
             JOIN criadores c ON c.id_criadores = m.id_criadores
             JOIN usuarios u ON u.id_usuarios = c.id_usuarios
             WHERE m.id_metas = ?'
        );
        $stmt->execute([$idMeta]);
        return $stmt->fetch() ?: null;
    }

    /** Metas de um criador, com o quanto já foi arrecadado. */
    public function listarPorCriador($idCriador) {
        $stmt = $this->db->prepare(
            'SELECT m.*, ' . $this->arrecadadoSql() . ' AS arrecadado
             FROM metas_doacao m WHERE m.id_criadores = ? ORDER BY m.data_criacao DESC, m.id_metas DESC'
        );
        $stmt->execute([$idCriador]);
        return $stmt->fetchAll();
    }

    /** Metas abertas, para a página pública de apoio. */
    public function listarAbertas() {
        $stmt = $this->db->query(
            'SELECT m.*, u.nickname AS criador_nome, ' . $this->arrecadadoSql() . ' AS arrecadado
             FROM metas_doacao m
             JOIN criadores c ON c.id_criadores = m.id_criadores
             JOIN usuarios u ON u.id_usuarios = c.id_usuarios
             WHERE m.status = "aberta"
             ORDER BY m.data_criacao DESC'
        );
        return $stmt->fetchAll();
    }

    /** Metas atingidas e ainda não usadas para criar um jogo (do criador). */
    public function disponiveisParaCriar($idCriador) {
        $stmt = $this->db->prepare(
            'SELECT m.id_metas, m.titulo, m.valor_meta FROM metas_doacao m
             WHERE m.id_criadores = ? AND m.status = "atingida" AND m.id_jogos IS NULL
             ORDER BY m.data_atingida, m.id_metas'
        );
        $stmt->execute([$idCriador]);
        return $stmt->fetchAll();
    }

    /** Marca a meta como atingida quando o arrecadado chega ao valor alvo. */
    public function atualizarSituacao($idMeta) {
        $meta = $this->buscarPorId($idMeta);
        if ($meta && $meta['status'] === 'aberta' && (float) $meta['arrecadado'] >= (float) $meta['valor_meta']) {
            $stmt = $this->db->prepare('UPDATE metas_doacao SET status = "atingida", data_atingida = NOW() WHERE id_metas = ?');
            $stmt->execute([$idMeta]);
            return true;
        }
        return false;
    }

    /** Vincula a meta ao jogo criado e a marca como usada. */
    public function marcarUsada($idMeta, $idJogo) {
        $stmt = $this->db->prepare('UPDATE metas_doacao SET status = "usada", id_jogos = ? WHERE id_metas = ? AND status = "atingida"');
        $stmt->execute([$idJogo, $idMeta]);
        return $stmt->rowCount() === 1;
    }
}

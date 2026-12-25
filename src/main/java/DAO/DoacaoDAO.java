package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.Doacao;
import Util.ConnectionFactory;

/** Grava só a doação. Quem ajusta a tabela ESTOQUE são as triggers do banco. */
public class DoacaoDAO {

    private static final String CONSULTA =
            "select DOACAO.*, DOADOR.nome, DOADOR.tipo_sanguineo "
            + "from DOACAO inner join DOADOR on DOACAO.id_doador = DOADOR.id_doador ";

    public void cadastrar(Doacao d) throws SQLException {
        String sql = "insert into DOACAO (id_doador, qtd_sangue, data_coleta) values (?,?,?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(sql)) {
            preencher(comando, d);
            comando.executeUpdate();
        }
    }

    /** Devolve false se a doação não existe. */
    public boolean atualizar(Doacao d) throws SQLException {
        String sql = "update DOACAO set id_doador = ?, qtd_sangue = ?, data_coleta = ? where id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(sql)) {
            preencher(comando, d);
            comando.setInt(4, d.getId());
            return comando.executeUpdate() > 0;
        }
    }

    /** Devolve false se a doação não existe. */
    public boolean deletar(int id) throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement("delete from DOACAO where id = ?")) {
            comando.setInt(1, id);
            return comando.executeUpdate() > 0;
        }
    }

    /** Da mais recente para a mais antiga. */
    public List<Doacao> consultarTodos() throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(CONSULTA + "order by data_coleta desc, DOACAO.id desc");
             ResultSet rs = comando.executeQuery()) {
            List<Doacao> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(ler(rs));
            }
            return lista;
        }
    }

    /** Devolve null se a doação não existe. */
    public Doacao consultarById(int id) throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(CONSULTA + "where DOACAO.id = ?")) {
            comando.setInt(1, id);
            try (ResultSet rs = comando.executeQuery()) {
                return rs.next() ? ler(rs) : null;
            }
        }
    }

    private void preencher(PreparedStatement comando, Doacao d) throws SQLException {
        comando.setInt(1, d.getIdDoador());
        comando.setDouble(2, d.getQuantidadeSangue());
        comando.setString(3, d.getData());
    }

    private Doacao ler(ResultSet rs) throws SQLException {
        Doacao doacao = new Doacao();
        doacao.setId(rs.getInt("id"));
        doacao.setIdDoador(rs.getInt("id_doador"));
        doacao.setQuantidadeSangue(rs.getDouble("qtd_sangue"));
        doacao.setData(rs.getString("data_coleta"));
        doacao.setNome(rs.getString("nome"));
        doacao.setTipoSanguineo(rs.getString("tipo_sanguineo"));
        return doacao;
    }
}

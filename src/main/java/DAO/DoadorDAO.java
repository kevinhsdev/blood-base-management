package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import Model.Doador;
import Util.ConnectionFactory;

public class DoadorDAO {

    public void cadastrar(Doador d) throws SQLException {
        String sql = "insert into DOADOR (nome, idade, telefone, tipo_sanguineo, peso) values (?,?,?,?,?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(sql)) {
            preencher(comando, d);
            comando.executeUpdate();
        }
    }

    /** Devolve false se o doador não existe. */
    public boolean atualizar(Doador d) throws SQLException {
        String sql = "update DOADOR set nome = ?, idade = ?, telefone = ?, tipo_sanguineo = ?, peso = ? where id_doador = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement(sql)) {
            preencher(comando, d);
            comando.setInt(6, d.getIdDoador());
            return comando.executeUpdate() > 0;
        }
    }

    /** Devolve false se o doador não existe. */
    public boolean deletar(int idDoador) throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement("delete from DOADOR where id_doador = ?")) {
            comando.setInt(1, idDoador);
            return comando.executeUpdate() > 0;
        }
    }

    public List<Doador> consultarTodos() throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement("select * from DOADOR order by id_doador");
             ResultSet rs = comando.executeQuery()) {
            List<Doador> lista = new ArrayList<>();
            while (rs.next()) {
                lista.add(ler(rs));
            }
            return lista;
        }
    }

    /** Devolve null se o doador não existe. */
    public Doador consultarById(int idDoador) throws SQLException {
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement comando = con.prepareStatement("select * from DOADOR where id_doador = ?")) {
            comando.setInt(1, idDoador);
            try (ResultSet rs = comando.executeQuery()) {
                return rs.next() ? ler(rs) : null;
            }
        }
    }

    private void preencher(PreparedStatement comando, Doador d) throws SQLException {
        comando.setString(1, d.getNome());
        comando.setInt(2, d.getIdade());
        comando.setString(3, d.getTelefone());
        comando.setString(4, d.getTipoSanguineo());
        comando.setDouble(5, d.getPeso());
    }

    private Doador ler(ResultSet rs) throws SQLException {
        Doador doador = new Doador();
        doador.setIdDoador(rs.getInt("id_doador"));
        doador.setNome(rs.getString("nome"));
        doador.setIdade(rs.getInt("idade"));
        doador.setTelefone(rs.getString("telefone"));
        doador.setTipoSanguineo(rs.getString("tipo_sanguineo"));
        doador.setPeso(rs.getDouble("peso"));
        return doador;
    }
}

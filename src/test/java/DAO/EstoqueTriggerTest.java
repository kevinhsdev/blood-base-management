package DAO;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;

import Util.ConnectionFactory;

/**
 * Confere as triggers num MySQL de verdade. Só roda com HEMOCENTRO_TESTAR_BANCO=sim.
 * Tudo acontece numa transação desfeita no fim: nenhum dado fica no banco.
 */
@EnabledIfEnvironmentVariable(named = "HEMOCENTRO_TESTAR_BANCO", matches = "sim")
class EstoqueTriggerTest {

    private Connection con;
    private double aPositivo;
    private double oNegativo;
    private int ana;
    private int beto;

    @BeforeEach
    void preparar() throws SQLException {
        con = ConnectionFactory.getConnection();
        con.setAutoCommit(false);
        aPositivo = estoque("A+");
        oNegativo = estoque("O-");
        ana = inserir("insert into DOADOR (nome, idade, tipo_sanguineo, peso) values ('Ana', 30, 'A+', 60)");
        beto = inserir("insert into DOADOR (nome, idade, tipo_sanguineo, peso) values ('Beto', 40, 'O-', 80)");
    }

    @AfterEach
    void desfazer() throws SQLException {
        con.rollback();
        con.close();
    }

    @Test
    void estoqueAcompanhaADoacao() throws SQLException {
        int doacao = doar(ana, 450);
        confere(450, 0);

        executar("update DOACAO set qtd_sangue = 400 where id = " + doacao);
        confere(400, 0);

        executar("update DOACAO set id_doador = " + beto + ", qtd_sangue = 300 where id = " + doacao);
        confere(0, 300);

        executar("delete from DOACAO where id = " + doacao);
        confere(0, 0);
    }

    @Test
    void corrigirOTipoDoDoadorMoveOEstoque() throws SQLException {
        doar(ana, 450);
        doar(ana, 300);
        executar("update DOADOR set tipo_sanguineo = 'O-' where id_doador = " + ana);
        confere(0, 750);
    }

    @Test
    void doadorComDoacaoNaoPodeSerExcluido() throws SQLException {
        doar(ana, 450);
        SQLException erro = assertThrows(SQLException.class,
                () -> executar("delete from DOADOR where id_doador = " + ana));
        assertEquals(1451, erro.getErrorCode());
        confere(450, 0);
    }

    private int doar(int doador, int ml) throws SQLException {
        return inserir("insert into DOACAO (id_doador, qtd_sangue, data_coleta) values (" + doador + ", " + ml + ", '2026-05-26')");
    }

    private void confere(double maisAPositivo, double maisONegativo) throws SQLException {
        assertEquals(aPositivo + maisAPositivo, estoque("A+"), "A+");
        assertEquals(oNegativo + maisONegativo, estoque("O-"), "O-");
    }

    private double estoque(String tipo) throws SQLException {
        try (Statement comando = con.createStatement();
             ResultSet rs = comando.executeQuery("select qtd_sangue from ESTOQUE where tipo_sanguineo = '" + tipo + "'")) {
            rs.next();
            return rs.getDouble(1);
        }
    }

    private void executar(String sql) throws SQLException {
        try (Statement comando = con.createStatement()) {
            comando.executeUpdate(sql);
        }
    }

    private int inserir(String sql) throws SQLException {
        try (Statement comando = con.createStatement()) {
            comando.executeUpdate(sql, Statement.RETURN_GENERATED_KEYS);
            try (ResultSet rs = comando.getGeneratedKeys()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }
}

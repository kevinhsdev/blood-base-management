package Model;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

/** Confere as 64 combinações de doador e paciente. */
class CompatibilidadeTest {

    private static final List<String> TIPOS = List.of("O-", "O+", "A-", "A+", "B-", "B+", "AB-", "AB+");

    private static final Map<String, List<String>> QUEM_RECEBE = Map.of(
            "O-", TIPOS,
            "O+", List.of("O+", "A+", "B+", "AB+"),
            "A-", List.of("A-", "A+", "AB-", "AB+"),
            "A+", List.of("A+", "AB+"),
            "B-", List.of("B-", "B+", "AB-", "AB+"),
            "B+", List.of("B+", "AB+"),
            "AB-", List.of("AB-", "AB+"),
            "AB+", List.of("AB+"));

    @Test
    void segueATabelaDeDoacao() {
        for (String tipoDoador : TIPOS) {
            Doador doador = new Doador();
            doador.setTipoSanguineo(tipoDoador);
            for (String tipoPaciente : TIPOS) {
                assertEquals(QUEM_RECEBE.get(tipoDoador).contains(tipoPaciente),
                        new Compatibilidade().verificarCompatibilidade(doador, tipoPaciente),
                        tipoDoador + " para " + tipoPaciente);
            }
        }
    }
}

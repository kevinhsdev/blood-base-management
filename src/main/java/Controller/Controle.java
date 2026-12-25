package Controller;

import java.io.IOException;
import java.sql.SQLException;
import java.text.Normalizer;
import java.util.List;
import java.util.Objects;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * O que os controles têm em comum: GET mostra a tela, POST grava e volta para ela com uma mensagem.
 * Voltar com redirect evita gravar de novo quando a página é recarregada.
 */
abstract class Controle extends HttpServlet {

    static final List<String> TIPOS = List.of("A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-");

    /** Busca os dados e devolve o nome da tela em WEB-INF/telas. */
    protected abstract String mostrar(HttpServletRequest request) throws SQLException;

    /** Executa a operação do botão clicado e devolve a mensagem de sucesso. */
    protected String gravar(HttpServletRequest request) throws SQLException {
        throw new IllegalArgumentException("Esta tela é só de consulta.");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("tipos", TIPOS);
        String tela;
        try {
            tela = mostrar(request);
        } catch (SQLException e) {
            log("Erro ao consultar o banco", e);
            response.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            tela = "erro";
        }
        request.getRequestDispatcher("/WEB-INF/telas/" + tela + ".jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            request.getSession().setAttribute("mensagem", gravar(request));
        } catch (IllegalArgumentException e) {
            request.getSession().setAttribute("erro", e.getMessage());
        } catch (SQLException e) {
            request.getSession().setAttribute("erro", explicar(e));
        }
        response.sendRedirect(request.getContextPath() + request.getServletPath());
    }

    private String explicar(SQLException e) {
        switch (e.getErrorCode()) {
            case 1451:
                return "Este doador tem doações registradas e não pode ser excluído.";
            case 1452:
                return "Não existe doador com esse ID.";
            default:
                log("Erro ao gravar no banco", e);
                return "Não foi possível gravar no banco de dados.";
        }
    }

    // ---- leitura e validação dos campos ----

    static String texto(HttpServletRequest request, String campo, String nome, int maximo) {
        String valor = request.getParameter(campo);
        if (valor == null || valor.isBlank()) {
            throw new IllegalArgumentException("Preencha o campo " + nome + ".");
        }
        if (valor.strip().length() > maximo) {
            throw new IllegalArgumentException("O campo " + nome + " aceita até " + maximo + " caracteres.");
        }
        return valor.strip();
    }

    static int inteiro(HttpServletRequest request, String campo, String nome, int maximo) {
        double valor = numero(request, campo, nome, maximo);
        if (valor != Math.rint(valor)) {
            throw new IllegalArgumentException("O campo " + nome + " precisa ser um número inteiro.");
        }
        return (int) valor;
    }

    static double numero(HttpServletRequest request, String campo, String nome, double maximo) {
        double valor;
        try {
            valor = Double.parseDouble(texto(request, campo, nome, 20).replace(',', '.'));
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("O campo " + nome + " precisa ser um número.");
        }
        // escrito assim para recusar também NaN
        if (!(valor > 0 && valor <= maximo)) {
            throw new IllegalArgumentException("O campo " + nome + " está fora do intervalo aceito.");
        }
        return valor;
    }

    static String tipo(HttpServletRequest request) {
        String valor = request.getParameter("tipo");
        if (valor == null || !TIPOS.contains(valor)) {
            throw new IllegalArgumentException("Escolha um tipo sanguíneo.");
        }
        return valor;
    }

    /** O ID da busca, ou null quando não veio ou não é um número. */
    static Integer idBuscado(HttpServletRequest request) {
        try {
            return Integer.valueOf(request.getParameter("id"));
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /** Busca por parte do nome, sem ligar para acento ou maiúscula, ou pelo ID exato. Vazia aceita tudo. */
    // ponytail: filtra em memória; passar para o SQL se a lista crescer para milhares
    static boolean combina(HttpServletRequest request, int id, String nome) {
        String busca = simplificar(Objects.requireNonNullElse(request.getParameter("busca"), ""));
        return busca.equals(String.valueOf(id)) || simplificar(nome).contains(busca);
    }

    private static String simplificar(String texto) {
        return Normalizer.normalize(texto.strip(), Normalizer.Form.NFD).replaceAll("\\p{M}", "").toLowerCase();
    }

    static void exigir(boolean encontrou, String mensagem) {
        if (!encontrou) {
            throw new IllegalArgumentException(mensagem);
        }
    }
}

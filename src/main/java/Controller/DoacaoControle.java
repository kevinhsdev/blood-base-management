package Controller;

import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

import DAO.DoacaoDAO;
import DAO.DoadorDAO;
import Model.Doacao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;

@WebServlet("/doacoes")
public class DoacaoControle extends Controle {

    private static final String INEXISTENTE = "Não existe doação com esse ID.";

    private final DoacaoDAO dao = new DoacaoDAO();
    private final DoadorDAO doadorDAO = new DoadorDAO();

    @Override
    protected String mostrar(HttpServletRequest request) throws SQLException {
        Integer id = idBuscado(request);
        if (id != null) {
            Doacao doacao = dao.consultarById(id);
            request.setAttribute("doacao", doacao);
            if (doacao == null) {
                request.setAttribute("aviso", INEXISTENTE);
            }
        }
        request.setAttribute("doacoes", dao.consultarTodos().stream()
                .filter(d -> combina(request, d.getId(), d.getNome())).toList());
        request.setAttribute("doadores", doadorDAO.consultarTodos());
        request.setAttribute("hoje", LocalDate.now());
        return "doacoes";
    }

    @Override
    protected String gravar(HttpServletRequest request) throws SQLException {
        String op = String.valueOf(request.getParameter("op"));
        switch (op) {
            case "Cadastrar":
                dao.cadastrar(ler(request));
                return "Doação registrada. O estoque já foi atualizado pelo banco.";
            case "Atualizar":
                Doacao doacao = ler(request);
                doacao.setId(inteiro(request, "id", "ID", Integer.MAX_VALUE));
                exigir(dao.atualizar(doacao), INEXISTENTE);
                return "Doação atualizada. O estoque já foi corrigido pelo banco.";
            case "Deletar":
                exigir(dao.deletar(inteiro(request, "id", "ID", Integer.MAX_VALUE)), INEXISTENTE);
                return "Doação excluída. O estoque já foi corrigido pelo banco.";
            default:
                throw new IllegalArgumentException("Operação desconhecida.");
        }
    }

    private Doacao ler(HttpServletRequest request) {
        Doacao doacao = new Doacao();
        doacao.setIdDoador(inteiro(request, "idDoador", "Doador", Integer.MAX_VALUE));
        doacao.setQuantidadeSangue(numero(request, "quantidade", "Quantidade", 1000));
        doacao.setData(data(request));
        return doacao;
    }

    private String data(HttpServletRequest request) {
        LocalDate data;
        try {
            data = LocalDate.parse(texto(request, "data", "Data", 10));
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("A data da doação não é válida.");
        }
        if (data.isAfter(LocalDate.now())) {
            throw new IllegalArgumentException("A data da doação não pode ser no futuro.");
        }
        return data.toString();
    }
}

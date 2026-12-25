<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Doações" ativo="doacoes">
  <header class="titulo">
    <h1>Doações</h1>
    <a class="botao botao-principal so-celular" href="${raiz}/doacoes#formulario">Nova doação</a>
  </header>

  <div class="colunas ${empty doacao ? '' : 'editando'}">
    <section class="painel" aria-label="Lista de doações">
      <form class="busca" action="${raiz}/doacoes" method="get" role="search">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"/><path d="m16 16 4.5 4.5"/></svg>
        <input type="search" name="busca" placeholder="Buscar por doador ou ID" aria-label="Buscar doação por doador ou ID" value="<c:out value='${param.busca}' />">
      </form>
      <div id="tabelaDoacoes">
        <c:choose>
          <c:when test="${empty doacoes and not empty param.busca}"><p class="vazio">Nenhuma doação encontrada. <a href="${raiz}/doacoes">Limpar busca</a></p></c:when>
          <c:when test="${empty doacoes}"><p class="vazio">Nenhuma doação registrada ainda.</p></c:when>
          <c:otherwise>
            <table class="clicavel">
              <thead><tr><th class="extra">ID</th><th>Doador</th><th>Tipo</th><th>Data</th><th class="numero">Quantidade</th></tr></thead>
              <tbody>
                <c:forEach var="d" items="${doacoes}">
                  <fmt:parseDate var="dia" value="${d.data}" pattern="yyyy-MM-dd" />
                  <tr class="${d.id == doacao.id ? 'escolhida' : ''}">
                    <td class="extra apagado">${d.id}</td>
                    <td><a href="${raiz}/doacoes?id=${d.id}" ${d.id == doacao.id ? 'aria-current="true"' : ''}><c:out value="${d.nome}" /></a></td>
                    <td><b class="tipo">${d.tipoSanguineo}</b></td>
                    <td class="junto"><fmt:formatDate value="${dia}" pattern="dd/MM/yyyy" /></td>
                    <td class="numero"><fmt:formatNumber value="${d.quantidadeSangue}" maxFractionDigits="1" /> ml</td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </c:otherwise>
        </c:choose>
      </div>
    </section>

    <form id="formulario" class="painel formulario" action="${raiz}/doacoes" method="post">
      <header class="painel-topo">
        <h2>${empty doacao ? 'Nova doação' : 'Editar doação'}</h2>
        <c:if test="${not empty doacao}"><a href="${raiz}/doacoes">Cancelar</a></c:if>
      </header>
      <input type="hidden" name="id" value="${doacao.id}">

      <label>Doador
        <select id="idDoador" name="idDoador" required>
          <option value="">Escolha</option>
          <c:forEach var="d" items="${doadores}">
            <option value="${d.idDoador}" ${d.idDoador == doacao.idDoador ? 'selected' : ''}><c:out value="${d.nome}" /> (${d.tipoSanguineo})</option>
          </c:forEach>
        </select>
      </label>
      <c:if test="${empty doadores}"><p class="dica"><a href="${raiz}/doadores">Cadastre um doador</a> antes de registrar a doação.</p></c:if>
      <label>Data
        <input type="date" id="data" name="data" max="${hoje}" required value="${empty doacao ? hoje : doacao.data}">
      </label>
      <label>Quantidade (ml)
        <input type="number" id="quantidade" name="quantidade" min="0.1" max="1000" step="0.1" required value="${empty doacao ? '' : doacao.quantidadeSangue % 1 == 0 ? doacao.quantidadeSangue.intValue() : doacao.quantidadeSangue}">
      </label>

      <c:choose>
        <c:when test="${not empty doacao}">
          <button class="botao botao-principal" name="op" value="Atualizar">Salvar alterações</button>
          <button class="botao botao-perigo" type="button" command="show-modal" commandfor="excluir">Excluir doação</button>
          <dialog id="excluir" closedby="any" aria-labelledby="excluir-titulo">
            <h2 id="excluir-titulo">Excluir esta doação?</h2>
            <p>A quantidade sai do estoque de ${doacao.tipoSanguineo} e não dá para desfazer.</p>
            <div class="acoes">
              <button class="botao" type="button" command="close" commandfor="excluir" autofocus>Cancelar</button>
              <button class="botao botao-principal" name="op" value="Deletar" formnovalidate>Excluir</button>
            </div>
          </dialog>
        </c:when>
        <c:otherwise><button class="botao botao-principal" name="op" value="Cadastrar">Registrar doação</button></c:otherwise>
      </c:choose>
    </form>
  </div>
</t:pagina>

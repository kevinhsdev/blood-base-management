<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<fmt:setLocale value="pt_BR" />
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<t:pagina titulo="Doadores" ativo="doadores">
  <header class="titulo">
    <h1>Doadores</h1>
    <a class="botao botao-principal so-celular" href="${raiz}/doadores#formulario">Novo doador</a>
  </header>

  <div class="colunas ${empty doador ? '' : 'editando'}">
    <section class="painel" aria-label="Lista de doadores">
      <form class="busca" action="${raiz}/doadores" method="get" role="search">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5"/><path d="m16 16 4.5 4.5"/></svg>
        <input type="search" name="busca" placeholder="Buscar por nome ou ID" aria-label="Buscar doador por nome ou ID" value="<c:out value='${param.busca}' />">
      </form>
      <div id="tabelaDoadores">
        <c:choose>
          <c:when test="${empty doadores and not empty param.busca}"><p class="vazio">Nenhum doador encontrado. <a href="${raiz}/doadores">Limpar busca</a></p></c:when>
          <c:when test="${empty doadores}"><p class="vazio">Nenhum doador cadastrado ainda.</p></c:when>
          <c:otherwise>
            <table class="clicavel">
              <thead><tr><th class="extra">ID</th><th>Nome</th><th>Tipo</th><th class="extra">Telefone</th><th class="extra numero">Idade</th><th class="extra numero">Peso</th></tr></thead>
              <tbody>
                <c:forEach var="d" items="${doadores}">
                  <tr class="${d.idDoador == doador.idDoador ? 'escolhida' : ''}">
                    <td class="extra apagado">${d.idDoador}</td>
                    <td><a href="${raiz}/doadores?id=${d.idDoador}" ${d.idDoador == doador.idDoador ? 'aria-current="true"' : ''}><c:out value="${d.nome}" /></a></td>
                    <td><b class="tipo">${d.tipoSanguineo}</b></td>
                    <td class="extra"><c:out value="${d.telefone}" /></td>
                    <td class="extra numero">${d.idade}</td>
                    <td class="extra numero"><fmt:formatNumber value="${d.peso}" maxFractionDigits="1" /> kg</td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </c:otherwise>
        </c:choose>
      </div>
    </section>

    <form id="formulario" class="painel formulario" action="${raiz}/doadores" method="post">
      <header class="painel-topo">
        <h2>${empty doador ? 'Novo doador' : 'Editar doador'}</h2>
        <c:if test="${not empty doador}"><a href="${raiz}/doadores">Cancelar</a></c:if>
      </header>
      <input type="hidden" name="id" value="${doador.idDoador}">

      <label>Nome
        <input type="text" id="nome" name="nome" maxlength="100" required autocomplete="off" value="<c:out value='${doador.nome}' />">
      </label>
      <label>Telefone
        <input type="tel" id="telefone" name="telefone" maxlength="20" required autocomplete="off" value="<c:out value='${doador.telefone}' />">
      </label>
      <div class="dupla">
        <label>Idade
          <input type="number" id="idade" name="idade" min="1" max="120" required value="${doador.idade}">
        </label>
        <label>Peso (kg)
          <input type="number" id="peso" name="peso" min="0.1" max="500" step="0.1" required value="${empty doador ? '' : doador.peso % 1 == 0 ? doador.peso.intValue() : doador.peso}">
        </label>
      </div>
      <fieldset>
        <legend>Tipo sanguíneo</legend>
        <div class="tipos">
          <c:forEach var="t" items="${tipos}">
            <label><input type="radio" name="tipo" value="${t}" required ${t == doador.tipoSanguineo ? 'checked' : ''}>${t}</label>
          </c:forEach>
        </div>
      </fieldset>

      <c:choose>
        <c:when test="${not empty doador}">
          <button class="botao botao-principal" name="op" value="Atualizar">Salvar alterações</button>
          <button class="botao botao-perigo" type="button" command="show-modal" commandfor="excluir">Excluir doador</button>
          <dialog id="excluir" closedby="any" aria-labelledby="excluir-titulo">
            <h2 id="excluir-titulo">Excluir <c:out value="${doador.nome}" />?</h2>
            <p>O cadastro será apagado e não dá para desfazer.</p>
            <div class="acoes">
              <button class="botao" type="button" command="close" commandfor="excluir" autofocus>Cancelar</button>
              <button class="botao botao-principal" name="op" value="Deletar" formnovalidate>Excluir</button>
            </div>
          </dialog>
        </c:when>
        <c:otherwise><button class="botao botao-principal" name="op" value="Cadastrar">Cadastrar doador</button></c:otherwise>
      </c:choose>
    </form>
  </div>
</t:pagina>

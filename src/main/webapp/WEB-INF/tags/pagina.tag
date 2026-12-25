<%@ tag pageEncoding="UTF-8" body-content="scriptless" description="Estrutura comum das telas: menu, avisos e conteúdo" %>
<%@ attribute name="titulo" required="true" %>
<%@ attribute name="ativo" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<c:set var="raiz" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <meta name="color-scheme" content="light dark">
  <title>${titulo} · Hemocentro CHAPS</title>
  <link rel="icon" href="${raiz}/img/logo.png">
  <link rel="stylesheet" href="${raiz}/style/hemocentro.css">
</head>
<body>
  <a class="pular" href="#conteudo">Pular para o conteúdo</a>

  <aside class="lateral">
    <a class="marca" href="${raiz}/">
      <img src="${raiz}/img/logo.png" alt="" width="36" height="36">
      <span>CHAPS<small>Hemocentro</small></span>
    </a>
    <nav class="menu" aria-label="Principal">
      <t:item href="${raiz}/" nome="Início" atual="${ativo == 'inicio'}"><path d="M4 11 12 4l8 7v8a1 1 0 0 1-1 1h-4v-6H9v6H5a1 1 0 0 1-1-1z"/></t:item>
      <t:item href="${raiz}/doadores" nome="Doadores" atual="${ativo == 'doadores'}"><circle cx="9" cy="8" r="3.5"/><path d="M2.5 20a6.5 6.5 0 0 1 13 0M16 4.9a3.5 3.5 0 0 1 0 6.2M18 14.2a6.5 6.5 0 0 1 3.5 5.8"/></t:item>
      <t:item href="${raiz}/doacoes" nome="Doações" atual="${ativo == 'doacoes'}"><path d="M12 3.5c3.4 4.2 6 7.4 6 10.500a6 6 0 0 1-12 0c0-3.1 2.6-6.3 6-10.500z"/></t:item>
      <t:item href="${raiz}/estoque" nome="Estoque" atual="${ativo == 'estoque'}"><rect x="5" y="5" width="14" height="13" rx="3.5"/><path d="M10 5V2.500M14 5V2.500M12 18v3.500M5 11.500h14"/></t:item>
      <t:item href="${raiz}/compatibilidade" nome="Compatíveis" atual="${ativo == 'compatibilidade'}"><path d="M4 8.500h15M15.5 5 19 8.5 15.5 12M20 15.500H5M8.5 12 5 15.5 8.5 19"/></t:item>
    </nav>
  </aside>

  <main id="conteudo" class="conteudo">
    <%-- Resultado da última operação: aparece uma vez. O erro fica na tela até a próxima ação. --%>
    <c:if test="${not empty sessionScope.mensagem}">
      <p class="aviso aviso-ok" role="status"><c:out value="${sessionScope.mensagem}" /></p>
      <c:remove var="mensagem" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.erro}">
      <p class="aviso aviso-erro" role="alert"><c:out value="${sessionScope.erro}" /></p>
      <c:remove var="erro" scope="session" />
    </c:if>
    <c:if test="${not empty requestScope.aviso}">
      <p class="aviso aviso-erro" role="alert"><c:out value="${requestScope.aviso}" /></p>
    </c:if>

    <jsp:doBody />
  </main>
</body>
</html>

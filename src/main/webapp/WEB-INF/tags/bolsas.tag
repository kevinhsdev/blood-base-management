<%@ tag pageEncoding="UTF-8" body-content="empty" description="As oito bolsas do estoque, com o nível em relação ao tipo que tem mais sangue" %>
<%@ attribute name="estoques" type="java.util.List" required="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="pt_BR" />
<c:set var="maior" value="0" />
<c:forEach var="e" items="${estoques}"><c:if test="${e.quantidadeSangue > maior}"><c:set var="maior" value="${e.quantidadeSangue}" /></c:if></c:forEach>
<ul class="bolsas">
  <c:forEach var="e" items="${estoques}">
    <li class="${e.quantidadeSangue > 0 ? '' : 'vazia'}" data-tipo="${e.tipoSanguineo}">
      <svg viewBox="0 0 80 104" aria-hidden="true">
        <path class="tubo" d="M30 14V4M50 14V4M40 92v10" />
        <g class="dentro">
          <rect class="plastico" x="8" y="14" width="64" height="78" />
          <rect class="sangue" x="8" y="14" width="64" height="78" style="--nivel: ${maior > 0 ? e.quantidadeSangue / maior : 0}" />
        </g>
        <rect class="contorno" x="8" y="14" width="64" height="78" rx="16" />
      </svg>
      <strong>${e.tipoSanguineo}</strong>
      <span><fmt:formatNumber value="${e.quantidadeSangue}" maxFractionDigits="1" /> ml</span>
    </li>
  </c:forEach>
</ul>


<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<fmt:setLocale value="es_MX" />

<!doctype html>
<html lang="es-MX">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <title>Detalle de la función | Boletera</title>

  <link rel="stylesheet"
        href="<c:url value='/assets/boletera.css'><c:param name='v' value='panel-1'/></c:url>">

  <script src="<c:url value='/assets/asientos.js'><c:param name='v' value='mapas-deportes-conciertos-3' /></c:url>"
          defer></script>

  <style>
    /* =========================================
       MAPAS GENERALES DE LOCALIDADES
       ========================================= */

    .plano-zonas {
      margin: 24px 0;
      padding: 18px;
      overflow: hidden;
      border: 1px solid var(--border);
      border-radius: 16px;
      background: var(--page);
    }

    .plano-zonas h3 {
      margin-top: 0;
      text-align: center;
    }

    .plano-zonas > p {
      text-align: center;
    }

    .plano-deportivo,
    .plano-concierto {
      display: grid;
      grid-template-columns: minmax(0, 1fr) minmax(0, 2fr) minmax(0, 1fr);
      gap: 12px;
      align-items: stretch;
    }

    .plano-deportivo {
      grid-template-areas:
        "cabecera cabecera cabecera"
        "palcos cancha tribuna"
        "general cancha preferente"
        "sur sur sur";
    }

    .plano-concierto {
      grid-template-areas:
        "gradas gradas gradas"
        "palcos escenario lateral"
        "general escenario preferente"
        "vip vip vip";
    }

    .zona-grupo {
      display: flex;
      flex-direction: column;
      justify-content: center;
      gap: 8px;
      min-width: 0;
      padding: 12px;
      border: 1px solid var(--border);
      border-radius: 12px;
      background: var(--surface);
    }

    .zona-grupo h4 {
      margin: 0 0 6px;
      color: #dce7ff;
      text-align: center;
      font-size: 13px;
      text-transform: uppercase;
    }

    .zona-mapa-enlace {
      display: flex;
      flex-direction: column;
      gap: 4px;
      padding: 10px;
      border: 1px solid #6687d8;
      border-radius: 9px;
      background: #1c3979;
      color: white;
      text-decoration: none;
      text-align: center;
      transition: transform .2s, background .2s;
    }

    .zona-mapa-enlace:hover {
      transform: translateY(-2px);
      background: #2853a5;
    }

    .zona-mapa-enlace strong {
      font-size: 14px;
    }

    .zona-mapa-enlace small {
      font-size: 12px;
    }

    .zona-mapa-enlace.agotada {
      opacity: .5;
      filter: grayscale(1);
    }

    .zona-cancha,
    .zona-escenario {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      min-height: 260px;
      padding: 20px;
      border: 3px solid #b9e2bd;
      border-radius: 12px;
      color: white;
      text-align: center;
    }

    .zona-cancha {
      background:
        repeating-linear-gradient(
          90deg,
          #267345 0,
          #267345 50px,
          #2e8050 50px,
          #2e8050 100px
        );
    }

    .zona-escenario {
      border-color: #d7b4ff;
      background: radial-gradient(ellipse at center, #7145a5, #24133e 75%);
    }

    .zona-cancha strong,
    .zona-escenario strong {
      padding: 10px;
      border-radius: 8px;
      background: #102b24d9;
      font-size: 18px;
    }

    .zona-escenario strong {
      background: #160d29d9;
    }

    .zona-cancha small,
    .zona-escenario small {
      margin-top: 8px;
      font-weight: bold;
    }

    .grupo-cabecera { grid-area: cabecera; }
    .grupo-palcos { grid-area: palcos; }
    .grupo-tribuna { grid-area: tribuna; }
    .grupo-general { grid-area: general; }
    .grupo-preferente { grid-area: preferente; }
    .grupo-sur { grid-area: sur; }
    .grupo-cancha { grid-area: cancha; }
    .grupo-gradas { grid-area: gradas; }
    .grupo-escenario { grid-area: escenario; }
    .grupo-lateral { grid-area: lateral; }
    .grupo-vip { grid-area: vip; }

    .plano-nota {
      margin-top: 12px;
      color: var(--muted);
      font-size: 12px;
    }



    /* =========================================
       MAPA GENERAL DE FESTIVALES
       ========================================= */

    .plano-festival {
      margin: 24px 0;
      padding: 20px;
      border: 1px solid var(--border);
      border-radius: 16px;
      background: var(--page);
    }

    .plano-festival h3,
    .plano-festival > p {
      text-align: center;
    }

    .festival-escenario {
      display: flex;
      min-height: 110px;
      margin: 18px auto 26px;
      max-width: 620px;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 8px;
      border: 2px solid #d7b4ff;
      border-radius: 18px 18px 42px 42px;
      color: #fff;
      text-align: center;
      background: radial-gradient(ellipse at center, #8752bb, #24133e 78%);
      box-shadow: 0 8px 28px #0006;
    }

    .festival-escenario strong {
      font-size: 22px;
      letter-spacing: 1px;
    }

    .festival-zonas-mapa {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 14px;
      align-items: stretch;
    }

    .festival-zona-mapa {
      display: flex;
      min-height: 135px;
      padding: 16px 12px;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 8px;
      border: 2px solid #6687d8;
      border-radius: 14px;
      color: #fff;
      text-align: center;
      text-decoration: none;
      background: linear-gradient(145deg, #244b91, var(--surface));
      transition: transform .2s, border-color .2s, filter .2s;
    }

    .festival-zona-mapa:hover,
    .festival-zona-mapa:focus-visible {
      transform: translateY(-3px);
      border-color: #b9d0ff;
      outline: 2px solid #b9d0ff;
      outline-offset: 2px;
    }

    .festival-zona-mapa strong {
      font-size: 17px;
    }

    .festival-zona-mapa small {
      font-size: 13px;
    }

    .festival-zona-mapa.vip {
      border-color: #d6b35e;
      background: linear-gradient(145deg, #76521b, #332713);
    }

    .festival-zona-mapa.preferente {
      border-color: #a98be7;
      background: linear-gradient(145deg, #563b86, #241b3c);
    }

    .festival-zona-mapa.general {
      border-color: #69a8a0;
      background: linear-gradient(145deg, #24675e, #17332f);
    }

    .festival-zona-mapa.agotada {
      opacity: .5;
      filter: grayscale(1);
    }

    .festival-mapa-nota {
      margin-top: 16px;
      color: var(--muted);
      font-size: 12px;
      text-align: center;
    }

    .festival-zona-destino {
      scroll-margin-top: 24px;
    }

    @media (max-width: 650px) {
      .festival-zonas-mapa {
        grid-template-columns: 1fr;
      }

      .festival-zona-mapa {
        min-height: 105px;
      }

      .festival-escenario {
        min-height: 90px;
      }
    }

    @media (max-width: 650px) {
      .plano-deportivo {
        grid-template-columns: 1fr 1fr;
        grid-template-areas:
          "cabecera cabecera"
          "palcos tribuna"
          "cancha cancha"
          "general preferente"
          "sur sur";
      }

      .plano-concierto {
        grid-template-columns: 1fr 1fr;
        grid-template-areas:
          "escenario escenario"
          "vip vip"
          "palcos lateral"
          "preferente gradas"
          "general general";
      }

      .zona-cancha,
      .zona-escenario {
        min-height: 160px;
      }
    }

    /* MAPA INTERACTIVO DE FESTIVALES */
    .plano-festival {
      position: relative;
      margin: 24px 0;
      padding: 22px;
      overflow: hidden;
      border: 1px solid var(--border);
      border-radius: 18px;
      background: radial-gradient(ellipse at 50% 45%, #1c3156 0, #101b34 58%, var(--page) 100%);
    }
    .plano-festival h3,
    .plano-festival > p { text-align: center; }
    .festival-escenario {
      display: flex;
      width: min(76%, 690px);
      min-height: 112px;
      margin: 22px auto 34px;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 8px;
      border: 3px solid #d7b4ff;
      border-radius: 18px 18px 48px 48px;
      color: #fff;
      text-align: center;
      background: radial-gradient(ellipse at center, #8752bb 0, #48246e 58%, #24133e 100%);
      box-shadow: 0 10px 30px #0008, inset 0 0 24px #d7b4ff35;
    }
    .festival-escenario strong { font-size: clamp(17px, 2.5vw, 23px); letter-spacing: 1px; }
    .festival-escenario span { color: #f0e6ff; font-size: 14px; }
    .festival-zonas-mapa {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 16px;
      align-items: start;
      max-width: 900px;
      margin: 0 auto;
      padding: 22px 10px 14px;
      border: 2px solid #536b96;
      border-top: 0;
      border-radius: 48% 48% 22px 22px / 22% 22% 22px 22px;
      background: linear-gradient(180deg, #24395d88, #111e37cc 80%);
      box-shadow: inset 0 18px 28px #0003;
    }
    .festival-zona-contenedor { min-width: 0; }
    .festival-zona-mapa {
      display: flex;
      width: 100%;
      min-height: 145px;
      padding: 18px 12px;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 9px;
      border: 2px solid #6687d8;
      border-radius: 34px 34px 14px 14px;
      color: #fff;
      font: inherit;
      text-align: center;
      cursor: pointer;
      background: linear-gradient(155deg, #244b91, var(--surface) 82%);
      box-shadow: 0 8px 18px #0005, inset 0 0 18px #ffffff0b;
      transition: transform .2s, border-color .2s, box-shadow .2s;
    }
    .festival-zona-mapa strong { font-size: 17px; }
    .festival-zona-mapa small { font-size: 13px; }
    .festival-zona-mapa:hover,
    .festival-zona-mapa:focus-visible { transform: translateY(-4px); outline: 2px solid #b9d0ff; outline-offset: 3px; }
    .festival-zona-mapa.seleccionada { outline: 3px solid #dce7ff; outline-offset: 3px; transform: translateY(-3px); }
    .festival-zona-mapa.vip { border-color: #d6b35e; background: linear-gradient(145deg, #76521b, #332713); }
    .festival-zona-mapa.preferente { border-color: #a98be7; background: linear-gradient(145deg, #563b86, #241b3c); }
    .festival-zona-mapa.general { border-color: #69a8a0; background: linear-gradient(145deg, #24675e, #17332f); }
    .festival-zona-mapa.agotada { opacity: .48; filter: grayscale(1); cursor: not-allowed; }
    .festival-compra-form { margin-top: 12px; padding: 12px; border: 1px solid #8fb4ff; border-radius: 12px; background: var(--surface); text-align: left; }
    .festival-compra-form[hidden] { display: none; }
    .festival-compra-form label { display: flex; flex-direction: column; gap: 7px; color: #fff; font-weight: 600; }
    .festival-compra-form input[type="number"] { width: 100%; box-sizing: border-box; padding: 10px; border: 1px solid #6687d8; border-radius: 8px; background: var(--page); color: #fff; }
    .festival-compra-form .button { width: 100%; margin-top: 10px; }
    .festival-mapa-nota { margin-top: 17px; color: var(--muted); font-size: 12px; text-align: center; }
    @media (max-width: 650px) {
      .plano-festival { padding: 14px; }
      .festival-escenario { width: 92%; min-height: 90px; }
      .festival-zonas-mapa { grid-template-columns: 1fr; border-radius: 24px; }
      .festival-zona-mapa { min-height: 105px; }
    }

  </style>
</head>

<body>

  <%@ include file="cabecera.jspf" %>

  <main class="wrap content detail">

    <a class="back" href="${cartelera}">← Volver a la cartelera</a>

    <h1>
      <c:out value="${funcion.titulo}" default="Detalle de la función" />
    </h1>

    <c:if test="${not empty funcion}">

      <p class="metadata">
        <fmt:formatDate value="${funcion.fecha}"
                        pattern="d 'de' MMMM 'de' yyyy" />
        ·
        <fmt:formatDate value="${funcion.hora}" pattern="HH:mm" />

        <c:if test="${not empty funcion.horaFin}">
          a
          <fmt:formatDate value="${funcion.horaFin}" pattern="HH:mm" />
        </c:if>

        h
        <br>

        <c:out value="${funcion.sede}" />
        ·
        <c:out value="${funcion.ciudad}" />
      </p>

      <c:url value="/mi-lista" var="miLista" />

      <div class="admin-seccion">

        <c:choose>

          <c:when test="${eventoGuardado}">
            <a href="${miLista}">Agregado a mi lista · Ver lista</a>
          </c:when>

          <c:when test="${not empty sessionScope.usuarioId}">
            <form method="post" action="${miLista}">

              <input type="hidden"
                     name="funcion"
                     value="${funcion.idFecha}">

              <input type="hidden"
                     name="token"
                     value="<c:out value='${sessionScope.tokenSesion}' />">

              <button class="button" type="submit">
                Agregar a mi lista
              </button>

            </form>
          </c:when>

          <c:otherwise>

            <c:url value="/login" var="loginLista">
              <c:param name="volverFuncion" value="${funcion.idFecha}" />
            </c:url>

            <a class="button" href="${loginLista}">
              Iniciar sesión para agregar a mi lista
            </a>

          </c:otherwise>

        </c:choose>

      </div>

      <p class="description">
        <c:out value="${funcion.descripcion}" />
      </p>

    </c:if>

    <c:choose>

      <c:when test="${not empty error}">

        <p class="notice" role="alert">
          <c:out value="${error}" />
        </p>

      </c:when>

      <c:otherwise>

        <c:if test="${not empty funcionesDelDia}">

          <section class="summary admin-seccion"
                   aria-labelledby="funciones-del-dia">

            <h2 id="funciones-del-dia">
              Funciones del día (${fn:length(funcionesDelDia)})
            </h2>

            <ul class="horarios-del-dia">

              <c:forEach var="horario" items="${funcionesDelDia}">

                <c:url value="/eventos" var="enlaceHorario">
                  <c:param name="funcion" value="${horario.id}" />
                </c:url>

                <fmt:formatDate var="inicioHorario"
                                value="${horario.inicio}"
                                pattern="HH:mm" />

                <fmt:formatDate var="finHorario"
                                value="${horario.fin}"
                                pattern="HH:mm" />

                <c:choose>
                  <c:when test="${empty finHorario}">
                    <c:set var="turno" value="${inicioHorario}" />
                  </c:when>
                  <c:otherwise>
                    <c:set var="turno" value="${inicioHorario} a ${finHorario}" />
                  </c:otherwise>
                </c:choose>

                <li>

                  <c:choose>

                    <c:when test="${horario.id eq funcion.idFecha}">
                      <strong aria-current="true">
                        <c:out value="${turno}" /> h · Seleccionada
                      </strong>
                    </c:when>

                    <c:otherwise>
                      <a href="${enlaceHorario}">
                        <c:out value="${turno}" /> h
                      </a>
                    </c:otherwise>

                  </c:choose>

                </li>

              </c:forEach>

            </ul>

          </section>

        </c:if>

        <h2>Zonas y boletos</h2>

        <c:if test="${not empty aviso}">
          <p class="notice" role="alert">
            <c:out value="${aviso}" />
          </p>
        </c:if>

        <%-- PLANO ORIGINAL DE TEATRO --%>

        <c:if test="${teatro and not empty zonas}">

          <section class="summary teatro"
                   aria-labelledby="plano-teatro">

            <h3 id="plano-teatro">Plano de zonas</h3>

            <p>
              Plano esquemático. Selecciona una zona para ver sus butacas.
            </p>

            <div class="teatro-plano"
                 role="region"
                 aria-label="Zonas del teatro"
                 tabindex="0">

              <p class="teatro-escenario">Escenario</p>

              <ul class="teatro-zonas">

                <c:forEach var="zona" items="${zonasTeatro}">

                  <c:url value="/eventos" var="enlaceZona">
                    <c:param name="funcion" value="${funcion.idFecha}" />
                    <c:param name="zona" value="${zona.id}" />
                  </c:url>

                  <li>

                    <a href="${enlaceZona}#asientos"
                       ${zona.id eq zonaNumerada.id ? 'aria-current="true"' : ''}>

                      <strong>
                        <c:out value="${zona.nombre}" />
                      </strong>

                      <span>
                        $<fmt:formatNumber value="${zona.precio}"
                                           minFractionDigits="2"
                                           maxFractionDigits="2" />
                        MXN
                      </span>

                      <c:if test="${zona.disponibles le 0}">
                        <span>Agotada</span>
                      </c:if>

                    </a>

                  </li>

                </c:forEach>

              </ul>

            </div>

          </section>

        </c:if>

        <%-- IDENTIFICAR CATEGORÍAS --%>

        <c:set var="categoriaMapa"
               value="${fn:toLowerCase(funcion.categoria)}" />

        <c:set var="mapaDeportivo"
               value="${fn:contains(categoriaMapa, 'deport')}" />

        <c:set var="mapaConcierto"
               value="${fn:contains(categoriaMapa, 'conciert')}" />

        <c:set var="mapaFestival"
               value="${fn:contains(categoriaMapa, 'festival')}" />

        <c:set var="mapaInteractivo"
               value="${mapaDeportivo or mapaConcierto or mapaFestival}" />

        <%-- MAPA GENERAL E INTERACTIVO DE FESTIVALES --%>
        <c:if test="${not teatro and mapaFestival and not empty zonasVisibles}">
          <section class="plano-festival" aria-labelledby="titulo-mapa-festival">
            <h3 id="titulo-mapa-festival">Mapa del festival · Localidades</h3>
            <p>Selecciona una zona del mapa para elegir la cantidad de boletos.</p>
            <div class="festival-escenario">
              <strong>ESCENARIO PRINCIPAL</strong>
              <span>Frente del festival</span>
            </div>
            <div class="festival-zonas-mapa">
              <c:forEach var="zona" items="${zonasVisibles}">
                <c:set var="nombreZonaFestival" value="${fn:toLowerCase(zona.nombre)}" />
                <div class="festival-zona-contenedor">
                  <button class="festival-zona-mapa ${zona.disponibles le 0 ? 'agotada' : ''} ${fn:contains(nombreZonaFestival, 'vip') ? 'vip' : fn:contains(nombreZonaFestival, 'preferente') ? 'preferente' : fn:contains(nombreZonaFestival, 'general') ? 'general' : ''}"
                          type="button"
                          data-festival-zona="${zona.id}"
                          aria-expanded="false"
                          aria-controls="festival-compra-${zona.id}"
                          ${zona.disponibles le 0 ? 'disabled="disabled"' : ''}>
                    <strong><c:out value="${zona.nombre}" /></strong>
                    <small>$<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN</small>
                    <small>
                      <c:choose>
                        <c:when test="${zona.disponibles gt 0}"><c:out value="${zona.disponibles}" /> disponibles</c:when>
                        <c:otherwise>Agotada</c:otherwise>
                      </c:choose>
                    </small>
                  </button>
                  <c:if test="${zona.disponibles gt 0}">
                    <form class="festival-compra-form" id="festival-compra-${zona.id}" method="get" action="${cartelera}" hidden>
                      <input type="hidden" name="funcion" value="${funcion.idFecha}">
                      <input type="hidden" name="zona" value="${zona.id}">
                      <%-- Se envía 1 boleto por defecto; no se muestra selector de cantidad. --%>
                      <input type="hidden" name="cantidad" value="1">
                      <button class="button" type="submit">Continuar</button>
                    </form>
                  </c:if>
                </div>
              </c:forEach>
            </div>
            <p class="festival-mapa-nota">Selecciona una zona del mapa para continuar con la compra.</p>
          </section>
        </c:if>

        <%-- MAPA GENERAL DE DEPORTES --%>

        <c:if test="${not teatro and mapaDeportivo and not empty zonasVisibles}">

          <section class="plano-zonas">

            <h3>Estadio · Mapa de localidades</h3>

            <p>Selecciona una localidad para consultar sus asientos y boletos.</p>

            <div class="plano-deportivo">

              <div class="zona-grupo grupo-cabecera">

                <h4>Cabeceras</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'cabecera')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-palcos">

                <h4>Palcos</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'palco') or fn:contains(nombreZonaMapa, 'vip')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-cancha grupo-cancha">
                <strong>CANCHA / CAMPO</strong>
                <small>Terreno de juego</small>
              </div>

              <div class="zona-grupo grupo-tribuna">

                <h4>Tribuna</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'tribuna')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-general">

                <h4>Zona general</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${not fn:contains(nombreZonaMapa, 'palco')
                                and not fn:contains(nombreZonaMapa, 'vip')
                                and not fn:contains(nombreZonaMapa, 'tribuna')
                                and not fn:contains(nombreZonaMapa, 'cabecera')
                                and not fn:contains(nombreZonaMapa, 'preferente')
                                and not fn:contains(nombreZonaMapa, 'cancha')
                                and not fn:contains(nombreZonaMapa, 'ras de cancha')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-preferente">

                <h4>Preferente / A ras de cancha</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'preferente')
                                or fn:contains(nombreZonaMapa, 'cancha')
                                or fn:contains(nombreZonaMapa, 'ras de cancha')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-sur">
                <h4>Grada Sur</h4>
                <p>Localidades detrás de la portería</p>
              </div>

            </div>

            <p class="plano-nota">
              Las localidades corresponden a las zonas registradas para este evento.
            </p>

          </section>

        </c:if>

        <%-- MAPA GENERAL DE CONCIERTOS --%>

        <c:if test="${not teatro and mapaConcierto and not empty zonasVisibles}">

          <section class="plano-zonas">

            <h3>Mapa de localidades del concierto</h3>

            <p>Selecciona una zona para consultar sus boletos.</p>

            <div class="plano-concierto">

              <div class="zona-grupo grupo-gradas">

                <h4>Gradas</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'grada')
                                or fn:contains(nombreZonaMapa, 'lateral')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-palcos">

                <h4>Palcos</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'palco')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-escenario grupo-escenario">
                <strong>ESCENARIO</strong>
                <small>Artistas y presentación</small>
              </div>

              <div class="zona-grupo grupo-lateral">

                <h4>Localidades laterales</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'lateral')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-general">

                <h4>General</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${not fn:contains(nombreZonaMapa, 'palco')
                                and not fn:contains(nombreZonaMapa, 'vip')
                                and not fn:contains(nombreZonaMapa, 'platino')
                                and not fn:contains(nombreZonaMapa, 'pit')
                                and not fn:contains(nombreZonaMapa, 'preferente')
                                and not fn:contains(nombreZonaMapa, 'grada')
                                and not fn:contains(nombreZonaMapa, 'lateral')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-preferente">

                <h4>Preferente</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'preferente')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

              <div class="zona-grupo grupo-vip">

                <h4>VIP / Zona cercana al escenario</h4>

                <c:forEach var="zona" items="${zonasVisibles}">

                  <c:set var="nombreZonaMapa"
                         value="${fn:toLowerCase(zona.nombre)}" />

                  <c:if test="${fn:contains(nombreZonaMapa, 'vip')
                                or fn:contains(nombreZonaMapa, 'platino')
                                or fn:contains(nombreZonaMapa, 'pit')}">

                    <c:url value="/eventos" var="enlaceMapa">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="zona-mapa-enlace ${zona.disponibles le 0 ? 'agotada' : ''}"
                       href="${enlaceMapa}#asientos">

                      <strong><c:out value="${zona.nombre}" /></strong>

                      <small>
                        $<fmt:formatNumber value="${zona.precio}" minFractionDigits="2" maxFractionDigits="2" /> MXN
                      </small>

                      <small><c:out value="${zona.disponibles}" /> disponibles</small>

                    </a>

                  </c:if>

                </c:forEach>

              </div>

            </div>

            <p class="plano-nota">
              Las localidades corresponden a las zonas registradas para este concierto.
            </p>

          </section>

        </c:if>

        <%-- MAPA DE ASIENTOS DE LA ZONA SELECCIONADA --%>

        <c:if test="${not empty zonaNumerada}">

          <section class="summary asiento-panel ${teatro ? 'teatro' : ''}"
                   id="asientos"
                   aria-labelledby="titulo-asientos">

            <h3 id="titulo-asientos">
              Sección <c:out value="${zonaNumerada.nombre}" />
            </h3>

            <p>
              <c:out value="${funcion.sede}" />
              ·
              <c:out value="${funcion.ciudad}" />
            </p>

            <p>
              $<fmt:formatNumber value="${zonaNumerada.precio}"
                                 minFractionDigits="2"
                                 maxFractionDigits="2" />
              MXN por boleto
            </p>

            <c:choose>

              <c:when test="${not empty filasAsientos}">

                <form class="asientos-selector"
                      method="get"
                      action="${cartelera}"
                      data-precio="${zonaNumerada.precio}"
                      data-cupo="${zonaNumerada.disponibles}">

                  <input type="hidden"
                         name="funcion"
                         value="${funcion.idFecha}">

                  <input type="hidden"
                         name="zona"
                         value="${zonaNumerada.id}">

                  <input type="hidden"
                         name="revisar"
                         value="1">

                  <div class="asientos-sala">

                    <ul class="asientos-leyenda"
                        aria-label="Estados de los asientos">

                      <li>
                        <span class="asiento-muestra"
                              aria-hidden="true"></span>
                        Disponible
                      </li>

                      <li>
                        <span class="asiento-muestra elegido"
                              aria-hidden="true">✓</span>
                        Seleccionado
                      </li>

                      <li>
                        <span class="asiento-muestra ocupado"
                              aria-hidden="true">×</span>
                        No disponible
                      </li>

                    </ul>

                    <c:if test="${mapaInteractivo}">

                      <div class="mapa-controles"
                           aria-label="Controles del mapa">

                        <button type="button"
                                data-zoom-out
                                aria-label="Alejar mapa">−</button>

                        <button type="button"
                                data-zoom-reset
                                aria-label="Restablecer mapa">⟳</button>

                        <button type="button"
                                data-zoom-in
                                aria-label="Acercar mapa">+</button>

                      </div>

                    </c:if>

                    <div class="asientos-desplazamiento ${mapaInteractivo ? 'mapa-interactivo' : ''}"
                         role="region"
                         aria-label="Mapa de asientos"
                         tabindex="0">

                      <div class="asientos-mapa ${mapaInteractivo ? 'mapa-zoom-contenido' : ''}"
                           data-mapa-contenido="${mapaInteractivo ? 'true' : 'false'}"
                           data-tipo-mapa="${mapaDeportivo ? 'deportes' : mapaConcierto ? 'conciertos' : mapaFestival ? 'festivales' : 'otro'}">

                        <c:choose>

                          <c:when test="${teatro}">
                            <p class="teatro-escenario">Escenario</p>
                          </c:when>

                          <c:when test="${mapaDeportivo}">
                            <p class="mapa-frente">CANCHA / CAMPO</p>
                          </c:when>

                          <c:when test="${mapaConcierto}">
                            <p class="mapa-frente">ESCENARIO</p>
                          </c:when>

                          <c:when test="${mapaFestival}">
                            <p class="mapa-frente">ESCENARIO PRINCIPAL</p>
                          </c:when>

                          <c:when test="${funcion.categoria eq 'Cine'}">
                            <p class="asientos-pantalla">Pantalla</p>
                          </c:when>

                          <c:otherwise>
                            <p class="asientos-pantalla">Frente de la sala</p>
                          </c:otherwise>

                        </c:choose>

                        <c:forEach var="fila" items="${filasAsientos}">

                          <div class="asientos-fila"
                               role="group"
                               aria-label="Fila <c:out value='${fila.key}' />">

                            <strong aria-hidden="true">
                              <c:out value="${fila.key}" />
                            </strong>

                            <div class="asientos-fila-opciones">

                              <c:forEach var="asiento" items="${fila.value}">

                                <c:choose>

                                  <c:when test="${asiento.disponible and puedeElegirAsientos}">

                                    <label class="asiento-opcion">

                                      <input class="sr-only"
                                             type="checkbox"
                                             name="asiento"
                                             value="${asiento.id}"
                                             aria-label="Asiento <c:out value='${asiento.fila}' /> <c:out value='${asiento.numero}' />"
                                             data-etiqueta="<c:out value='${asiento.fila}' />-<c:out value='${asiento.numero}' />">

                                      <span class="asiento-numero"
                                            aria-hidden="true">
                                        <c:out value="${asiento.numero}" />
                                      </span>

                                    </label>

                                  </c:when>

                                  <c:otherwise>

                                    <span class="asiento-numero ocupado">
                                      <span class="sr-only">Asiento </span>
                                      <c:out value="${asiento.numero}" />
                                      <span class="sr-only"> no disponible</span>
                                    </span>

                                  </c:otherwise>

                                </c:choose>

                              </c:forEach>

                            </div>

                          </div>

                        </c:forEach>

                      </div>

                    </div>

                  </div>

                  <aside class="asientos-resumen"
                         aria-labelledby="resumen-asientos">

                    <h4 id="resumen-asientos">Tu selección</h4>

                    <div data-resumen-asientos
                         aria-live="polite"
                         aria-atomic="true"
                         hidden>

                      <p data-conteo>0 boletos</p>

                      <p data-lista>Elige un asiento por boleto.</p>

                      <p class="total">
                        Subtotal
                        <span data-subtotal>$0.00 MXN</span>
                      </p>

                    </div>

                    <c:choose>

                      <c:when test="${puedeElegirAsientos}">

                        <p class="notice"
                           role="status"
                           data-aviso-asientos
                           hidden></p>

                        <button class="button" type="submit">
                          Revisar selección
                        </button>

                      </c:when>

                      <c:otherwise>

                        <p>
                          Por el momento no hay asientos disponibles
                          en esta zona.
                        </p>

                      </c:otherwise>

                    </c:choose>

                  </aside>

                </form>

              </c:when>

              <c:otherwise>

                <p>Esta zona todavía no tiene asientos registrados.</p>

              </c:otherwise>

            </c:choose>

          </section>

        </c:if>

        <%-- FESTIVALES Y OTROS EVENTOS SIN ASIENTO ASIGNADO --%>

        <c:if test="${not teatro and not mapaFestival and not empty zonasVisibles
                      and (not mapaDeportivo and not mapaConcierto)}">

          <div class="zones">

            <c:forEach var="zona" items="${zonasVisibles}">

              <article class="zone festival-zona-destino"
                       id="${mapaFestival ? 'festival-zona-' : ''}${mapaFestival ? zona.id : ''}">

                <div>

                  <h3><c:out value="${zona.nombre}" /></h3>

                  <p>
                    <strong>
                      $<fmt:formatNumber value="${zona.precio}"
                                         minFractionDigits="2"
                                         maxFractionDigits="2" />
                      MXN
                    </strong>
                    por boleto
                  </p>

                  <p>
                    ${festival ? 'Acceso sin asiento asignado' : 'Asientos numerados'}
                  </p>

                </div>

                <c:choose>

                  <c:when test="${zona.disponibles gt 0 and not festival}">

                    <c:url value="/eventos" var="elegirAsientos">
                      <c:param name="funcion" value="${funcion.idFecha}" />
                      <c:param name="zona" value="${zona.id}" />
                    </c:url>

                    <a class="button"
                       href="${elegirAsientos}#asientos">
                      Elegir asientos
                    </a>

                  </c:when>

                  <c:when test="${zona.disponibles gt 0}">

                    <form class="ticket-form"
                          method="get"
                          action="${cartelera}">

                      <input type="hidden"
                             name="funcion"
                             value="${funcion.idFecha}">

                      <input type="hidden"
                             name="zona"
                             value="${zona.id}">

                      <label>
                        Boletos para
                        <c:out value="${zona.nombre}" />

                        <input type="number"
                               name="cantidad"
                               min="1"
                               max="${zona.disponibles}"
                               value="1"
                               required>
                      </label>

                      <button class="button" type="submit">
                        Ir a método de pago
                      </button>

                    </form>

                  </c:when>

                  <c:otherwise>
                    <p>Agotada</p>
                  </c:otherwise>

                </c:choose>

              </article>

            </c:forEach>

          </div>

        </c:if>

        <c:if test="${empty zonas}">
          <p class="notice">
            Todavía no hay zonas publicadas para esta función.
          </p>
        </c:if>

      </c:otherwise>

    </c:choose>

  </main>


  <script>
    document.addEventListener('DOMContentLoaded', function () {
      var botones = document.querySelectorAll('[data-festival-zona]');
      botones.forEach(function (boton) {
        boton.addEventListener('click', function () {
          var idZona = boton.getAttribute('data-festival-zona');
          var formulario = document.getElementById('festival-compra-' + idZona);
          if (!formulario) return;
          var yaAbierto = !formulario.hidden;
          document.querySelectorAll('.festival-compra-form').forEach(function (form) { form.hidden = true; });
          document.querySelectorAll('[data-festival-zona]').forEach(function (otro) {
            otro.classList.remove('seleccionada');
            otro.setAttribute('aria-expanded', 'false');
          });
          if (!yaAbierto) {
            formulario.hidden = false;
            boton.classList.add('seleccionada');
            boton.setAttribute('aria-expanded', 'true');
            var cantidad = formulario.querySelector('input[name="cantidad"]');
            if (cantidad) cantidad.focus();
          }
        });
      });
    });
  </script>

</body>
</html>

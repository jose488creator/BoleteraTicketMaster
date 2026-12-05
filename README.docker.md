# BoleteraTicketMaster en Docker

Abre Docker Desktop con contenedores Linux. Ejecuta estos comandos en PowerShell desde la carpeta que contiene `pom.xml` y `compose.yaml`.

```powershell
if (-not (Test-Path -LiteralPath .env)) {
    "BOLETERA_DB_PASSWORD=$(New-Guid)" | Set-Content -LiteralPath .env -Encoding ascii
}
docker compose up --build -d
```

Abre el [catálogo de la boletera](http://localhost:18080/BoleteraTicketMaster/eventos). Si necesitas cambiar el puerto, agrega `BOLETERA_HTTP_PORT=8081` al archivo `.env`, vuelve a ejecutar Compose y abre el catálogo en el puerto 8081.

Maven compila el WAR con Java 17 y Tomcat 10.1 lo ejecuta en el contexto `/BoleteraTicketMaster`. MariaDB 10.11 importa el respaldo de `base_de_datos_actual` y agrega la columna para eliminar sedes durante la inicialización del volumen. El respaldo se lee desde el disco y los datos de trabajo se guardan en el volumen `datos_boletera`. Conserva el mismo `.env` mientras uses ese volumen.

Si quieres usar una copia de la base de NetBeans, exporta `bd_boletera` desde la base que usa NetBeans y guarda el SQL en `docker-data/`. Agrega estas dos líneas a `.env` y vuelve a ejecutar `docker compose up -d`.

```dotenv
BOLETERA_DB_SEED=./docker-data/bd_boletera.xampp.sql
BOLETERA_DB_VOLUME=boletera-ticketmaster_datos_xampp
```

La ruta debe apuntar a tu exportación y el volumen debe ser nuevo para que MariaDB la importe. Después de la importación, Docker y NetBeans guardan sus cambios por separado. La carpeta `docker-data/` queda fuera del repositorio y de la imagen.

| Comando | Uso |
| --- | --- |
| `docker compose ps` | Consultar el estado de ambos servicios |
| `docker compose logs -f app` | Ver el arranque y los mensajes de Tomcat |
| `docker compose up --build -d` | Compilar y aplicar cambios del proyecto |
| `docker compose down` | Detener los contenedores y conservar los datos |

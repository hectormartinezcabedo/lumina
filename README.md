# lúmina.

Marketplace de fotografía que conecta a clientes con fotógrafos. Está hecho con **HTML5, CSS3 y JavaScript ES6+ nativo**, sin frameworks, sin dependencias y sin paso de compilación.

- 🌐 **Web:** https://hectormartinezcabedo.github.io/lumina/
- 🎨 **Prototipo Figma:** [Plataforma de servicios fotográficos](https://www.figma.com/make/qaf9p64Zv2mtou6rcnZzZa/Plataforma-de-servicios-fotogr%C3%A1ficos?t=r8vfZv2nMLauAkSi-1)
- 📄 **Memoria técnica:** [docs/MEMORIA.md](docs/MEMORIA.md) · [PDF](docs/MEMORIA.pdf)

## Cómo verlo en local (Proyecto 3 · Hito 1)

Desde el Hito 1, los datos vienen de MySQL a través de una API REST y `mockData.js` ya no existe.

1. **Base de datos.** Con MySQL arrancado, ejecuta los dos scripts por orden (en MySQL Workbench: *File → Open SQL Script → ⚡*):
   ```bash
   mysql -u root -p < database/schema.sql
   mysql -u root -p < database/seed.sql
   ```
2. **API.**
   ```bash
   cd backend
   cp .env.example .env      # y escribe tu contraseña de MySQL en DB_PASSWORD
   npm install
   npm start                 # → http://localhost:3001
   ```
   Comprueba que responde abriendo http://localhost:3001/api/health.
3. **Web.** Abre `index.html` con **Live Server** (puerto 5500).

### Endpoints

| Método | Ruta | Respuesta |
|---|---|---|
| GET | `/api/ofertas` | Ofertas con fotógrafo, tipo de paquete y valoración media (200) |
| GET | `/api/ofertas?categoria=bodas` | Ofertas filtradas por tipo de paquete (200) |
| GET | `/api/ofertas/:id` | Oferta con paquete, fotógrafo y opiniones (200 · 404 si no existe · 400 si el id no es válido) |
| GET | `/api/paquetes` | Paquetes con el número de ofertas que los usan (200) |
| GET | `/api/health` | Estado de la API y de la conexión con MySQL |

Cualquier error de base de datos devuelve **500** con `{ "error": "..." }`.

### Modelo de datos (el del Proyecto 1)

`fotografo` 1:N `oferta` N:1 `paquete` · `usuario` 1:N `reserva` N:1 `oferta` · `reserva` 1:1 `opinion`.
`reserva` es la tabla intermedia de la relación M:N entre `usuario` y `oferta`.

## Demo rápida

1. `index.html` en móvil → menú hamburguesa.
2. Escribe «madrid» en el buscador → filtro en vivo · pulsa un chip de categoría.
3. `registro.html` → envía el formulario vacío para ver la validación.
4. `detalle.html` → completa el pago para ver el modal de confirmación.
5. Botón de luna → tema oscuro (se recuerda entre páginas).

## Estructura

```
*.html        14 páginas (app + login/registro + 404)
css/          variables.css (tokens + tema oscuro) · styles.css
js/           api.js · ui.js · validation.js · dashboard.js
backend/      API REST (Node.js + Express + mysql2)
database/     schema.sql · seed.sql
docs/         Memoria técnica
```

## Calidad

- ✅ HTML y CSS validados con el W3C Nu HTML Checker: 0 errores.
- ✅ Consola del navegador sin errores en las 14 páginas (escritorio y móvil).

## Publicar

```bash
gh auth login          # una vez
./publicar.sh          # crea el repo, hace push, activa Pages y crea el Kanban
```

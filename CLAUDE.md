# App Expertas Staff — guía para trabajar en este repo

Prototipo navegable de la App Expertas (Salevale) en Flutter web, con Kaizen 4.0 y datos ficticios. Sin backend, sin APIs, sin datos reales. Las decisiones vigentes del proyecto están en el doc `contexto-proyecto` del proyecto de Claude.

## Cómo trabajamos
- Liz (Gerente de UX) no programa: explicar cada cambio en lenguaje simple y decir cómo probarlo.
- Claude no puede compilar aquí (Flutter no se descarga en el ambiente): Liz corre `flutter pub get`, `flutter analyze` y `flutter run -d chrome` en su computadora.
- Si un diseño de Figma no es claro o falta un estado, preguntar; no inventar.
- Commits pequeños con mensajes en español. Cambios en una rama y pull request; Liz hace el merge.

## Estructura
```
lib/
  main.dart                 carga datos ficticios y arranca la app
  app/
    staff_app.dart          GetMaterialApp (rutas con # en la URL)
    routes/                 rutas y pantallas por ruta
    shell/                  panel + marco de celular (computadora) y barra + hoja (celular)
    staff/                  StaffController: versión, escenario, variables y sesión simulada
  kaizen/
    constants/              tokens (AppColors, AppTypography, AppSpacing, ...)
    icons/                  íconos Phosphor (fuente oficial en assets/fonts)
    components/             componentes; complejos en carpeta con _style y _examples
  data/                     DTOs y lectura de mock_data
  mock_data/                JSON con la estructura del API (status/msn/result) y reglas de escenarios
  features/<flujo>/presentation/  pantallas por flujo del Master
```

## Perfiles
Selector inicial (`lib/app/shell/selector_perfil.dart`): Tecnología y Productos ve todo el panel; Operación ve solo versión, escenarios guardados, datos para probar y "Volver a empezar" (sin ajuste a mano ni componentes). El perfil vive en memoria. Cada escenario de `reglas_accesos.json` dice en `perfiles` qué área lo ve. Operación (2-dic-2026): solo cambia de versión; no ve la lista de escenarios. Entra con el escenario `d-biometricos` (Experta que ya usa la app, con biométricos); login, Olvidé mi contraseña y bloqueo por intentos funcionan normal.

## Reglas de código
- Solo tokens de `lib/kaizen/constants`. Prohibido escribir a mano colores, tamaños, espaciados o fuentes en pantallas.
- Si un valor de Figma no tiene token, se reporta y se usa el token más cercano con un comentario.
- No agregar paquetes externos sin aprobación de Liz. Aprobados: `get` (y `phosphoricons_flutter`, todavía sin usar).
- El panel vive fuera del navegador de la app: no usar ahí Dropdown, Tooltip, SelectableText ni diálogos.
- Botones: `AppButton` con tipos Primary, Primary light, Border, Success, Critic y Ghost (el antiguo Link de Figma ahora es Button Type=Ghost); tamaños Small, Default y Large; estado Loading (Ghost no lo tiene). Ícono a la izquierda o a la derecha, nunca los dos.
- El Sheets de Figma ahora se llama Frame (tipos Home, Page y Sheet; fondo White o Gray). En código sigue como `AppSheets` y solo existe el tipo Sheet.
- Los componentes se leen de la librería publicada "🟦 Kaizen 4.0" (enlazada al Master 01).
- Íconos: Phosphor con `AppPhosphorIcons`; los propios de Salevale (face-id) con `AppSalevaleIcons` (PNG en assets/icons, se pintan del color del componente).
- Textos para las Expertas: los exactos de la tabla "Reglas y textos" del Master. Se dice "comisión", nunca "descuento por pronto pago".

## Master 01 · Onboarding y accesos
Figma: `tnt2Mbvkd0BSdt7LfJCzQh`. Construidos los flujos vigentes A (Primer acceso), D (Login y validaciones), E (Olvidé mi contraseña) y F (Cambio de dispositivo). Pendientes: B, C, H, I (pantallas sueltas o de referencia) y G (solo capturas).

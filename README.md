# App Expertas Staff

La app de las Expertas, con datos de ejemplo, para conocer sus flujos.

Prototipo navegable de la App Expertas de Salevale en Flutter web, con el design system Kaizen y datos ficticios por escenarios. No es código productivo: no tiene backend, ni APIs, ni datos reales.

Sirve para:

1. Que operación y coordinadores conozcan los flujos y sus variantes para guiar a las Expertas.
2. Que operación navegue las versiones futuras antes del lanzamiento.
3. Que QA compare cómo se planeó cada salida contra lo que se construyó.

La app productiva la construye front; este prototipo sigue sus convenciones para ser fiel a la app.

## Cómo correrlo

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

## Cómo se usa

Al abrir, se elige el área:

- **Tecnología y Productos:** ve todo (escenarios, ajuste a mano, datos para probar y componentes de Kaizen).
- **Operación:** ve la versión de la app y los escenarios guardados, sin las herramientas técnicas.

El área se puede cambiar desde el panel con el link "Cambiar".

- **En computadora:** a la izquierda está el panel; a la derecha, la app en un marco de celular.
- **En celular:** la app ocupa toda la pantalla. La barra azul de arriba dice qué versión y escenario estás viendo; tócala para abrir el panel.

El panel tiene tres pasos:

1. **Versión de la app.** Hoy solo existe la actual (v1.12.1).
2. **Escenario guardado.** Cada uno arranca un flujo con una Experta en cierta situación.
3. **Ajustar a mano.** Cambia una variable (cuenta, celular, envío del código, bloqueo). Las combinaciones que no existen no se pueden elegir.

Abajo están los **datos para probar** (celular, contraseña, código del SMS, número de Experta y fecha de nacimiento) y el botón **Volver a empezar**.

## Datos ficticios

- `lib/mock_data/experta_accesos.json`: la Experta de ejemplo, con la estructura del API (`status / msn / result`).
- `lib/mock_data/reglas_accesos.json`: variables, combinaciones que no existen y escenarios guardados. Si cambia una regla, se cambia aquí.

## Flujos construidos

Master 01 · Onboarding y accesos (flujos vigentes):

- A · Primer acceso
- D · Login y validaciones
- E · Olvidé mi contraseña
- F · Cambio de dispositivo

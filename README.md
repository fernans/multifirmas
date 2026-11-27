# Multifirmas

Adobe AIR kiosk application written in ActionScript 3 that loads a list of signature images from a PHP backend and displays them in a tiled grid with random placement and fade transitions. `config.xml` controls the server endpoints, display id, frame rate and the "jefes" (single large signature) mode; keyboard shortcuts allow clearing the screen, replaying the history and returning to direct mode.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed.

## Requirements / How to run

- ActionScript 3, Adobe Flash Professional CS6 (FLA authoring) and the Adobe AIR 3.4 runtime/SDK on Windows.
- Bundled third-party library: `greensock.swc` (GreenSock TweenNano).
- Edit `config.xml` to point `server` and `firmas` to a compatible PHP backend that returns a JSON array of signature filenames. The original private server IP was replaced with `XXX-XXX-XXX`; the included configuration uses `localhost`.
- Open `multifirmas.fla` and publish `multifirmas.swf`, or run the packaged `multifirmas.app/multifirmas.exe` (local config) / `multifirmas.app.remote/multifirmas.exe` (remote config) after re-signing: the original AIR signature, signing certificate and timestamp were redacted in both `META-INF/signatures.xml` files and Adobe Flash publish paths were anonymized inside `multifirmas.fla`.
- Keyboard controls: `Esc` closes the window, `Backspace` clears the screen, `R` replays the signature history, `D` returns to direct mode.
- The redundant `multifirmas.app.rar` backup was excluded because it embedded the original signing certificate. No single repository file exceeds 100 MB, so no Release assets are required.

## Disclaimer

The software is provided without any warranty of any kind; no liability is accepted for errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# Multifirmas (español)

Aplicación de quiosco para Adobe AIR escrita en ActionScript 3 que carga desde un backend PHP una lista de imágenes de firmas y las muestra en una cuadrícula con colocación aleatoria y transiciones de desvanecido. `config.xml` configura los endpoints del servidor, el identificador de pantalla, la tasa de fotogramas y el modo «jefes» (una sola firma a gran tamaño); los atajos de teclado permiten borrar la pantalla, repetir el historial y volver al modo directo.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas.

## Requisitos / Cómo ejecutar

- ActionScript 3, Adobe Flash Professional CS6 (edición del FLA) y el entorno/SDK de Adobe AIR 3.4 en Windows.
- Librería de terceros incluida: `greensock.swc` (GreenSock TweenNano).
- Edita `config.xml` para apuntar `server` y `firmas` a un backend PHP compatible que devuelva un array JSON con los nombres de archivo de las firmas. La IP privada original del servidor se sustituyó por `XXX-XXX-XXX`; la configuración incluida usa `localhost`.
- Abre `multifirmas.fla` y publica `multifirmas.swf`, o ejecuta la aplicación empaquetada `multifirmas.app/multifirmas.exe` (configuración local) / `multifirmas.app.remote/multifirmas.exe` (configuración remota) tras volver a firmarla: la firma, el certificado de firma y la marca de tiempo originales de AIR se anonimizaron en ambos archivos `META-INF/signatures.xml`, y las rutas de publicación de Adobe Flash se anonimizaron dentro de `multifirmas.fla`.
- Controles de teclado: `Esc` cierra la ventana, `Backspace` borra la pantalla, `R` repite el historial de firmas y `D` vuelve al modo directo.
- Se excluyó la copia redundante `multifirmas.app.rar` porque contenía el certificado de firma original. Ningún archivo del repositorio supera los 100 MB, por lo que no se necesitan archivos en Releases.

## Aviso

El software se ofrece sin ningún tipo de garantía; no se acepta responsabilidad alguna por errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

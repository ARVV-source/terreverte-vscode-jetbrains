# VS Code estilo JetBrains

Mi configuración de VS Code para que se vea y se use como un IDE de JetBrains (IntelliJ, PyCharm, WebStorm): tema, iconos, letra y atajos de teclado.

> Proyecto independiente, sin relación con JetBrains ni con Microsoft.

## Qué incluye

- **Tema** oscuro "Islands Dark" e **iconos** de JetBrains
- **Letra** JetBrains Mono
- **Atajos** de IntelliJ IDEA
- **Guardado automático**, como en JetBrains
- **Acomodo** como la interfaz nueva de JetBrains: iconos en una tira a la izquierda, terminal abajo, ruta del archivo arriba del código, pestañas compactas en una sola fila (máximo 10) y archivos que se abren con doble clic
- **Python y Java** listos para programar (opcional)

### Lo que no se puede igualar

- La barra de arriba de JetBrains con el botón de **Run** y el selector de rama. En VS Code la rama aparece abajo a la izquierda.
- La vista **Estructura** (funciones del archivo). Para tenerla aparte, arrastra la vista **Outline** del explorador a la tira de la izquierda.

## Instalarlo en Linux

Necesitas [VS Code](https://code.visualstudio.com/), `git`, `curl` y `unzip`.

```bash
git clone https://github.com/ARVV-source/vscode-jetbrains.git
cd vscode-jetbrains
./install.sh
```

Si no quieres Python ni Java, usa `./install.sh --basico`.

Al terminar, cierra y vuelve a abrir VS Code. Si ya tenías ajustes, el instalador **los reemplaza**, pero antes guarda una copia junto al original (`settings.json.respaldo-FECHA`).

## Instalarlo en Windows o Mac (a mano)

1. **Descarga este repo:** botón verde **Code** → **Download ZIP**, y descomprímelo.
2. **Instala las extensiones.** Abre una terminal y pega:

   ```
   code --install-extension k--kato.intellij-idea-keybindings
   code --install-extension eenaree.webstorm-new-dark
   code --install-extension chadalen.vscode-jetbrains-icon-theme
   ```

   Opcional, para Python y Java:

   ```
   code --install-extension ms-python.python
   code --install-extension vscjava.vscode-java-pack
   ```

   En Mac, si no existe el comando `code`: abre VS Code, presiona `Cmd+Shift+P` y elige **Shell Command: Install 'code' command in PATH**.
3. **Instala la letra:** descárgala de [jetbrains.com/mono](https://www.jetbrains.com/lp/mono/), descomprime, selecciona los archivos `.ttf` y ábrelos para instalarlos.
4. **Copia los ajustes:** en VS Code abre la paleta de comandos (`F1`; en Mac, `Cmd+Shift+A`) y elige **Preferences: Open User Settings (JSON)**. Guarda una copia de lo que tengas y pega el contenido de [`settings.json`](settings.json).
5. Cierra y vuelve a abrir VS Code.

## Atajos

Son los de Windows y Linux. En Mac cambian: la extensión usa los de IntelliJ para Mac.

### Si solo te aprendes cinco

| Atajo | Qué hace |
|---|---|
| `Shift` `Shift` | Buscar un archivo |
| `Ctrl+Shift+A` | Buscar cualquier acción o comando |
| `Alt+Enter` | Arreglo rápido (importar, corregir el error, etc.) |
| `Shift+F6` | Renombrar en todo el proyecto |
| `Ctrl+B` | Ir a donde está definido |

### Editar

| Atajo | Qué hace |
|---|---|
| `Ctrl+D` | Duplicar la línea o la selección |
| `Ctrl+Y` | **Borrar** la línea |
| `Ctrl+Shift+Z` | Rehacer |
| `Ctrl+/` | Comentar la línea |
| `Ctrl+Shift+/` | Comentar un bloque |
| `Ctrl+W` / `Ctrl+Shift+W` | Ampliar / reducir la selección |
| `Alt+J` | Seleccionar la siguiente palabra igual |
| `Ctrl+Alt+L` | Dar formato al código |
| `Ctrl+Alt+O` | Ordenar los imports |

### Buscar y moverse

| Atajo | Qué hace |
|---|---|
| `Ctrl+R` | Reemplazar en el archivo |
| `Ctrl+Shift+F` | Buscar en todo el proyecto |
| `Ctrl+Shift+R` | Reemplazar en todo el proyecto |
| `Ctrl+N` | Buscar una clase o función |
| `Ctrl+E` | Archivos recientes |
| `Ctrl+G` | Ir a una línea |
| `Ctrl+F12` | Ver las funciones del archivo |
| `Alt+F7` | Ver dónde se usa |
| `Ctrl+Alt+B` | Ir a la implementación |
| `Ctrl+Alt+←` / `Ctrl+Alt+→` | Regresar / avanzar a donde estabas |
| `Alt+←` / `Alt+→` | Pestaña anterior / siguiente |
| `Ctrl+Q` | Ver la documentación |
| `F2` | Ir al siguiente error |

### Paneles

| Atajo | Qué hace |
|---|---|
| `Alt+1` | Archivos del proyecto |
| `Alt+5` | Depurador |
| `Alt+9` | Git |
| `Alt+0` | Problemas |
| `Alt+F12` | Terminal |
| `Ctrl+Alt+S` | Ajustes |
| `Ctrl+F4` | Cerrar la pestaña |

### Depurar

| Atajo | Qué hace |
|---|---|
| `Ctrl+F8` | Poner o quitar un punto de interrupción |
| `Shift+F9` | Iniciar con depurador |
| `F8` | Siguiente línea |
| `F7` | Entrar a la función |
| `F9` | Continuar |
| `Ctrl+F2` | Detener |

## Ojo si vienes de VS Code

- `Ctrl+Y` ya no rehace: **borra la línea**.
- `Ctrl+W` ya no cierra la pestaña: amplía la selección. Para cerrar usa `Ctrl+F4`.
- Los archivos **se guardan solos** un segundo después de que dejas de escribir.

## Problemas comunes

- **Un atajo no hace nada.** Puede que tu escritorio lo use antes. En KDE pasa con `Ctrl+F12` y `Ctrl+F4`; quítalos en *Preferencias del sistema → Atajos de teclado*.
- **La letra se ve igual que antes.** Cierra VS Code por completo y ábrelo otra vez.
- **No se ve el menú (Archivo, Editar...).** Está en el botón ☰ de arriba a la izquierda.

## Cambiarlo a tu gusto

- **Otro tema:** `F1` → **Preferences: Color Theme**. La extensión trae también versiones claras y Darcula.
- **Tamaño de letra:** cambia `editor.fontSize` en los ajustes.
- **Apagar el guardado automático:** pon `"files.autoSave": "off"`.

## Quitarlo

1. Desinstala las extensiones desde el panel de extensiones.
2. Restaura tu copia `settings.json.respaldo-FECHA`, o borra `settings.json` para volver a lo de fábrica. En Linux está en `~/.config/Code/User/`.

## Créditos

- Atajos: [IntelliJ IDEA Keybindings](https://github.com/kasecato/vscode-intellij-idea-keybindings)
- Tema: [WebStorm New UI Theme](https://github.com/eenaree/webstorm-new-ui-theme)
- Iconos: [JetBrains Icon Theme](https://github.com/cadamsdev/vscode-jetbrains-icon-theme)
- Letra: [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono)

## Licencia

[GPL-3.0-or-later](LICENSE). Las extensiones y la letra tienen sus propias licencias.

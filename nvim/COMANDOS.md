# Guía de comandos de mi Neovim

Esta guía cubre los atajos definidos en `init.lua`, los comandos de sus plugins y las operaciones básicas para usarlos. `,` es la tecla **líder**: `,gd` significa presionar coma, `g` y `d`, en ese orden. Salvo donde se indica, los atajos funcionan en modo normal (`Esc`). Al presionar `,` y esperar un momento, **which-key** muestra los atajos disponibles.

## Git y visor de diffs

Abre Neovim dentro de un repositorio Git para usar Diffview.

| Atajo | Acción |
| --- | --- |
| `,gd` | Abrir el diff de los cambios actuales contra el índice de Git. |
| `,gD` | Cerrar Diffview. |
| `,gh` | Ver el historial del archivo actual. |
| `,gH` | Ver el historial del repositorio. |

Comandos de Diffview:

| Comando | Acción |
| --- | --- |
| `:DiffviewOpen` | Ver cambios actuales. |
| `:DiffviewOpen HEAD~2` | Comparar con una revisión anterior. |
| `:DiffviewOpen origin/main...HEAD` | Comparar la rama actual con `origin/main`. |
| `:DiffviewClose` | Cerrar la vista actual. |
| `:DiffviewFileHistory %` | Historial del archivo actual. |
| `:DiffviewFileHistory` | Historial del repositorio. |
| `:DiffviewToggleFiles` | Mostrar u ocultar el panel de archivos. |
| `:DiffviewFocusFiles` | Llevar el cursor al panel. |
| `:DiffviewRefresh` | Actualizar la lista de cambios. |

Dentro de Diffview: `Tab`/`Shift-Tab` cambian de archivo; `Enter` abre el archivo seleccionado; `g?` muestra la ayuda del panel; `,e` enfoca el panel y `,b` lo muestra u oculta. En el panel de archivos, `s` o `-` prepara o quita un archivo del índice; `S` prepara todos y `U` quita todos. `X` **restaura** el archivo seleccionado y puede descartar cambios. Los atajos `,e` y `,b` de Diffview son locales a esa vista; fuera de ella conservan sus funciones de búsqueda.

Para inspeccionar un hunk con Gitsigns, usa `:Gitsigns preview_hunk` o `:Gitsigns preview_hunk_inline`; `:Gitsigns blame_line` muestra su autoría. `:Gitsigns stage_hunk` prepara el hunk y `:Gitsigns reset_hunk` lo descarta. Las marcas de cambios aparecen automáticamente junto al número de línea; no hay atajos de Gitsigns personalizados.

### Conflictos de Git

| Atajo | Acción |
| --- | --- |
| `,co` / `:GitConflictChooseOurs` | Elegir nuestra versión. |
| `,ct` / `:GitConflictChooseTheirs` | Elegir la versión entrante. |
| `,cb` / `:GitConflictChooseBoth` | Conservar ambas versiones. |
| `,c0` / `:GitConflictChooseNone` | Quitar ambas versiones. |
| `]x` / `:GitConflictNextConflict` | Siguiente conflicto. |
| `[x` / `:GitConflictPrevConflict` | Conflicto anterior. |

`:GitConflictListQf` lleva los conflictos a la lista quickfix. Dentro de la vista de merge de Diffview hay atajos propios; `g?` muestra los aplicables a ese panel.

## Buscar y moverse

| Atajo | Acción |
| --- | --- |
| `,e` | Buscar archivos, incluso `.log` ignorados por Git. |
| `,fl` | Buscar solo archivos `.log`. |
| `,sl` | Buscar texto en archivos `.log`. |
| `,f` | Buscar texto en el buffer actual. |
| `,r` | Buscar texto en el proyecto. |
| `,b` | Elegir entre buffers abiertos. |
| `,h` | Abrir archivos recientes. |
| `,g` | Buscar etiquetas del buffer actual. |
| `,G` | Buscar etiquetas del proyecto. |
| `,lg` | Buscar símbolos del documento con el LSP. |
| `,lG` | Buscar símbolos del workspace con el LSP. |
| `F3` | Mostrar u ocultar Neo-tree. |
| `s` | Saltar a un lugar visible con Flash; también en modo visual y de operador. |
| `S` | Seleccionar un nodo de Tree-sitter con Flash. |
| `r` | Flash remoto, solo mientras espera un movimiento de operador. |
| `//` | Quitar el resaltado de la búsqueda. |

En Neo-tree: `l` o `Enter` abre, `h` sube un nivel y `T` abre en otra pestaña. Los `.log` ignorados también se muestran. `:Neotree toggle` abre o cierra el árbol; `:FzfLua` da acceso a más buscadores.

## Pestañas y edición

| Atajo | Acción |
| --- | --- |
| `tt` | Abrir pestaña nueva. |
| `Alt-→` / `Alt-←` | Pestaña siguiente / anterior; también en modo inserción. |
| `,cf` | Formatear el buffer; Python usa Ruff. |
| `,b` en un archivo Python | Insertar `import ipdb; ipdb.set_trace()` sobre la línea actual. |

En Python, `,b` inserta un breakpoint de IPDB; en otros archivos, abre el selector de buffers. El formateo es manual: guardar no ejecuta Conform. Al guardar un `.py`, se quitan los espacios al final de las líneas.

**Surround** está activo con sus atajos estándar: `ys{movimiento}{carácter}` agrega un delimitador (`ysiw"` rodea la palabra con comillas), `ds{carácter}` lo elimina (`ds"`) y `cs{anterior}{nuevo}` lo cambia (`cs'"`). `:h nvim-surround` muestra más ejemplos.

Comandos básicos de Neovim: `:w` guarda, `:q` cierra, `:wq` guarda y cierra, `:e ruta` abre un archivo, `:tabnew` abre una pestaña, `:split` divide horizontalmente, `:vsplit` divide verticalmente y `Ctrl-w` seguido de `h/j/k/l` cambia de ventana. `u` deshace y `Ctrl-r` rehace.

## LSP y diagnósticos

Los siguientes atajos de LSP aparecen al conectarse un servidor al buffer:

| Atajo | Acción |
| --- | --- |
| `gd` / `gD` | Ir a definición / declaración. |
| `gr` / `gi` | Buscar referencias / implementación. |
| `K` | Mostrar documentación del símbolo. |
| `Ctrl-k` | Mostrar firma de función. |
| `,rn` | Renombrar símbolo. |
| `,ca` | Aplicar una acción de código; también en modo visual. |
| `[d` / `]d` | Diagnóstico anterior / siguiente. |
| `,ld` | Detalles del diagnóstico bajo el cursor; funciona también sin LSP. |
| `,xx` | Diagnósticos de todo el proyecto en Trouble. |
| `,xX` | Diagnósticos del buffer actual en Trouble. |
| `,cs` | Símbolos del documento en Trouble. |

La línea de estado muestra el diagnóstico más importante de la línea actual. Están configurados `lua_ls`, `basedpyright`, `ruff` y `gopls`. `:LspInfo` muestra los clientes conectados, `:LspRestart` los reinicia y `:Trouble` abre los paneles de diagnósticos y símbolos. Ruff revisa al guardar; la organización automática de imports está desactivada.

## Autocompletado y Copilot

En modo inserción, Blink muestra sugerencias de LSP, rutas, snippets y texto del buffer:

| Tecla | Acción |
| --- | --- |
| `Enter` | Aceptar sugerencia seleccionada. |
| `Tab` / `Shift-Tab` | Sugerencia siguiente / anterior. |
| `Ctrl-Espacio` | Abrir completado o mostrar/ocultar su documentación. |

Si Copilot muestra una sugerencia en línea: `Alt-l` la acepta, `Alt-]` y `Alt-[` recorren alternativas y `Ctrl-]` la descarta. `:Copilot` abre los comandos del plugin. La abreviatura `:chat` se expande a `:CopilotChat`, pero **CopilotChat no figura entre los plugins instalados en esta configuración**, así que ese comando no estará disponible salvo que se instale por separado.

## Python, pruebas y depuración

| Atajo o comando | Acción |
| --- | --- |
| `,vs` / `:VenvSelect` | Elegir entorno virtual de Python. |
| `:PythonInstallDjangoStubs` | Instalar `django-stubs` y `django-stubs-ext` en el entorno elegido. |
| `,tn` | Ejecutar la prueba más cercana. |
| `,tf` | Ejecutar las pruebas del archivo. |
| `,ts` | Mostrar u ocultar el resumen de pruebas. |
| `,to` | Ver salida de la prueba. |
| `,tq` | Detener la prueba. |
| `,or` / `:OverseerRun` | Elegir y ejecutar una tarea del proyecto. |
| `,ot` / `:OverseerToggle` | Mostrar u ocultar la lista de tareas. |
| `:OverseerShell` | Ejecutar un comando de shell como tarea. |

Neotest está configurado para Python y Go. Usa el Python del entorno virtual del proyecto cuando lo encuentra; para las pruebas de Python necesitas el ejecutor de pruebas instalado en ese entorno.

| Atajo | Depurador DAP |
| --- | --- |
| `,db` | Poner o quitar breakpoint. |
| `,dc` | Iniciar o continuar. |
| `,do` | Pasar sobre la línea. |
| `,di` | Entrar en una función. |
| `,dO` | Salir de la función. |
| `,dh` | Inspeccionar variable. |
| `,dr` | Mostrar u ocultar REPL. |
| `,dq` | Terminar la sesión. |
| `,dt` | Depurar una prueba Python. |
| `,dT` | Depurar la prueba Go más cercana. |

Python usa `debugpy` y Go usa Delve. Mason instala ambas herramientas.

## TODO, apariencia y mantenimiento

| Atajo o comando | Acción |
| --- | --- |
| `F2` / `:TodoFzfLua` | Buscar comentarios TODO. |
| `:TodoQuickFix` / `:TodoLocList` | Enviar los TODO a quickfix / lista local. |
| `:TodoTrouble` | Mostrar TODO en Trouble. |
| `:colorscheme gruvbox` | Usar Gruvbox. |
| `:colorscheme vim-monokai-tasty` | Usar el tema Monokai de la configuración Fisa-vim-config. |
| `:colorscheme tokyonight-night` | Usar Tokyo Night. También `tokyonight-moon`, `tokyonight-storm` y `tokyonight-day`. |
| `:colorscheme sifon-dark` | Usar el tema personalizado oscuro. También `sifon-blackout`, `sifon-nocturne` y `sifon-phosphor`. |
| `:ReloadConfig` | Recargar `init.lua`. |
| `:Lazy` | Abrir el gestor de plugins. |
| `:Mason` | Ver herramientas instaladas de LSP y depuración. |
| `:TSUpdate` | Actualizar parsers de Tree-sitter. |
| `:W` | Guardar el archivo usando `sudo tee`; puede pedir contraseña. |

El tema elegido se recuerda en `.current_theme`. `:Lushify` y `:LushImport` están disponibles para crear temas con Lush. Gutentags genera etiquetas de código automáticamente si tienes `ctags`. Markdown tiene renderizado visual, los colores CSS se resaltan, las etiquetas HTML se cierran automáticamente y los `.log` tienen colores para niveles y códigos HTTP.

Para inspeccionar un atajo concreto: `:verbose nmap ,gd` (normal), `:verbose imap <Tab>` (inserción) o `:map` (todos los modos). Para ver los comandos Ex disponibles en tu sesión, escribe `:` y presiona `Tab`. `:help nombre` abre la ayuda de Neovim o del plugin correspondiente.

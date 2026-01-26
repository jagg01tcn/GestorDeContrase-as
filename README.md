# [nombre_proyecto]

## Descripción

[descripcion_corta]

Este repositorio contiene un script en Bash que implementa un **gestor de contraseñas local cifrado**, orientado a entornos Linux. El proyecto demuestra el uso de **cifrado simétrico con GPG**, control de acceso mediante hash SHA-512 y automatización de operaciones sensibles desde línea de comandos.

Está pensado como ejercicio práctico de scripting aplicado a **seguridad defensiva**, gestión básica de secretos y protección de información sensible en sistemas Unix-like.

---

## Estructura del repositorio

- `password_manager.sh` — Script principal del gestor de contraseñas.
- `registro.log` — Archivo de registro cifrado (se genera automáticamente).
- `pass.txt` — Archivo temporal en texto plano (solo existe durante ejecución).

---

## Scripts incluidos

### `password_manager.sh`

#### Propósito

Script interactivo en Bash que permite **crear, consultar y eliminar credenciales** almacenadas localmente, asegurando que los datos sensibles permanezcan cifrados en reposo.

#### Qué hace

- Inicializa un registro cifrado si no existe.
- Solicita una contraseña maestra al usuario.
- Valida la contraseña mediante hash SHA-512.
- Descifra temporalmente el contenido para operar sobre él.
- Cifra de nuevo la información usando **GPG simétrico**.
- Almacena el contenido cifrado en Base64 dentro de un archivo de registro con control de fechas.

#### Problema que resuelve

- Evita almacenar contraseñas en texto plano de forma persistente.
- Centraliza credenciales sin depender de servicios externos.
- Reduce la exposición accidental de secretos en sistemas locales.
- Automatiza tareas de cifrado/descifrado desde Bash.

#### Casos de uso

- Laboratorios de ciberseguridad.
- Entornos de aprendizaje de hardening básico.
- Demostración de manejo de secretos en scripts.
- Sistemas aislados o sin conexión a gestores externos.
- Pruebas de automatización defensiva en Linux.

---

## Flujo de funcionamiento

1. El script verifica si existe `registro.log`.
2. Si no existe:
   - Solicita una contraseña maestra.
   - Genera su hash SHA-512.
   - Crea un archivo cifrado con GPG.
3. Si existe:
   - Descifra el último registro válido.
   - Permite operar sobre las credenciales.
4. Tras cualquier modificación:
   - Se vuelve a cifrar el archivo.
   - Se elimina cualquier rastro en texto plano.

---

## Funcionalidades disponibles

- **Crear nueva entrada**
  - Servicio
  - URL/IP
  - Usuario
  - Contraseña

- **Consultar entradas**
  - Búsqueda por cualquier campo usando `grep`.

- **Eliminar entradas**
  - Eliminación basada en coincidencias del registro.

- **Protección ante interrupciones**
  - Manejo de `Ctrl+C` para salida controlada.

---

## Ejecución

### Requisitos

[requisitos]

- Sistema Linux
- Bash
- `gpg`
- `base64`
- `awk`, `sed`, `grep`
- Permisos de ejecución

### Pasos básicos

```bash
chmod +x password_manager.sh
./password_manager.sh

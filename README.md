# Gestor de Credenciales en Bash

## Descripción

Script en Bash para la gestión local de credenciales mediante un menú interactivo. Permite crear, consultar y eliminar registros, manteniendo la información cifrada en disco mediante `gpg` y codificación Base64. Cada versión cifrada queda almacenada con su fecha en un archivo de historial.

Los datos solo permanecen en texto plano durante la sesión activa.

## Requisitos

- Sistema operativo: Linux o macOS.
- Intérprete: Bash 4.x o superior.
- Dependencias del sistema:
  - gpg
  - base64
  - awk
  - sed
  - grep
  - sha512sum
  - cut
  - date

Permisos de ejecución sobre el archivo del script.

## Instalación

1. Copiar el script en un directorio local.
2. Asignar permisos de ejecución:

   ```bash
   chmod +x gestor.sh



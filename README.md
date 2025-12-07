# GestorDeContrase-as

# Lista de scripts
| Archivo | Qué hace | Problema que resuelve | Casos de uso |
|---|---|---|---|
| `password_manager.sh` | Gestor de contraseñas cifrado con historial | Evita almacenar credenciales en texto plano y permite recuperar o modificar entradas de forma controlada | Gestión local de contraseñas para pruebas, entornos de laboratorio o demostraciones de ciberseguridad |

# Descripción detallada del script

### `password_manager.sh`
- **Función**: Gestiona un archivo de contraseñas cifrado (`pass.txt.gpg`) con historial en `registro.log`. Permite añadir, consultar y eliminar entradas mediante un menú interactivo.
- **Problema que resuelve**: Evita almacenamiento en claro de credenciales y mantiene un historial seguro con cifrado GPG.
- **Requisitos**: 
  - `bash` >= 4
  - `gpg`
  - `base64`
  - `sha512sum`
- **Parámetros**: No requiere argumentos externos; se ejecuta interactivamente.
- **Permisos necesarios**: Usuario normal; algunas operaciones requieren permisos de lectura/escritura en el directorio de ejecución.
- **Salida / logs**: 
  - `pass.txt` temporal durante operaciones.
  - `registro.log` contiene versiones cifradas de las contraseñas.
- **Situaciones de uso / ejemplos de ejecución**:
```bash
# Ejecutar el gestor
chmod +x scripts/password_manager.sh
./scripts/password_manager.sh

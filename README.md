# I2BTech DevOps Challenge

Repositorio correspondiente al desafío técnico DevOps.

## Credenciales Basic Auth

Usuario:
admin

Contraseña:
admin123

## Generar archivo .htpasswd

Instalar utilidad:

```bash
sudo apt install apache2-utils
```

Generar archivo:

```bash
htpasswd -bc helm/basicservice/files/.htpasswd admin admin123
```

## Generar certificados self-signed

```bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
-keyout helm/basicservice/files/key.pem \
-out helm/basicservice/files/cert.pem
```
# Cómo poner en marcha tu tracker de apuestas

Dos partes: crear la base de datos gratis (Supabase) y publicar la web gratis (GitHub Pages). En total, unos 15 minutos, una sola vez.

## 1. Crear la base de datos (Supabase)

1. Ve a https://supabase.com y crea una cuenta gratis (puedes usar tu cuenta de Google/GitHub).
2. Crea un proyecto nuevo. Ponle un nombre, ej. "apuestas", y una contraseña de base de datos (guárdala, no la necesitarás para la app, pero por si acaso).
3. Espera 1-2 minutos a que el proyecto se cree.
4. Ve al menú lateral → **SQL Editor** → **New query**.
5. Abre el archivo `supabase-setup.sql` que te he dado, copia todo su contenido, pégalo ahí y pulsa **Run**. Esto crea las dos tablas (`bets` y `movimientos`).
6. Ve a **Project Settings** (icono de engranaje) → **API**.
7. Copia dos valores:
   - **Project URL** (algo como `https://abcdefgh.supabase.co`)
   - **anon public key** (una clave larga)

## 2. Configurar la app

1. Abre el archivo `config.js`.
2. Sustituye `TU-PROYECTO` y `TU-CLAVE-ANON-AQUI` por los dos valores que copiaste.
3. Guarda el archivo.

## 3. Publicarla gratis (GitHub Pages)

1. Crea una cuenta en https://github.com si no tienes.
2. Crea un repositorio nuevo, por ejemplo `mis-apuestas` (puede ser privado o público, da igual).
3. Sube todos los archivos de esta carpeta (`index.html`, `config.js`, `manifest.json`, `sw.js`, `icon-192.png`, `icon-512.png`) al repositorio. Puedes arrastrarlos directamente desde la web de GitHub ("Add file" → "Upload files").
4. Ve a **Settings** del repositorio → **Pages**.
5. En "Source", elige la rama `main` y la carpeta `/ (root)`. Guarda.
6. Espera 1-2 minutos. GitHub te dará una URL tipo `https://tu-usuario.github.io/mis-apuestas/`.

## 4. Instalarla en el móvil

1. Abre esa URL en el navegador del móvil (Chrome en Android, Safari en iPhone).
2. Android (Chrome): menú (⋮) → "Añadir a pantalla de inicio".
3. iPhone (Safari): botón compartir → "Añadir a pantalla de inicio".
4. Te aparecerá el icono de la app y se abrirá a pantalla completa, como una app normal.

## Notas importantes

- **Privacidad**: la clave "anon" no es secreta al 100% — cualquiera con la URL de tu web y esa clave podría leer o escribir en tus tablas, porque están configuradas para acceso abierto (es lo más simple para un proyecto personal de una sola persona). No compartas el enlace de tu app públicamente. Si algún día quieres cerrarlo con usuario y contraseña, se puede añadir después con Supabase Auth.
- **Pausa por inactividad**: si el proyecto de Supabase pasa 7 días sin usarse, se pausa solo. Entras en supabase.com, pulsas "Restore/Resume" y en un minuto vuelve a funcionar. No pierdes datos.
- **Coste**: 0 € mientras no superes 500 MB de base de datos — para apuntar apuestas a mano, eso son décadas de uso.

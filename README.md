# Práctica 1: Galería de Componentes Flutter

**Nombre completo:** Diego Eduardo Jaimez Flores 
**Matrícula:** I20223tn021
**Fecha:** 29 de octubre de 2025

---

## Descripción del Proyecto

Esta es una **Galería de Componentes Personalizados en Flutter** que implementa **8 widgets reutilizables** con múltiples variantes visuales, siguiendo los principios de **Material Design 3** y buenas prácticas de desarrollo modular.

La aplicación muestra cada componente en una lista desplazable, con ejemplos interactivos que demuestran su funcionalidad y estilos. Todos los componentes están ubicados en la carpeta `widgets/` y se usan en `screens/gallery_screen.dart`.

---

## Componentes Implementados

| # | Componente        | Variantes Implementadas                   | Descripción |
|---|-------------------|-------------------------------------------|-----------|
| 1 | `CustomButton`    | `Primary`, `Secondary`, `Outlined`        | Botones personalizados con diferentes estilos de fondo, borde y elevación |
| 2 | `CustomCard`      | `Elevated`, `Outlined`, `Filled`          | Tarjetas contenedoras con sombra, borde o fondo sólido |
| 3 | `CustomAvatar`    | `Circular`, `Rounded`, `Square`           | Avatares con imagen o iniciales en diferentes formas |
| 4 | `CustomBadge`     | `Info`, `Success`, `Warning`, `Error`     | Etiquetas pequeñas para estados o notificaciones |
| 5 | `CustomChip`      | `Default`, `Outlined`, `Colored`          | Chips para filtros o selección con opción de eliminar |
| 6 | `CustomAlert`     | `Info`, `Success`, `Warning`, `Error`     | Alertas informativas con icono y botón de cerrar |
| 7 | `CustomInput`     | `Standard`, `Outlined`, `Filled`          | Campos de texto con estilos de borde y relleno |
| 8 | `CustomProgress`  | `Linear`, `Circular`, `Custom`            | Indicadores de progreso (determinado e indeterminado) |

---

## Estructura del Proyecto

lib/
├── main.dart
├── screens/
│   └── gallery_screen.dart
└── widgets/
    ├── custom_button.dart
    ├── custom_card.dart
    ├── custom_avatar.dart
    ├── custom_badge.dart
    ├── custom_chip.dart
    ├── custom_alert.dart
    ├── custom_input.dart
    └── custom_progress.dart


    
---

## Capturas de Pantalla

| # | Descripción |
|---|-------------|
| 1 | **Pantalla principal con todos los componentes** |
| 2 | **Variantes de `CustomButton`** |
| 3 | **Ejemplos de `CustomCard` y `CustomAvatar`** |
| 4 | **Badges y Chips en acción** |
| 5 | **Alertas y campos de entrada personalizados** |

> **Nota:** Las capturas deben estar en la carpeta `/screenshots/` del repositorio.


> **Asegúrate de crear la carpeta `screenshots/` y agregar las imágenes reales con estos nombres.**

---

## Instrucciones para Ejecutar el Proyecto

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com/tu-usuario/galeria-componentes-flutter.git
   cd galeria-componentes-flutter
   ```

2. **Instala las dependencias:**
    ```bash
    flutter pub get
    ```

3. **Ejecuta la aplicación:**

    ```bash
    flutter run
    ```

**Versión de Flutter Utilizada**

Flutter 3.24.0
Dart 3.5.0 • DevTools 2.37.0

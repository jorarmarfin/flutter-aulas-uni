# Aulas UNI - Sistema de Búsqueda de Aulas

Aplicación Flutter para buscar y visualizar información de aulas universitarias.

## 📱 Características

- **Búsqueda en tiempo real**: Busca aulas por código, nombre o sector
- **Interfaz optimizada para tablet**: Diseño espacioso y fácil de usar
- **Lectura de datos local**: Los datos se cargan desde un archivo JSON local
- **Gestión de estado con Riverpod**: Estado reactivo y eficiente
- **Tema personalizado**: Colores institucionales de la universidad

## 🎨 Colores del Tema

- **Vino UNI**: `#7A1810` - Color principal
- **Vino Claro**: `#B33C3C` - Color secundario
- **Botón**: `#8B1C13` - Color de botones
- **Texto**: `#333333` - Color de texto
- **Fondo**: `#FFFFFF` - Fondo blanco
- **Claro**: `#F5F0EC` - Fondo secundario

## 📂 Estructura del Proyecto

```
lib/
├── config/
│   └── theme.dart          # Configuración de colores y tema
├── models/
│   └── aula.dart           # Modelo de datos de Aula
├── providers/
│   └── aulas_provider.dart # Providers de Riverpod
├── screens/
│   └── aulas_screen.dart   # Pantalla principal de búsqueda
└── main.dart               # Punto de entrada de la app

assets/
└── data/
    └── aulas.json          # Datos de las aulas
```

## 🚀 Ejecutar la Aplicación

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Ejecutar en modo release
flutter run --release
```

## 📝 Formato de Datos

El archivo `aulas.json` contiene un array de aulas con la siguiente estructura:

```json
{
  "aulas": [
    {
      "codigo": "A-101",
      "nombre": "Laboratorio de Física I",
      "sector": "Sector A",
      "aula": "C1-278",
      "sede": "Lima",
    }
  ]
}
```

## 🔧 Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo
- **Riverpod**: Gestión de estado
- **Material Design 3**: Diseño de interfaz

## 📱 Funcionalidades Implementadas

### Búsqueda
- Búsqueda instantánea mientras escribes
- Filtrado por código, nombre o sector
- Botón para limpiar búsqueda
- Contador de resultados

### Visualización
- Cards con diseño atractivo y gradiente
- Iconos descriptivos para cada elemento
- Información de capacidad visible
- Diseño responsive para tablets

### Estados
- Loading state mientras cargan los datos
- Estado vacío cuando no hay resultados
- Manejo de errores con mensajes descriptivos


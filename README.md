# Yes No App - Estado con Provider y Consumo de API con Dio

Aplicación desarrollada en Flutter que implementa gestión de estado reactiva mediante **Provider** y consumo de servicios externos HTTP utilizando **Dio** contra la API pública [yesno.wtf](https://yesno.wtf/api).

## Funcionamiento de la Arquitectura

1. **Interacción Pantalla ↔ Provider (`ChangeNotifier`):**
   - `ChatProvider` centraliza el estado de la aplicación (`messageList` y el control del scroll).
   - La interfaz (`ChatScreen`) utiliza `context.watch<ChatProvider>()` para escuchar cambios en el estado y redibujarse automáticamente cada vez que el provider emite `notifyListeners()`.

2. **Consumo de API Externa con Dio:**
   - Al detectar una pregunta terminada en `?`, el provider solicita una respuesta mediante `Dio` a `https://yesno.wtf/api`.
   - El modelo `YesNoModel` transforma la respuesta JSON en una entidad `Message` limpia para renderizar la respuesta (`Sí`, `No`, `Quizás`) junto con su GIF animado.
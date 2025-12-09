# Informática II - Trabajo Práctico: Periféricos Parte 2
**Control de E/S y Comunicación Serial Bidireccional (Arduino + Processing)**

## Descripción del Proyecto
Este proyecto implementa una interfaz gráfica de control (HMI) utilizando el entorno de desarrollo Processing para interactuar con una placa Arduino. El sistema establece una comunicación serial bidireccional que permite:
1.  **Monitoreo (Arduino a PC):** Visualizar en tiempo real el estado físico de los pulsadores y los LEDs conectados a la placa Arduino.
2.  **Control (PC a Arduino):** Modificar el estado de las salidas (LEDs) mediante la interacción del usuario (clics) en la interfaz gráfica.
3.  **Sincronización:** El estado de los componentes se mantiene consistente tanto si se acciona desde el hardware físico como desde el software.

## Requisitos del Sistema

### Hardware
* 1 Placa Arduino (Uno, Nano o similar).
* 2 LEDs (diferentes colores recomendados).
* 2 Resistencias de 220Ω o 330Ω (para los LEDs).
* 2 Pulsadores (Push buttons).
* Cable USB para comunicación serial.
* Protoboard y cables de conexión (jumpers).

### Software
* **Arduino IDE:** Para compilar y cargar el firmware en la placa.
* **Processing IDE:** Para ejecutar la interfaz gráfica de usuario.

## Configuración del Hardware (Pinout)

El firmware asume la siguiente configuración de pines. Los pulsadores utilizan las resistencias pull-up internas del microcontrolador.

| Componente | Pin Arduino | Configuración |
| :--- | :--- | :--- |
| **Pulsador 1** | Pin 2 | Entrada (INPUT_PULLUP) |
| **Pulsador 2** | Pin 3 | Entrada (INPUT_PULLUP) |
| **LED 1** | Pin 9 | Salida Digital |
| **LED 2** | Pin 10 | Salida Digital |

**Nota de conexión:** Los pulsadores deben conectar el pin digital directamente a GND (Tierra) al ser presionados.

## Protocolo de Comunicación

El sistema utiliza el puerto serial a una velocidad de **9600 baudios**.

### Trama de Datos (Arduino -> PC)
Arduino envía una cadena de texto cada 50ms con el estado de todos los periféricos en formato CSV (Valores Separados por Comas):
Formato: `BTN1,BTN2,LED1,LED2`
* `BTN`: 1 = Presionado, 0 = Suelto.
* `LED`: 1 = Encendido, 0 = Apagado.

### Comandos de Control (PC -> Arduino)
Processing envía caracteres individuales (byte) para controlar las salidas:
* Carácter `'A'`: Alterna el estado del LED 1.
* Carácter `'B'`: Alterna el estado del LED 2.

## Instrucciones de Instalación y Ejecución

1.  **Montaje del Circuito:** Realice las conexiones en el protoboard siguiendo la tabla de configuración de hardware.
2.  **Carga del Firmware:**
    * Abra el código fuente de Arduino (`.ino`).
    * Seleccione la placa y el puerto COM correcto en el Arduino IDE.
    * Suba el programa a la placa.
3.  **Ejecución de la Interfaz:**
    * Abra el código fuente de Processing (`.pde`).
    * Verifique la línea de selección del puerto: `Serial.list()[0]`. Si el Arduino no es reconocido, ajuste el índice (0, 1, 2, etc.) según la lista mostrada en la consola.
    * Ejecute el programa (Botón Run).
4.  **Uso:**
    * Presione los botones físicos para ver el cambio de color en los indicadores de la pantalla (Izquierda).
    * Haga clic con el mouse sobre los recuadros de "Salidas" (Derecha) para encender o apagar los LEDs físicos.

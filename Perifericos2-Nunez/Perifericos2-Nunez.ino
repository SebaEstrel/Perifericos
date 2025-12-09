/*
 TP Periféricos Parte 2
 Función: Control local (botones) y remoto (Serial)
*/

// Pines
const int PIN_BTN1 = 2;
const int PIN_BTN2 = 3;
const int PIN_LED1 = 9;
const int PIN_LED2 = 10;

// Estados de los LEDs (0 apagado, 1 encendido)
int estadoLed1 = 0;
int estadoLed2 = 0;

// Variables para control de tiempo (envío de datos)
unsigned long tiempoAnterior = 0;
const long intervaloEnvio = 50; // Enviar datos cada 50ms

void setup() {
  pinMode(PIN_BTN1, INPUT_PULLUP);
  pinMode(PIN_BTN2, INPUT_PULLUP);
  pinMode(PIN_LED1, OUTPUT);
  pinMode(PIN_LED2, OUTPUT);
  
  // Iniciar comunicación Serial a 9600 baudios
  Serial.begin(9600);
}

void loop() {
  // 1. LEER COMANDOS DESDE PROCESSING
  if (Serial.available() > 0) {
    char comando = Serial.read();
    
    // Protocolo simple: 'A' alterna LED1, 'B' alterna LED2
    if (comando == 'A') {
      estadoLed1 = !estadoLed1;
    } else if (comando == 'B') {
      estadoLed2 = !estadoLed2;
    }
  }

  // 2. LEER BOTONES FÍSICOS (Control Local)
  // Nota: Al ser INPUT_PULLUP, LOW significa presionado
  int btn1 = !digitalRead(PIN_BTN1); // Invertimos para trabajar con 1 = Presionado
  int btn2 = !digitalRead(PIN_BTN2);

  // Lógica opcional: Si presionas botón físico, también cambia el LED
  // (Detectamos flanco simple para no parpadear)
  static int lastBtn1 = 0;
  if (btn1 == 1 && lastBtn1 == 0) estadoLed1 = !estadoLed1;
  lastBtn1 = btn1;

  static int lastBtn2 = 0;
  if (btn2 == 1 && lastBtn2 == 0) estadoLed2 = !estadoLed2;
  lastBtn2 = btn2;

  // 3. ACTUALIZAR HARDWARE
  digitalWrite(PIN_LED1, estadoLed1);
  digitalWrite(PIN_LED2, estadoLed2);

  // 4. ENVIAR DATOS A PROCESSING (TELEMETRÍA)
  // Formato CSV: "BTN1,BTN2,LED1,LED2" (Ej: "1,0,1,0")
  unsigned long tiempoActual = millis();
  if (tiempoActual - tiempoAnterior >= intervaloEnvio) {
    tiempoAnterior = tiempoActual;
    
    Serial.print(btn1);
    Serial.print(",");
    Serial.print(btn2);
    Serial.print(",");
    Serial.print(estadoLed1);
    Serial.print(",");
    Serial.println(estadoLed2); // println para terminar la trama
  }
}
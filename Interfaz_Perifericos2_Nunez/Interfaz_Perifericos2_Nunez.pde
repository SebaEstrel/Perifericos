/*
 * TP Periféricos Parte 2: Interfaz Gráfica (Processing)
 * Muestra entradas y controla salidas mediante clic.
 */

import processing.serial.*;

Serial miPuerto;      // Objeto para la comunicación
String datosRecibidos = "";

// Variables para guardar el estado que llega de Arduino
int pBtn1 = 0; // Estado Pulsador 1
int pBtn2 = 0; // Estado Pulsador 2
int pLed1 = 0; // Estado LED 1
int pLed2 = 0; // Estado LED 2

void setup() {
  size(600, 400); // Tamaño de la ventana
  
  // CONFIGURACIÓN DEL PUERTO SERIAL
  // IMPORTANTE: El [0] suele ser el primer puerto disponible. 
  // Si no conecta, mira la consola de abajo y cambia el número [1], [2], etc.
  printArray(Serial.list()); 
  String nombrePuerto = Serial.list()[0]; 
  miPuerto = new Serial(this, nombrePuerto, 9600);
  
  // Limpiar buffer inicial
  miPuerto.clear();
}

void draw() {
  background(200); // Fondo gris claro
  
  // --- DIBUJAR TÍTULOS ---
  fill(0);
  textSize(24);
  textAlign(CENTER);
  text("CONTROL DE PERIFÉRICOS ARDUINO", width/2, 40);
  
  textSize(18);
  text("ENTRADAS (Pulsadores)", width/4, 100);
  text("SALIDAS (Leds - Click para cambiar)", 3*width/4, 100);
  
  // --- DIBUJAR INDICADORES DE ENTRADA (Izquierda) ---
  stroke(0);
  strokeWeight(2);
  
  // Caja Pulsador 1
  if (pBtn1 == 1) fill(0, 255, 0); // Verde si presionado
  else fill(100);                  // Gris oscuro si suelto
  rect(100, 150, 100, 100, 10);    // x, y, ancho, alto, radio borde
  fill(255); text("PULS 1", 150, 205);

  // Caja Pulsador 2
  if (pBtn2 == 1) fill(0, 255, 0); 
  else fill(100);
  rect(100, 270, 100, 100, 10);
  fill(255); text("PULS 2", 150, 325);
  
  // --- DIBUJAR INDICADORES DE SALIDA (Derecha) ---
  
  // Caja LED 1
  if (pLed1 == 1) fill(255, 0, 0); // Rojo encendido
  else fill(80, 0, 0);             // Rojo apagado (oscuro)
  rect(400, 150, 100, 100, 10);
  fill(255); text("LED 1", 450, 205);

  // Caja LED 2
  if (pLed2 == 1) fill(255, 255, 0); // Amarillo encendido
  else fill(80, 80, 0);              // Amarillo apagado
  rect(400, 270, 100, 100, 10);
  fill(255); text("LED 2", 450, 325);
}

// --- LÓGICA DE RECEPCIÓN DE DATOS (ARDUINO -> PC) ---
void serialEvent(Serial miPuerto) {
  // Leemos hasta encontrar el salto de línea '\n'
  String cadena = miPuerto.readStringUntil('\n');
  
  if (cadena != null) {
    cadena = trim(cadena); // Quitar espacios en blanco
    // Separamos los datos por la coma
    int[] valores = int(split(cadena, ','));
    
    // Si la trama llegó completa (4 valores), actualizamos variables
    if (valores.length == 4) {
      pBtn1 = valores[0];
      pBtn2 = valores[1];
      pLed1 = valores[2];
      pLed2 = valores[3];
    }
  }
}

// --- LÓGICA DE ENVÍO DE DATOS (PC -> ARDUINO) ---
void mousePressed() {
  // Detectar clic en la caja del LED 1
  if (mouseX > 400 && mouseX < 500 && mouseY > 150 && mouseY < 250) {
    miPuerto.write('A'); // Enviamos comando 'A'
  }
  
  // Detectar clic en la caja del LED 2
  if (mouseX > 400 && mouseX < 500 && mouseY > 270 && mouseY < 370) {
    miPuerto.write('B'); // Enviamos comando 'B'
  }
}

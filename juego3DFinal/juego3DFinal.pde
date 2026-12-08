
import java.util.ArrayList;
import processing.sound.*;

// ======================================================
// SECCIÓN 1: LISTA DE RIVALES
// ======================================================

// Importa ArrayList para guardar varios enemigos.
// Si quieres cambiar la forma de almacenar los enemigos,
// debes modificar esta declaración y sus usos.
ArrayList<Rival> rivales;


// ======================================================
// SECCIÓN 2: POSICIÓN DEL JUGADOR
// ======================================================

// PVector guarda la posición del jugador.
// X representa la posición horizontal.
// Y representa la posición vertical dentro del ring.
// Si quieres cambiar dónde aparece inicialmente,
// modifica los valores de jugador en iniciar().
PVector jugador;


// ======================================================
// SECCIÓN 3: VARIABLES GENERALES
// ======================================================

// Guarda los puntos conseguidos.
// Cambia 0 si quieres comenzar con puntos.
int puntos = 0;

// Guarda el nivel actual.
// Cambia 1 si quieres comenzar en otro nivel.
int nivel = 1;

// Guarda la vida del jugador.
// Cambia 100 para modificar la vida inicial.
int vida = 100;


// ======================================================
// SECCIÓN 4: CONTROLES DEL JUGADOR
// ======================================================

// Detectan si las teclas de movimiento están presionadas.
// Para agregar controles debes modificar keyPressed()
// y keyReleased().
boolean arriba, abajo, izquierda, derecha;

// Indica si el jugador perdió.
// Cambia su valor cuando la vida llega a cero.
boolean perdido = false;


// ======================================================
// SECCIÓN 5: VARIABLES DE LOS GOLPES
// ======================================================

// Indica si el jugador está golpeando.
// Si quieres cambiar la animación, modifica dibujarBoxeador().
boolean golpeando = false;

// Guarda el momento del último golpe.
// Cambia el tiempo de espera en golpear() para atacar más rápido.
int ultimoGolpe = 0;

// Guarda cuándo termina la animación del golpe.
// Aumenta el tiempo en golpear() para hacerla más larga.
int finGolpe = 0;


// ======================================================
// SECCIÓN 6: APARICIÓN DE RIVALES
// ======================================================

// Controla cuándo aparece el siguiente enemigo.
// Modifica el tiempo establecido en iniciar()
// para cambiar cuándo aparece el primer rival.
int siguienteRival;


// ======================================================
// SECCIÓN 7: CONFIGURACIÓN INICIAL
// ======================================================

// ======================================================
// SECCIÓN 22: SISTEMA DE SONIDO
// ======================================================

// Sonido cuando el jugador golpea.
SoundFile sonidoGolpe;

// Sonido cuando el jugador recibe un golpe.
SoundFile sonidoRecibido;

// Sonido ambiental del público.
SoundFile sonidoPublico;


// ======================================================
// SECCIÓN 7: CONFIGURACIÓN INICIAL
// ======================================================

void setup() {

  // Define el tamaño de la ventana.
  // Cambia 900 para modificar el ancho.
  // Cambia 650 para modificar la altura.
  // P3D permite dibujar objetos en tres dimensiones.
  size(900, 650, P3D);

  // Establece 60 cuadros por segundo.
  // Aumenta 60 para intentar una animación más fluida.
  // Disminuye 60 si quieres reducir la actualización.
  frameRate(60);


  // ----------------------------------------------------
  // CARGAR SONIDOS
  // ----------------------------------------------------

  // Carga el sonido de los puñetazos.
  sonidoGolpe = new SoundFile(this, "golpe.wav");

  // Carga el sonido cuando recibimos daño.
  sonidoRecibido = new SoundFile(this, "recibir_golpe.wav");

  // Carga el ambiente del público.
  sonidoPublico = new SoundFile(this, "publico.wav");

  // Ajusta el volumen de los golpes.
  // Cambia 0.8 para subir o bajar el volumen.
  sonidoGolpe.amp(0.8);

  // Ajusta el volumen del golpe recibido.
  sonidoRecibido.amp(0.8);

  // El público tendrá un volumen más bajo.
  // Cambia 0.25 para modificar el volumen ambiental.
  sonidoPublico.amp(0.25);

  // Reproduce el sonido del público continuamente.
  sonidoPublico.loop();


  // Ejecuta la función que prepara el juego.
  // Si eliminas esta línea, las variables no se inicializan.
  iniciar();
}


// ======================================================
// SECCIÓN 8: INICIAR O REINICIAR EL JUEGO
// ======================================================

void iniciar() {

  // Crea una lista vacía para guardar a los enemigos.
  // Si quieres iniciar sin rivales, elimina el siguiente add().
  rivales = new ArrayList<Rival>();

  // Establece dónde aparece el jugador.
  // 450 es la posición horizontal.
  // 350 es la posición vertical dentro del ring.
  // Cambia estos valores para moverlo de lugar.
  jugador = new PVector(450, 350);

  // Reinicia los puntos.
  // Cambia 0 para comenzar con otra puntuación.
  puntos = 0;

  // Establece el nivel inicial.
  // Cambia 1 para comenzar en otro nivel.
  nivel = 1;

  // Establece la vida inicial.
  // Cambia 100 para modificar la vida.
  vida = 100;

  // Indica que el jugador todavía no ha perdido.
  perdido = false;

  // Reinicia los controles del teclado.
  // false significa que ninguna tecla está presionada.
  arriba = false;
  abajo = false;
  izquierda = false;
  derecha = false;

  // Desactiva la animación de cualquier golpe anterior.
  golpeando = false;

  // Establece cuándo aparecerá el siguiente enemigo.
  // 1500 equivale a un segundo y medio.
  // Aumenta el valor para esperar más tiempo.
  siguienteRival = millis() + 1500;

  // Agrega el primer rival.
  // Cambia 620 y 350 para modificar su posición inicial.
  rivales.add(new Rival(620, 350));
}


// ======================================================
// SECCIÓN 9: CICLO PRINCIPAL DEL JUEGO
// ======================================================

// draw() se ejecuta continuamente.
// Aquí se actualiza el movimiento, los enemigos y el escenario.

void draw() {

  // Establece el color del fondo.
  // Modifica los valores RGB para cambiarlo.
  background(18, 22, 35);


  // ----------------------------------------------------
  // CÁMARA 3D
  // ----------------------------------------------------

  // Define la posición desde donde se observa el juego.
  // Los primeros tres valores indican dónde está la cámara.
  // Los siguientes tres indican hacia dónde mira.
  // Los últimos tres indican la dirección vertical.
  // Cambia los valores para acercar, alejar o girar la vista.
  camera(
    450, -650, 1050,
    450, 0, 350,
    0, 1, 0
  );


  // ----------------------------------------------------
  // PERSPECTIVA
  // ----------------------------------------------------

  // Configura el ángulo de visión y la profundidad.
  // PI/3 controla el campo de visión.
  // Si aumentas el ángulo, podrás observar más espacio.
  perspective(
    PI/3,
    float(width)/height,
    10,
    3000
  );


  // ----------------------------------------------------
  // PÚBLICO Y GRADAS
  // ----------------------------------------------------

  // Dibuja los espectadores 2D en los tres lados.
  // Si quieres quitar el público, comenta esta línea.
  dibujarPublico();

  // Dibuja la plataforma y las cuerdas del ring.
  dibujarRing();


  // ----------------------------------------------------
  // COMPROBAR SI EL JUGADOR SIGUE CON VIDA
  // ----------------------------------------------------

  // Si perdido es false, el juego continúa.
  // Si es true, aparece la pantalla de derrota.
  if (!perdido) {

    // Aumenta el nivel cada tres puntos.
    // Cambia 3 para modificar cada cuántos puntos sube.
    nivel = 1 + puntos / 3;


    // --------------------------------------------------
    // MOVIMIENTO DEL JUGADOR
    // --------------------------------------------------

    // Ejecuta la función que permite caminar.
    moverJugador();


    // --------------------------------------------------
    // CREAR NUEVOS RIVALES
    // --------------------------------------------------

    // Comprueba si ya pasó el tiempo de aparición.
    // Cambia 6 para permitir más o menos enemigos.
    if (millis() > siguienteRival && rivales.size() < 6) {

      // Crea un rival en una posición aleatoria.
      // Modifica los números de random() para cambiar
      // la zona donde aparecen los enemigos.
      rivales.add(new Rival(
        random(160, 740),
        random(200, 520)
      ));

      // Calcula cuánto debe esperar para crear otro rival.
      // 3500 es el tiempo inicial.
      // 150 controla cuánto disminuye según el nivel.
      // 1200 es el tiempo mínimo de espera.
      siguienteRival = millis() +
        max(1200, 3500 - nivel * 150);
    }


    // --------------------------------------------------
    // ACTUALIZAR Y DIBUJAR LOS RIVALES
    // --------------------------------------------------

    // Recorre todos los enemigos de la lista.
    // Si quieres cambiar cómo se actualizan, modifica este ciclo.
    for (int i = 0; i < rivales.size(); i++) {

      // Obtiene el enemigo que corresponde a esta posición.
      Rival r = rivales.get(i);

      // Hace que el enemigo se acerque al jugador.
      r.mover();

      // Comprueba si el enemigo puede atacar.
      r.atacar();

      // Dibuja al enemigo en el escenario.
      r.dibujar();
    }


    // --------------------------------------------------
    // TERMINAR ANIMACIÓN DEL GOLPE
    // --------------------------------------------------

    // Comprueba si ya terminó el tiempo del golpe.
    // Si quieres una animación más larga,
    // aumenta el tiempo establecido en finGolpe.
    if (millis() > finGolpe) {
      golpeando = false;
    }


    // --------------------------------------------------
    // DIBUJAR JUGADOR Y MARCADOR
    // ----------------------------------------------------

    // Dibuja al personaje controlado por el jugador.
    dibujarJugador();

    // Muestra los puntos, nivel y vida.
    dibujarMarcador();


    // --------------------------------------------------
    // COMPROBAR DERROTA
    // --------------------------------------------------

    // Si la vida llega a cero, termina el combate.
    // Cambia 0 si quieres establecer otra condición.
    if (vida <= 0) {

      // Evita que la vida tenga valores negativos.
      vida = 0;

      // Activa la pantalla de derrota.
      perdido = true;
    }

  }

  else {

    // Dibuja al jugador después de perder.
    dibujarJugador();

    // Muestra la pantalla de derrota.
    dibujarDerrota();
  }
}


// ======================================================
// SECCIÓN 10: DIBUJAR EL RING EN 3D
// ======================================================

void dibujarRing() {


  // ----------------------------------------------------
  // PLATAFORMA PRINCIPAL
  // ----------------------------------------------------

  pushMatrix();

  // Coloca la plataforma en el escenario.
  // Cambia los valores para moverla.
  translate(450, 20, 350);

  // Color de la base del ring.
  // Modifica los valores RGB para elegir otro color.
  fill(35, 40, 55);

  // Tamaño de la plataforma.
  // Primer valor: ancho.
  // Segundo valor: altura.
  // Tercer valor: profundidad.
  box(760, 30, 480);

  popMatrix();


  // ----------------------------------------------------
  // LONA DEL RING
  // ----------------------------------------------------

  pushMatrix();

  // Coloca la lona encima de la plataforma.
  translate(450, 0, 350);

  // Color azul de la lona.
  // Cambia los valores RGB para personalizarla.
  fill(45, 110, 175);

  // Cambia las dimensiones para hacerla más grande.
  box(720, 5, 440);

  popMatrix();


  // ----------------------------------------------------
  // CÍRCULO CENTRAL
  // ----------------------------------------------------

  pushMatrix();

  // Posición del círculo.
  translate(450, -4, 350);

  // Evita que el círculo tenga relleno.
  noFill();

  // Color de la línea.
  stroke(180, 210, 240);

  // Grosor de la línea.
  // Aumenta 3 para hacerla más gruesa.
  strokeWeight(3);

  // Gira el círculo para colocarlo sobre el suelo.
  rotateX(HALF_PI);

  // Cambia 230 para modificar el tamaño del círculo.
  ellipse(0, 0, 230, 230);

  // Desactiva el borde.
  noStroke();

  popMatrix();


  // ----------------------------------------------------
  // TEXTO CENTRAL DEL RING
  // ----------------------------------------------------

  pushMatrix();

  // Coloca el texto en el centro.
  translate(450, -8, 350);

  // Color amarillo del texto.
  fill(255, 210, 90);

  // Centra las letras.
  textAlign(CENTER);

  // Tamaño del texto.
  // Cambia 23 para hacerlo más grande o pequeño.
  textSize(23);

  // Gira el texto para colocarlo sobre la lona.
  rotateX(HALF_PI);

  // Cambia BOXING para poner otro nombre.
  text("BOXING", 0, 0);

  popMatrix();


  // ----------------------------------------------------
  // CUERDAS DEL RING
  // ----------------------------------------------------

  // Este ciclo dibuja tres niveles de cuerdas.
  // Cambia i < 3 por i < 4 para agregar otra cuerda.
  for (int i = 0; i < 3; i++) {

    // Calcula la altura de cada cuerda.
    // Cambia 40 para separar más o menos las cuerdas.
    float altura = -35 - i * 40;


    // CUERDA TRASERA
    pushMatrix();

    translate(450, altura, 130);

    // La cuerda central es blanca.
    // Las demás son rojas.
    if (i == 1) fill(255);
    else fill(220, 35, 45);

    // Cambia 730 para modificar su longitud.
    box(730, 7, 7);

    popMatrix();


    // CUERDA DELANTERA
    pushMatrix();

    translate(450, altura, 570);

    if (i == 1) fill(255);
    else fill(220, 35, 45);

    box(730, 7, 7);

    popMatrix();


    // CUERDA IZQUIERDA
    pushMatrix();

    translate(90, altura, 350);

    fill(220, 35, 45);

    // Cambia 440 para modificar la longitud.
    box(7, 7, 440);

    popMatrix();


    // CUERDA DERECHA
    pushMatrix();

    translate(810, altura, 350);

    fill(220, 35, 45);

    box(7, 7, 440);

    popMatrix();
  }


  // ----------------------------------------------------
  // POSTES DE LAS CUATRO ESQUINAS
  // ----------------------------------------------------

  // Estos dos ciclos permiten colocar cuatro postes.
  // Cambia los valores de los ciclos si quieres
  // modificar la cantidad de posiciones.
  for (int x = 0; x < 2; x++) {

    for (int z = 0; z < 2; z++) {

      pushMatrix();

      // Calcula la posición de cada esquina.
      // Cambia 90, 720, 130 y 440 para mover los postes.
      translate(
        90 + x * 720,
        -65,
        130 + z * 440
      );

      // Color rojo de los postes.
      fill(230, 35, 45);

      // Cambia 25 para el grosor.
      // Cambia 160 para la altura.
      box(25, 160, 25);

      popMatrix();
    }
  }


  // ----------------------------------------------------
  // FONDO DEL ESCENARIO
  // ----------------------------------------------------

  pushMatrix();

  // Coloca el fondo detrás del ring.
  translate(450, -100, 650);

  // Color oscuro del fondo.
  fill(25, 28, 40);

  // Cambia las dimensiones para modificar su tamaño.
  box(1000, 200, 20);

  popMatrix();
}


// ======================================================
// SECCIÓN 11: MOVIMIENTO DEL JUGADOR
// ======================================================

void moverJugador() {

  // Velocidad con la que camina el jugador.
  // Aumenta 5 para moverte más rápido.
  // Disminuye 5 para caminar más lento.
  float velocidad = 5;


  // Comprueba si se presionó cada dirección.
  // Si la variable es true, el jugador se mueve.
  if (arriba) jugador.y -= velocidad;

  if (abajo) jugador.y += velocidad;

  if (izquierda) jugador.x -= velocidad;

  if (derecha) jugador.x += velocidad;


  // ----------------------------------------------------
  // LÍMITES DEL MOVIMIENTO
  // ----------------------------------------------------

  // Evita que el jugador salga del ring.
  // Cambia 140 y 760 para modificar los límites horizontales.
  jugador.x = constrain(jugador.x, 140, 760);

  // Cambia 180 y 520 para modificar los límites verticales.
  jugador.y = constrain(jugador.y, 180, 520);
}


// ======================================================
// SECCIÓN 12: DIBUJAR AL JUGADOR
// ======================================================

void dibujarJugador() {

  // Llama a la función que construye el boxeador.
  // jugador.x indica su posición horizontal.
  // jugador.y indica su posición vertical.
  // true indica que es el jugador.
  // golpeando indica si está atacando.
  dibujarBoxeador(
    jugador.x,
    0,
    jugador.y,
    true,
    golpeando
  );
}


// ======================================================
// SECCIÓN 13: CONSTRUCCIÓN DE LOS BOXEADORES
// ======================================================

// Esta función construye al jugador y a los enemigos.
// Los parámetros permiten cambiar posición y apariencia.

void dibujarBoxeador(
  float x,
  float y,
  float z,
  boolean esJugador,
  boolean golpe
) {

  // Guarda la posición y configuración anterior.
  pushMatrix();

  // Coloca al boxeador en el escenario.
  // Cambia x, y y z para modificar su posición.
  translate(x, y, z);


  // ----------------------------------------------------
  // SOMBRA
  // ----------------------------------------------------

  pushMatrix();

  translate(0, 5, 0);

  // Color negro con transparencia.
  // Cambia 90 para modificar la transparencia.
  fill(0, 0, 0, 90);

  noStroke();

  // Cambia 45 y 25 para modificar el tamaño de la sombra.
  ellipse(0, 0, 45, 25);

  popMatrix();


  // ----------------------------------------------------
  // PIERNA IZQUIERDA
  // ----------------------------------------------------

  pushMatrix();

  translate(-10, -15, 0);

  // Color de las piernas.
  // Cambia 30 para modificar el tono.
  fill(30);

  // Cambia las dimensiones para modificar el tamaño.
  box(12, 35, 15);

  popMatrix();


  // ----------------------------------------------------
  // PIERNA DERECHA
  // ----------------------------------------------------

  pushMatrix();

  translate(10, -15, 0);

  fill(30);

  box(12, 35, 15);

  popMatrix();


  // ----------------------------------------------------
  // BOTA IZQUIERDA
  // ----------------------------------------------------

  pushMatrix();

  translate(-10, -2, 5);

  // Color de la bota.
  fill(15);

  // Cambia las dimensiones para hacerla más grande.
  box(18, 10, 25);

  popMatrix();


  // ----------------------------------------------------
  // BOTA DERECHA
  // ----------------------------------------------------

  pushMatrix();

  translate(10, -2, 5);

  fill(15);

  box(18, 10, 25);

  popMatrix();


  // ----------------------------------------------------
  // SHORTS
  // ----------------------------------------------------

  pushMatrix();

  translate(0, -38, 0);

  // El jugador utiliza rojo.
  // Los enemigos utilizan azul.
  // Cambia los valores RGB para modificar los uniformes.
  if (esJugador) fill(190, 25, 45);
  else fill(20, 75, 180);

  // Cambia 35, 25 y 25 para modificar el tamaño.
  box(35, 25, 25);

  popMatrix();


  // ----------------------------------------------------
  // CUERPO
  // ----------------------------------------------------

  pushMatrix();

  translate(0, -70, 0);

  // Diferencia el color del jugador y los rivales.
  if (esJugador) fill(205, 65, 55);
  else fill(35, 105, 190);

  // Cambia las dimensiones para modificar el cuerpo.
  box(38, 42, 25);

  popMatrix();


  // ----------------------------------------------------
  // CABEZA
  // ----------------------------------------------------

  pushMatrix();

  translate(0, -105, 0);

  // Color de la piel.
  // Cambia los valores RGB para modificarlo.
  fill(235, 185, 145);

  // Cambia 15 para modificar el tamaño de la cabeza.
  sphere(15);

  popMatrix();


  // ----------------------------------------------------
  // CABELLO
  // ----------------------------------------------------

  pushMatrix();

  translate(0, -115, 0);

  // Color del cabello.
  fill(35);

  // Cambia 14 para modificar su tamaño.
  sphere(14);

  popMatrix();


  // ----------------------------------------------------
  // BRAZO IZQUIERDO
  // ----------------------------------------------------

  pushMatrix();

  translate(-27, -75, 0);

  // Color de la piel.
  fill(220, 165, 125);

  // Cambia las dimensiones para modificar el brazo.
  box(12, 35, 12);

  // Coloca el guante al final del brazo.
  translate(0, -22, 0);

  // Color rojo del guante.
  fill(230, 25, 40);

  // Cambia 12 para modificar el tamaño del guante.
  sphere(12);

  popMatrix();


  // ----------------------------------------------------
  // BRAZO DERECHO Y ANIMACIÓN DEL GOLPE
  // ----------------------------------------------------

  pushMatrix();

  // Comprueba si el jugador está golpeando.
  // Si golpe es true, extiende el brazo.
  // Si es false, mantiene el brazo en posición normal.
  if (golpe) {
    translate(30, -90, 0);
  } else {
    translate(27, -75, 0);
  }

  // Color de la piel.
  fill(220, 165, 125);

  // Modifica las dimensiones para cambiar el brazo.
  // El primer caso representa el brazo extendido.
  if (golpe) box(35, 12, 12);
  else box(12, 35, 12);

  // Coloca el guante según la posición del brazo.
  if (golpe) translate(20, 0, 0);
  else translate(0, -22, 0);

  // Color del guante.
  fill(230, 25, 40);

  // Cambia 13 para modificar el tamaño del guante.
  sphere(13);

  popMatrix();

  // Recupera la posición anterior.
  popMatrix();
}


// ======================================================
// SECCIÓN 14: CLASE DE LOS RIVALES
// ======================================================

// Esta clase contiene los datos y acciones de los enemigos.

class Rival {

  // Guarda la posición del enemigo.
  float x, z;

  // Guarda la velocidad de movimiento.
  float velocidad;

  // Guarda la vida actual y máxima del rival.
  int vidaRival;
  int vidaMaxima;

  // Guarda cuándo realizó su último ataque.
  int ultimoAtaque = 0;


  // ----------------------------------------------------
  // CONSTRUCTOR
  // ----------------------------------------------------

  // Se ejecuta cuando se crea un nuevo enemigo.
  Rival(float x, float z) {

    // Guarda las coordenadas recibidas.
    this.x = x;
    this.z = z;

    // Establece una velocidad aleatoria.
    // 1.5 y 2.2 son los valores mínimo y máximo.
    // 0.12 controla cuánto aumenta según el nivel.
    velocidad = random(1.5, 2.2) + nivel * 0.12;

    // Establece la vida máxima del enemigo.
    // Cambia 2 para modificar su resistencia.
    vidaMaxima = 2 + nivel / 2;

    // La vida actual comienza igual que la máxima.
    vidaRival = vidaMaxima;
  }


  // ----------------------------------------------------
  // MOVIMIENTO DEL RIVAL
  // ----------------------------------------------------

  void mover() {

    // Calcula la diferencia de posición con el jugador.
    float dx = jugador.x - x;
    float dz = jugador.y - z;

    // Calcula la distancia entre los dos personajes.
    float distancia = dist(x, z, jugador.x, jugador.y);

    // Si está lejos, se acerca al jugador.
    // Cambia 45 para modificar la distancia a la que se detiene.
    if (distancia > 45) {

      // Calcula el movimiento horizontal.
      x += (dx / distancia) * velocidad;

      // Calcula el movimiento vertical.
      z += (dz / distancia) * velocidad;
    }

    // Evita que el rival salga del ring.
    // Cambia los valores para modificar los límites.
    x = constrain(x, 140, 760);
    z = constrain(z, 180, 520);
  }


  // ----------------------------------------------------
  // ATAQUE DEL RIVAL
  // ----------------------------------------------------

  void atacar() {

    // Calcula la distancia entre el jugador y el enemigo.
    float distancia = dist(
      x, z,
      jugador.x, jugador.y
    );

    // Tiempo de espera entre ataques.
    // 1400 es el tiempo inicial.
    // 40 controla cuánto disminuye según el nivel.
    // 800 es el tiempo mínimo.
    // Cambia estos números para modificar la frecuencia.
    int espera = max(800, 1400 - nivel * 40);

    // Comprueba si el enemigo está cerca
    // y si ya puede volver a atacar.
    if (distancia < 50 &&
        millis() - ultimoAtaque > espera) {

      // Reduce la vida del jugador.
      // Cambia 5 para modificar el daño inicial.
      // nivel hace que el daño aumente con la dificultad.
      vida -= 5 + nivel;

      // Reproduce el sonido cuando el rival nos golpea.
      sonidoRecibido.play();

      // Guarda el momento del ataque.
      ultimoAtaque = millis();
    }
  }


  // ----------------------------------------------------
  // DIBUJAR AL RIVAL Y SU VIDA
  // ----------------------------------------------------

  void dibujar() {

    // Dibuja al enemigo.
    // false indica que no es el jugador.
    dibujarBoxeador(
      x,
      0,
      z,
      false,
      false
    );


    // --------------------------------------------------
    // FONDO DE LA BARRA DE VIDA
    // --------------------------------------------------

    pushMatrix();

    // Coloca la barra encima del enemigo.
    // Cambia -155 para subirla o bajarla.
    translate(x, -155, z);

    // Color oscuro de fondo.
    fill(40);

    // Cambia 48 para modificar el ancho.
    box(48, 7, 5);

    popMatrix();


    // --------------------------------------------------
    // VIDA ACTUAL DEL RIVAL
    // --------------------------------------------------

    pushMatrix();

    // Calcula cuánto mide la barra según la vida restante.
    // Cambia 48 si modificaste el ancho máximo.
    translate(
      x - 24 + map(vidaRival, 0, vidaMaxima, 0, 48)/2,
      -155,
      z - 4
    );

    // Color verde de la vida.
    fill(50, 230, 90);

    // Representa la vida restante.
    box(
      map(vidaRival, 0, vidaMaxima, 0, 48),
      7,
      5
    );

    popMatrix();
  }
}


// ======================================================
// SECCIÓN 15: SISTEMA DE GOLPES
// ======================================================

void golpear() {


  // ----------------------------------------------------
  // TIEMPO ENTRE GOLPES
  // ----------------------------------------------------

  // Evita que el jugador ataque demasiado rápido.
  // Disminuye 450 para golpear más seguido.
  // Aumenta 450 para esperar más tiempo.
  if (millis() - ultimoGolpe < 450) {
    return;
  }

  // Guarda el momento del golpe.
  ultimoGolpe = millis();

  // Activa la animación del brazo.
  golpeando = true;

  // Establece cuánto dura la animación.
  // Cambia 180 para hacerla más larga o corta.
  finGolpe = millis() + 180;

  // Reproduce el sonido del puñetazo.
  sonidoGolpe.play();


  // ----------------------------------------------------
  // COMPROBAR SI HAY RIVALES CERCA
  // ----------------------------------------------------

  // Recorre los enemigos desde el último hasta el primero.
  for (int i = rivales.size() - 1; i >= 0; i--) {

    // Obtiene el enemigo actual.
    Rival r = rivales.get(i);

    // Calcula la distancia entre ambos personajes.
    float distancia = dist(
      jugador.x,
      jugador.y,
      r.x,
      r.z
    );

    // Comprueba si el enemigo está al alcance del golpe.
    // Aumenta 85 para golpear desde más lejos.
    if (distancia < 85) {

      // Reduce un punto de vida al enemigo.
      // Cambia 1 por 2 para causar más daño.
      r.vidaRival--;


      // ------------------------------------------------
      // DERROTAR AL RIVAL
      // ------------------------------------------------

      // Si su vida llega a cero, es eliminado.
      if (r.vidaRival <= 0) {

        // Elimina al enemigo de la lista.
        rivales.remove(i);

        // Aumenta un punto.
        puntos++;

        // Recupera 20 puntos de vida.
        // Cambia 20 para recuperar más o menos.
        vida += 20;

        // Evita superar los 100 puntos de vida.
        // Cambia 100 si modificas la vida máxima.
        vida = min(vida, 100);
      }
    }
  }
}


// ======================================================
// SECCIÓN 16: MARCADOR 2D
// ======================================================

// Muestra la información del jugador encima del escenario 3D.

void dibujarMarcador() {

  // Cambia a una cámara 2D.
  camera();

  // Configura una vista sin perspectiva.
  ortho();

  // Desactiva la profundidad para dibujar encima del escenario.
  hint(DISABLE_DEPTH_TEST);


  // ----------------------------------------------------
  // PANEL SUPERIOR
  // ----------------------------------------------------

  // Color oscuro del panel.
  fill(12, 15, 27);

  noStroke();

  // Cambia 85 para modificar la altura del panel.
  rect(0, 0, width, 85);


  // ----------------------------------------------------
  // TÍTULO
  // ----------------------------------------------------

  // Color amarillo del título.
  fill(255, 205, 75);

  // Alinea el texto a la izquierda.
  textAlign(LEFT);

  // Cambia 22 para modificar el tamaño.
  textSize(22);

  // Cambia el nombre del juego.
  text("RING FIGHT 3D", 25, 30);


  // ----------------------------------------------------
  // PUNTOS Y NIVEL
  // ----------------------------------------------------

  // Color blanco de los textos.
  fill(255);

  // Tamaño de las letras.
  textSize(15);

  // Muestra la puntuación.
  text("Puntos: " + puntos, 25, 55);

  // Muestra el nivel.
  text("Nivel: " + nivel, 150, 55);


  // ----------------------------------------------------
  // BARRA DE VIDA
  // ----------------------------------------------------

  // Alinea el texto al centro.
  fill(255);
  textAlign(CENTER);

  // Muestra la cantidad de vida.
  text("VIDA: " + vida, 450, 25);

  // Fondo de la barra.
  // Cambia 200 para modificar su longitud.
  fill(60);
  rect(350, 35, 200, 18, 5);

  // Cambia el color según la vida restante.
  // Verde significa vida alta.
  // Naranja significa vida media.
  // Rojo significa vida baja.
  if (vida > 50) fill(40, 220, 90);
  else if (vida > 25) fill(255, 170, 30);
  else fill(240, 40, 45);

  // Dibuja la parte que representa la vida actual.
  // Cambia 200 si modificaste el ancho de la barra.
  rect(350, 35, map(vida, 0, 100, 0, 200), 18, 5);


  // ----------------------------------------------------
  // CONTROLES EN PANTALLA
  // ----------------------------------------------------

  // Color blanco.
  fill(255);

  // Tamaño del texto.
  textSize(13);

  // Alinea los textos a la derecha.
  textAlign(RIGHT);

  // Muestra los controles de movimiento.
  // Cambia el texto si modificas las teclas.
  text("WASD / FLECHAS: MOVER", 875, 30);

  // Muestra el control para atacar.
  text("ESPACIO: GOLPEAR", 875, 55);


  // ----------------------------------------------------
  // MENSAJE DE RECUPERACIÓN
  // ----------------------------------------------------

  // Color verde.
  fill(80, 255, 120);

  // Centra el mensaje.
  textAlign(CENTER);

  // Cambia el texto para mostrar otro mensaje.
  text("+20 VIDA POR VICTORIA", 450, 75);

  // Reactiva la profundidad del escenario 3D.
  hint(ENABLE_DEPTH_TEST);
}


// ======================================================
// SECCIÓN 17: PANTALLA DE DERROTA
// ======================================================

void dibujarDerrota() {

  // Cambia a modo 2D.
  camera();

  ortho();

  // Desactiva la profundidad.
  hint(DISABLE_DEPTH_TEST);


  // ----------------------------------------------------
  // FONDO
  // ----------------------------------------------------

  // Color negro con transparencia.
  // Cambia 210 para modificar la transparencia.
  fill(0, 0, 0, 210);

  // Cubre toda la ventana.
  rect(0, 0, width, height);


  // ----------------------------------------------------
  // TÍTULO DE DERROTA
  // ----------------------------------------------------

  // Color rojo.
  fill(255, 40, 50);

  // Centra el texto.
  textAlign(CENTER);

  // Cambia 55 para modificar el tamaño.
  textSize(55);

  // Cambia KNOCKOUT por otro mensaje.
  text("KNOCKOUT", 450, 260);


  // ----------------------------------------------------
  // MENSAJE Y RESULTADOS
  // ----------------------------------------------------

  // Color blanco.
  fill(255);

  // Tamaño del mensaje.
  textSize(24);

  text("¡HAS PERDIDO EL COMBATE!", 450, 315);

  // Tamaño de los resultados.
  textSize(19);

  // Muestra los puntos obtenidos.
  text("Puntos: " + puntos, 450, 365);

  // Muestra el nivel alcanzado.
  text("Nivel alcanzado: " + nivel, 450, 400);


  // ----------------------------------------------------
  // REINICIAR
  // ----------------------------------------------------

  // Color amarillo.
  fill(255, 205, 75);

  // Tamaño del texto.
  textSize(18);

  // Indica qué tecla debe presionar el jugador.
  // Cambia el texto si modificas el control.
  text("PRESIONA R PARA REINICIAR", 450, 465);

  // Reactiva la profundidad.
  hint(ENABLE_DEPTH_TEST);
}


// ======================================================
// SECCIÓN 18: CONTROLES DEL TECLADO
// ======================================================

// Se ejecuta cuando el jugador presiona una tecla.

void keyPressed() {


  // ----------------------------------------------------
  // MOVIMIENTO
  // ----------------------------------------------------

  // Flecha arriba o W.
  // Si quieres otra tecla, cambia 'w' por otra letra.
  if (keyCode == UP || key == 'w' || key == 'W')
    arriba = true;

  // Flecha abajo o S.
  if (keyCode == DOWN || key == 's' || key == 'S')
    abajo = true;

  // Flecha izquierda o A.
  if (keyCode == LEFT || key == 'a' || key == 'A')
    izquierda = true;

  // Flecha derecha o D.
  if (keyCode == RIGHT || key == 'd' || key == 'D')
    derecha = true;


  // ----------------------------------------------------
  // GOLPEAR
  // ----------------------------------------------------

  // La barra espaciadora ejecuta la función golpear().
  // !perdido evita atacar después de perder.
  if (key == ' ' && !perdido) {
    golpear();
  }


  // ----------------------------------------------------
  // REINICIAR
  // ----------------------------------------------------

  // La tecla R reinicia el juego cuando se pierde.
  // Cambia 'r' si quieres utilizar otra tecla.
  if ((key == 'r' || key == 'R') && perdido) {
    iniciar();
  }
}


// ======================================================
// SECCIÓN 19: DETECTAR CUANDO SE SUELTA UNA TECLA
// ======================================================

// Se ejecuta cuando el jugador deja de presionar una tecla.
// Sirve para detener el movimiento.

void keyReleased() {

  // Detiene el movimiento hacia arriba.
  if (keyCode == UP || key == 'w' || key == 'W')
    arriba = false;

  // Detiene el movimiento hacia abajo.
  if (keyCode == DOWN || key == 's' || key == 'S')
    abajo = false;

  // Detiene el movimiento hacia la izquierda.
  if (keyCode == LEFT || key == 'a' || key == 'A')
    izquierda = false;

  // Detiene el movimiento hacia la derecha.
  if (keyCode == RIGHT || key == 'd' || key == 'D')
    derecha = false;
}


// ======================================================
// SECCIÓN 20: PÚBLICO 2D EN LOS TRES LADOS DEL RING
// ======================================================

// Esta función dibuja las gradas y los espectadores.
// El público se encuentra en el fondo, izquierda y derecha.
// Si quieres quitar todo el público, comenta dibujarPublico()
// en la función draw().

void dibujarPublico() {

  // Guarda la configuración de dibujo.
  pushStyle();

  // Evita que las figuras tengan bordes innecesarios.
  noStroke();


  // ----------------------------------------------------
  // ILUMINACIÓN DEL ESTADIO
  // ----------------------------------------------------

  // Activa las luces del escenario.
  lights();

  // Luz ambiental general.
  // Cambia los valores para modificar la iluminación.
  ambientLight(130, 130, 145);

  // Luz que ilumina desde una dirección.
  // Cambia los valores para modificar su intensidad y dirección.
  directionalLight(180, 180, 200, -0.3, 0.7, -0.5);


  // ----------------------------------------------------
  // GRADAS DEL FONDO
  // ----------------------------------------------------

  // Este ciclo crea tres filas de gradas.
  // Cambia fila < 3 para agregar o quitar filas.
  for (int fila = 0; fila < 3; fila++) {

    pushMatrix();

    // Calcula la altura de cada grada.
    // Cambia 35 para modificar la separación vertical.
    float altura = -45 - fila * 35;

    // Calcula la profundidad de cada fila.
    // Cambia 65 para separar las gradas.
    float profundidad = 690 + fila * 65;

    // Coloca la grada.
    translate(450, altura, profundidad);

    // Color oscuro de las gradas.
    fill(25, 30, 48);

    // Cambia las dimensiones para hacerlas más grandes.
    box(850, 25, 65);

    popMatrix();


    // ------------------------------------------------
    // ESPECTADORES DEL FONDO
    // ------------------------------------------------

    // Crea 27 espectadores por cada fila.
    // Cambia i < 27 para aumentar o reducir la cantidad.
    for (int i = 0; i < 27; i++) {

      // Calcula la posición horizontal.
      // Cambia 55 para mover el inicio.
      // Cambia 30 para separar las personas.
      float x = 55 + i * 30;

      // Calcula la altura de cada espectador.
      float y = -65 - fila * 35;

      // Calcula la profundidad.
      float z = 680 + fila * 65;

      pushMatrix();

      // Coloca al espectador.
      translate(x, y, z);

      // Dibuja una persona 2D.
      // El identificador permite variar su animación.
      dibujarPersona2D(i + fila * 27);

      popMatrix();
    }
  }


  // ----------------------------------------------------
  // GRADAS DEL LADO IZQUIERDO
  // ----------------------------------------------------

  // Crea dos filas de gradas.
  // Cambia fila < 2 para agregar otra fila.
  for (int fila = 0; fila < 2; fila++) {

    pushMatrix();

    // Posición horizontal de las gradas.
    // Cambia 35 para acercarlas o alejarlas.
    float x = 35;

    // Altura de cada fila.
    float y = -45 - fila * 38;

    // Profundidad del centro de las gradas.
    float z = 350;

    // Coloca las gradas.
    translate(x, y, z);

    // Gira las gradas para colocarlas de lado.
    // Cambia el ángulo para modificar su orientación.
    rotateY(HALF_PI);

    // Color oscuro.
    fill(25, 30, 48);

    // Tamaño de las gradas laterales.
    // Cambia 470 para modificar su longitud.
    box(470, 25, 65);

    popMatrix();


    // ------------------------------------------------
    // ESPECTADORES IZQUIERDOS
    // ------------------------------------------------

    // Crea 15 personas por fila.
    // Cambia 15 para modificar la cantidad.
    for (int i = 0; i < 15; i++) {

      // Distribuye las personas a lo largo del ring.
      float zPos = 155 + i * 30;

      pushMatrix();

      // Coloca a cada persona.
      translate(35, -65 - fila * 38, zPos);

      // Gira a los espectadores para orientarlos hacia el ring.
      rotateY(HALF_PI);

      // Dibuja a la persona.
      dibujarPersona2D(i + fila * 15 + 100);

      popMatrix();
    }
  }


  // ----------------------------------------------------
  // GRADAS DEL LADO DERECHO
  // ----------------------------------------------------

  // Crea dos filas de gradas.
  for (int fila = 0; fila < 2; fila++) {

    pushMatrix();

    // Posición horizontal del lado derecho.
    // Cambia 865 para mover las gradas.
    float x = 865;

    // Altura de cada fila.
    float y = -45 - fila * 38;

    // Profundidad central.
    float z = 350;

    // Coloca las gradas.
    translate(x, y, z);

    // Gira las gradas hacia el lado contrario.
    rotateY(-HALF_PI);

    // Color oscuro.
    fill(25, 30, 48);

    // Tamaño de las gradas.
    box(470, 25, 65);

    popMatrix();


    // ------------------------------------------------
    // ESPECTADORES DERECHOS
    // ------------------------------------------------

    // Crea 15 personas por fila.
    for (int i = 0; i < 15; i++) {

      // Calcula la posición de cada persona.
      float zPos = 155 + i * 30;

      pushMatrix();

      // Coloca al espectador.
      translate(865, -65 - fila * 38, zPos);

      // Gira a los espectadores.
      rotateY(-HALF_PI);

      // Dibuja la persona.
      dibujarPersona2D(i + fila * 15 + 200);

      popMatrix();
    }
  }


  // ----------------------------------------------------
  // PANTALLA PRINCIPAL DEL ESTADIO
  // ----------------------------------------------------

  pushMatrix();

  // Coloca la pantalla al fondo.
  // Cambia las coordenadas para moverla.
  translate(450, -245, 900);

  // Color oscuro de la pantalla.
  fill(10, 15, 30);

  // Cambia 400 y 100 para modificar su tamaño.
  box(400, 100, 15);

  popMatrix();


  // ----------------------------------------------------
  // MARCO DE LA PANTALLA
  // ----------------------------------------------------

  pushMatrix();

  translate(450, -245, 890);

  // Evita el relleno.
  noFill();

  // Color amarillo del marco.
  stroke(255, 190, 55);

  // Grosor del borde.
  strokeWeight(4);

  // Tamaño del marco.
  box(410, 110, 4);

  noStroke();

  popMatrix();


  // ----------------------------------------------------
  // TEXTO DE LA PANTALLA
  // ----------------------------------------------------

  pushMatrix();

  translate(450, -245, 880);

  // Color amarillo.
  fill(255, 210, 90);

  // Centra el texto.
  textAlign(CENTER, CENTER);

  // Cambia 30 para modificar su tamaño.
  textSize(30);

  // Cambia RING FIGHT para colocar otro nombre.
  text("RING FIGHT", 0, 0);

  popMatrix();


  // ----------------------------------------------------
  // LUCES DEL ESTADIO
  // ----------------------------------------------------

  // Crea cuatro lámparas.
  // Cambia i < 4 para aumentar o reducir su cantidad.
  for (int i = 0; i < 4; i++) {

    pushMatrix();

    // Calcula la posición horizontal.
    // Cambia 100 para mover la primera lámpara.
    // Cambia 235 para modificar la separación.
    float x = 100 + i * 235;

    // Coloca la lámpara.
    translate(x, -230, 700);

    // Color del soporte.
    fill(45, 50, 70);

    // Tamaño del soporte.
    box(15, 75, 15);

    // Color de la luz.
    fill(255, 225, 145);

    // Cambia 13 para modificar el tamaño del foco.
    sphere(13);

    popMatrix();
  }

  // Recupera la configuración anterior de dibujo.
  popStyle();
}


// ======================================================
// SECCIÓN 21: CONSTRUCCIÓN DE PERSONAS EN 2D
// ======================================================

// Esta función dibuja a cada espectador.
// Utiliza rectángulos y círculos para formar las personas.
// id identifica a cada persona y permite variar su movimiento.

void dibujarPersona2D(int id) {

  // Guarda los estilos anteriores.
  pushStyle();


  // ----------------------------------------------------
  // MOVIMIENTO DE LOS BRAZOS
  // ----------------------------------------------------

  // sin() genera un movimiento repetitivo.
  // frameCount hace que cambie con el paso del tiempo.
  // 0.09 controla la velocidad de la animación.
  // Cambia 0.09 para hacer que los brazos se muevan más rápido.
  // 0.6 controla cuánto se mueven.
  float movimiento = sin(frameCount * 0.09 + id) * 0.6;


  // ----------------------------------------------------
  // COLORES DE LAS CAMISETAS
  // ----------------------------------------------------

  // Guarda diferentes colores para variar la ropa.
  // Si quieres agregar otro color, añade otro color().
  color[] colores = {

    color(220, 45, 55),
    color(40, 110, 220),
    color(245, 175, 40),
    color(40, 175, 115),
    color(150, 75, 210),
    color(240, 240, 240),
    color(235, 100, 155),
    color(35, 175, 190)
  };

  // Selecciona un color diferente según el identificador.
  // Si agregas colores, conserva el uso de colores.length.
  color camiseta = colores[id % colores.length];


  // ----------------------------------------------------
  // SOMBRA
  // ----------------------------------------------------

  // Color negro.
  fill(0, 0, 0, 65);

  // Dibuja una sombra debajo de la persona.
  // Cambia 23 y 9 para modificar su tamaño.
  ellipse(0, 5, 23, 9);


  // ----------------------------------------------------
  // CUERPO Y CAMISETA
  // ----------------------------------------------------

  // Aplica el color seleccionado.
  fill(camiseta);

  // Coloca los rectángulos desde el centro.
  rectMode(CENTER);

  // Dibuja el cuerpo.
  // Cambia 17 y 23 para modificar su tamaño.
  // El último 5 redondea las esquinas.
  rect(0, -14, 17, 23, 5);


  // ----------------------------------------------------
  // CUELLO
  // ----------------------------------------------------

  // Color de la piel.
  fill(220, 165, 130);

  // Dibuja el cuello.
  // Cambia 6 y 7 para modificar su tamaño.
  rect(0, -28, 6, 7);


  // ----------------------------------------------------
  // CABEZA
  // ----------------------------------------------------

  // Color de la piel.
  fill(235, 190, 155);

  // Dibuja la cabeza.
  // Cambia 17 y 19 para modificar su tamaño.
  ellipse(0, -37, 17, 19);


  // ----------------------------------------------------
  // CABELLO
  // ----------------------------------------------------

  // Color oscuro del cabello.
  fill(35, 25, 25);

  // Dibuja la parte superior del cabello.
  // Cambia 18 y 16 para modificar su tamaño.
  arc(0, -40, 18, 16, PI, TWO_PI);


  // ----------------------------------------------------
  // BRAZO IZQUIERDO ANIMADO
  // ----------------------------------------------------

  pushMatrix();

  // Coloca el brazo izquierdo.
  translate(-10, -19);

  // Gira el brazo según el movimiento.
  // Cambia los valores para modificar la animación.
  rotate(movimiento - 0.5);

  // Color de la piel.
  fill(225, 175, 140);

  // Dibuja el brazo.
  // Cambia 5 y 20 para modificar sus dimensiones.
  rect(0, -9, 5, 20, 3);

  // Dibuja la mano.
  // Cambia 7 para modificar su tamaño.
  ellipse(0, -20, 7, 7);

  popMatrix();


  // ----------------------------------------------------
  // BRAZO DERECHO ANIMADO
  // ----------------------------------------------------

  pushMatrix();

  // Coloca el brazo derecho.
  translate(10, -19);

  // Gira el brazo en dirección contraria.
  rotate(-movimiento + 0.5);

  // Color de la piel.
  fill(225, 175, 140);

  // Dibuja el brazo.
  rect(0, -9, 5, 20, 3);

  // Dibuja la mano.
  ellipse(0, -20, 7, 7);

  popMatrix();


  // ----------------------------------------------------
  // DETALLES DEL ROSTRO
  // ----------------------------------------------------

  // Color oscuro de los ojos.
  fill(40);

  // Dibuja el ojo izquierdo.
  // Cambia las coordenadas para moverlo.
  ellipse(-3, -37, 2, 2);

  // Dibuja el ojo derecho.
  ellipse(3, -37, 2, 2);


  // Recupera la configuración de dibujo anterior.
  popStyle();
}

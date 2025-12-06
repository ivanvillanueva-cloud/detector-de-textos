int ledAmor       = 2;
int ledTristeza   = 3;
int ledMelancolia = 4;
int ledAlegria    = 5;

void setup() {
  Serial.begin(9600);

  pinMode(ledAmor,       OUTPUT);
  pinMode(ledTristeza,   OUTPUT);
  pinMode(ledMelancolia, OUTPUT);
  pinMode(ledAlegria,    OUTPUT);

  apagarTodo();
}

void loop() {
  if (Serial.available() > 0) {
    int clase = Serial.read();  // valor 1,2,3,4

    apagarTodo();

    switch (clase) {
      case 1: // amor
        digitalWrite(ledAmor, HIGH);
        break;
      case 2: // tristeza
        digitalWrite(ledTristeza, HIGH);
        break;
      case 3: // melancolia
        digitalWrite(ledMelancolia, HIGH);
        break;
      case 4: // alegria
        digitalWrite(ledAlegria, HIGH);
        break;
      default:
        // cualquier otro valor, mantener todo apagado
        break;
    }
  }
}

void apagarTodo() {
  digitalWrite(ledAmor,       LOW);
  digitalWrite(ledTristeza,   LOW);
  digitalWrite(ledMelancolia, LOW);
  digitalWrite(ledAlegria,    LOW);
}

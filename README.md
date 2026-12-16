# Braço robótico V4 + miniesteira | Arduino Uno / Sensor Shield V5.0 / Python / PS4

Projeto integrado, baseado na V3 (0° a 180°), com botão virtual na interface substituindo o sensor de entrada da esteira.

## O que foi acrescentado

- **Esteira:** botão **CUBO NA ENTRADA | INICIAR ESTEIRA** na aba **Esteira e sensor**.
- **Relé:** módulo de entrada IN no Arduino **D10**. O relé fecha os contatos COM/NO e liga o motor DC alimentado por sua própria fonte de **6 V**.
- **Sensor final:** módulo infravermelho HW-201, saída OUT no Arduino **D11**. Quando detecta o cubo, o relé desliga automaticamente.
- **Parada manual:** botão PARAR ESTEIRA. O botão global PARAR MOVIMENTOS também desliga a esteira.
- **Segurança de firmware:** bloqueio quando a saída está ocupada; parada após 15 s sem detecção; desligamento se o PC deixar de mandar keepalive por 3,5 s; rearme manual após falha.
- A esteira **não liga automaticamente** ao ligar o Arduino, nem quando uma sequência gravada do braço começa a tocar.
- Quatro servos e gravação de até 100 posições na EEPROM permanecem no projeto; o protocolo agora é V4, mas **a estrutura V3 da EEPROM é preservada**, sem apagar posições anteriores ao instalar o V4.

## Arquivos principais

- `arduino/Braco_Robotico_V4/Braco_Robotico_V4.ino`: **envie este firmware ao Arduino para operar Python + esteira + braço**.
- `arduino/TESTE_ESTEIRA_D10_D11/TESTE_ESTEIRA_D10_D11.ino`: teste isolado do relé/sensor, **substitui temporariamente** o firmware principal.
- `pc/app.py`: GUI com abas movimento manual, sequências, PS4, **esteira e sensor**, diagnóstico.
- `Executar_Windows.bat`: executa no Python 3.12 explicitamente.
- `Instalar_Windows.bat`: instala `pyserial` e `pygame` no Python 3.12.
- `Diagnosticar_PS4.bat`: teste independente do joystick Bluetooth.
- `LIGACOES.md`: ligações e alimentação, leia antes de energizar o motor.
- `PROTOCOLO.md`: comandos ASCII e respostas da esteira.

## Instalar no Windows

1. Extraia o ZIP **inteiro** para uma nova pasta, sem misturar com outras versões.
2. Abra `arduino/Braco_Robotico_V4/Braco_Robotico_V4.ino` na Arduino IDE.
3. Selecione a placa **Arduino Uno**, a porta COM correspondente e clique em **Carregar**.
4. Rode `Instalar_Windows.bat` uma única vez, se for necessário instalar dependências.
5. Rode `Executar_Windows.bat`. Clique em Conectar Arduino. A resposta esperada é `HELLO,4,4,100`.
6. Abra a aba **Esteira e sensor**. Sem o motor ligado à fonte, teste primeiro a resposta do sensor e o LED/clique do relé.
7. Só depois ligue a fonte do motor de 6 V. Retire o cubo do final, ponha na entrada e clique em **CUBO NA ENTRADA | INICIAR ESTEIRA**.
8. Ajuste a sensibilidade do HW-201 para detectar o cubo e não a superfície da esteira.

## Lógica

1. Esteira em `PRONTA` e sensor final livre → botão da interface solicita START.
2. Arduino energiza relé, estado `RODANDO`.
3. HW-201 detecta cubo por pelo menos 70 ms → Arduino desenergiza relé, estado `SAIDA_OCUPADA`.
4. Quando o cubo é retirado e sensor fica livre, estado volta a `PRONTA`.
5. Sem detecção após 15 segundos ou sem sinal do PC por 3,5 segundos → estado `FALHA`; verificar a esteira e clicar **Rearmar após falha**.

## Importante

- O módulo de relé usual é de **5 V na entrada VCC**. O **motor de 6 V** tem fonte separada nos **contatos COM/NO** do relé; **nunca** ligar motor de 6 V diretamente ao Arduino ou aos pinos D10/D11.
- Muitos módulos de relé acionam com sinal **LOW**. O firmware usa `const uint8_t RELE_ATIVO = LOW;`. Se o seu módulo for ativo em HIGH, altere a constante para `HIGH`, com o motor desconectado durante os testes.
- O HW-201 costuma ser ativo em **LOW**. Se o seu módulo tiver comportamento diferente, altere `SENSOR_ATIVO` no .ino.
- Com a Sensor Shield V5.0 usando **fonte regulada de 5 V** no borne e jumper **SEL removido**, a linha `V` dos conectores digitais (incluindo D10/D11) é alimentada por essa fonte. O USB alimenta o Arduino e permite controle Python. Confirme VCC/GND no multímetro e letras G/V/S na placa.
- Para SG90, não confunda os limites de **comando** 0–180° com o curso mecânico seguro do braço.
- O relé apenas **liga/desliga**: não faz controle PWM de velocidade.
- O botão de entrada é **virtual e manual**: o sistema só detecta automaticamente a **chegada** do cubo à ponta final.
- O mecanismo de parada no software não substitui uma **chave física** para desligar a fonte de 6 V do motor e a alimentação dos servos.
- Contatos de relé podem sofrer arco com motores DC. Use diodo de roda livre em paralelo ao motor (catodo no positivo do motor, anodo no negativo), dimensionado para a corrente, e confirme a capacidade nominal do relé para cargas DC e corrente de partida do motor.

## Sem fonte / durante testes

Não execute os quatro SG90 simultaneamente pelo USB do Arduino. O sketch `TESTE_ESTEIRA_D10_D11.ino` permite diagnosticar só a esteira, com a alimentação do motor desligada até confirmar o acionamento do relé.


---

## Contexto

Braço robótico didático de 4 eixos com esteira instrumentada, desenvolvido na UNIFEI, Campus Itabira, com o apoio do Prof. Paulo Márcio e de Dean, para demonstrações em escolas e divulgação do SSCS Arduino Contest. A pasta `estrutura-esteira/` traz os arquivos de corte a laser da caixa da esteira (SVG do Makercase e projeto LightBurn). O relatório técnico descreve o projeto completo.

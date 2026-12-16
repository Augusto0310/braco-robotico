# Teste com apenas um SG90 alimentado pelo USB

- Arduino Uno + Sensor Shield V5.0; cabo USB do computador.
- **Só um SG90 ligado fisicamente**, sem carga mecânica, com engrenagem e haste livres. Mesmo um SG90 pode puxar corrente excessiva se travar.
- Jumper **SEL INSTALADO** apenas quando **NÃO HÁ fonte externa** ligada ao borne da Shield.
- SG90: marrom=G, vermelho=V, laranja=S.
- Base D3; Ombro D5; Cotovelo D6; Garra D9. Desligue USB ANTES de trocar o conector de porta.
- O software pode comandar 0–180 graus, mas nem todo servo e nem todo braço mecânico percorrem essa faixa fisicamente. Interrompa ao primeiro sinal de esforço/ruído.
- O código de teste desliga o sinal (detach) após cada ciclo: a articulação deve estar desacoplada para não cair.
- **Não execute os 4 SG90 juntos pelo USB.** Para operação do braço com todos, use fonte 5 V regulada de corrente adequada, jumper SEL removido e GND comum.
- O comando X interrompe o teste por software, mas não desliga a alimentação física; desconectar o USB é a medida para remover energia durante o teste.

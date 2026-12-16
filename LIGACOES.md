# Ligações Arduino Uno + Sensor Shield V5.0 + braço + esteira

| Equipamento | Ligações |
|---|---|
| Servo base | Pino **D3**: sinal S, positivo V (5V externo), GND G |
| Servo ombro | D5, S/V/G |
| Servo cotovelo | D6, S/V/G |
| Servo garra | D9, S/V/G |
| **Módulo relé 5V** | **IN → D10**, **VCC → 5V**, **GND → GND** |
| **HW-201 de saída** | **OUT → D11**, **VCC → 5V**, **GND → GND** |
| Arduino Uno | USB para PC Python |
| Shield / barramento dos servos | Fonte regulada de **5V** nos bornes azuis VCC e GND, **jumper SEL removido** |
| Motor DC da esteira | Fonte própria **6V** passando pelos contatos **COM e NO** do relé |

## Caminho da energia do motor 6V

```
FONTE 6 V (+) -------- [COM DO RELE]
                            |
                         [NO DO RELE] -------- MOTOR (+)
FONTE 6 V (-) ------------------------------- MOTOR (-)
```

Conecte **NO**, não **NC**. Sem acionamento, os contatos ficam abertos e o motor não deve receber alimentação. O módulo do relé não gera 6 V: apenas conecta/desconecta a fonte própria do motor.

Instale um diodo de roda livre em paralelo aos terminais do motor DC, com **catodo (faixa) no positivo** e **anodo no negativo**. O diodo e os contatos do relé devem ser adequados à corrente de partida do motor.

## Alimentação do sensor e relé na Shield

A maioria das Sensor Shield V5.0 alimenta o `V` dos conectores digitais usando o **borne externo VCC/GND** quando o jumper `SEL` está removido. Portanto, mantendo a fonte **regulada de 5V**, o relé e o HW-201 podem compartilhar o barramento G/V dos D10 e D11, desde que estejam dentro da capacidade da fonte e que os conectores suportem a corrente. Confirme com multímetro. Não coloque 6 V nem 9 V nesse borne para esta montagem.

Atenção: relés podem ter **entrada ativa em LOW ou em HIGH**; confirme pelo LED do módulo **com o MOTOR DESCONECTADO**. Firmware padrão usa LOW, configurável no início do código. Se o relé acionar sem comando, desligue a fonte de 6 V imediatamente e revise tipo do módulo, contatos NO/NC e polaridade.

**Não conectar a bobina de um relé avulso ao pino D10**. É obrigatório utilizar um **módulo de relé com circuito de acionamento/transistor** adequado ao Arduino, ou instalar driver apropriado com proteção para a bobina.

## Segurança

- Alterar fiação somente com fontes desligadas.
- A alimentação do motor 6 V não deve depender do pino 5 V do Arduino nem dos pinos de sinal da Sensor Shield.
- **Chave física de desligamento** em série com alimentação de 6 V. Software pode falhar ou relé ficar colado.
- Se o motor não parar em contato com cubo, ajuste potenciômetro e posição do HW-201. O brilho/cor do cubo influencia detecção.
- O driver original do braço continua sem aceleração cinemática: cuidado com batentes do braço de 0–180°.

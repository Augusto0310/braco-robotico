# Protocolo V4 - Arduino Uno, 115200 baud, ASCII + nova linha

## Compatibilidade

- O firmware responde `HELLO,4,4,100` ao inicializar ou receber `HELLO`.
- Os comandos do braço **V3** foram mantidos: `GET`, `P,90,90,90,90`, `STOP`, `PLAY`, `LIMITS,...`, `CLEAR`, `SEQBEGIN,n`, `STEP,...`, `SEQEND`, `LOOP,0/1`, `AUTO,0/1`.
- A EEPROM conserva **layout versão 3**. Não apaga gravações V3 ao atualizar para V4.

## Novos comandos da esteira

| Comando | Ação |
|---|---|
| `BELT,STATUS` | Consulta relé/sensor/estado |
| `BELT,START` | Simula cubo na entrada e liga o relé, se saída livre |
| `BELT,STOP` | Desliga relé imediatamente pelo firmware |
| `BELT,RESET` | Rearma uma falha, sem ligar o motor |
| `BELT,KEEPALIVE` | Mantém habilitação por 3,5 s enquanto a esteira está rodando; GUI envia periodicamente |
| `GET` | Retorna STATE do braço **e** BELTSTATE da esteira |
| `STOP` | Para sequências do braço **e** desliga esteira |

## Respostas da esteira

- `BELTSTATE,PRONTA,0,0`: parada, sensor livre.
- `BELTSTATE,RODANDO,0,1234`: ligada, com tempo decorrido em milissegundos.
- `BELTSTATE,SAIDA_OCUPADA,1,0`: parada, cubo detectado.
- `BELTSTATE,FALHA,0,0`: parada por falha; precisa de `BELT,RESET`.
- `OK,BELT,START`, `OK,BELT,STOP`, `OK,BELT,RESET`, `OK,BELT,JA_RODANDO`.
- `ERR,BELT,SAIDA_OCUPADA`, `ERR,BELT,REARME_NECESSARIO`, `ERR,BELT,COMANDO`.
- Eventos: `EVENT,BELT,CUBO_CHEGOU`, `EVENT,BELT,TEMPO_ESGOTADO`, `EVENT,BELT,COMUNICACAO_PERDIDA`.

Em todos os casos, o relé inicia **DESLIGADO** quando o Arduino reinicia. O botão virtual só inicia a esteira quando o sensor final está livre, e o firmware executa a parada independentemente da interface Python.

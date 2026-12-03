-- Comeca a transacao: tudo daqui ate o COMMIT e uma coisa so
BEGIN;

-- Bruno recebe 500 (ainda provisorio)
UPDATE contas SET saldo = saldo + 500 WHERE cpf = '22222222222';

-- Ana ficaria com -400: o banco recusa
UPDATE contas SET saldo = saldo - 500 WHERE cpf = '11111111111';

-- Tenta confirmar
COMMIT;

-- Mostra os saldos
SELECT titular, saldo FROM contas ORDER BY id;
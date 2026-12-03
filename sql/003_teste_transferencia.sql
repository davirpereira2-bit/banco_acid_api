BEGIN;

-- 1. Tira de Ana
UPDATE contas SET saldo = saldo - 30 WHERE cpf = '11111111111';

-- 2. Coloca em Bruno
UPDATE contas SET saldo = saldo + 30 WHERE cpf = '22222222222';

-- 3. Registra a operacao e guarda o id dela em :transacao_id
INSERT INTO transacoes (chave_idempotencia, tipo, valor)
VALUES (gen_random_uuid(), 'transferencia', 30)
RETURNING id AS transacao_id \gset

-- 4. Registra a saida e a entrada no extrato
INSERT INTO lancamentos (transacao_id, conta_id, valor) VALUES
    (:transacao_id, (SELECT id FROM contas WHERE cpf = '11111111111'), -30),
    (:transacao_id, (SELECT id FROM contas WHERE cpf = '22222222222'),  30);

-- 5. Confirma tudo
COMMIT;

-- Mostra os saldos
SELECT titular, saldo FROM contas ORDER BY id;

-- Mostra o extrato
SELECT c.titular, t.tipo, l.valor
FROM lancamentos l
JOIN contas c     ON c.id = l.conta_id
JOIN transacoes t ON t.id = l.transacao_id
ORDER BY l.id;
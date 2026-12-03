-- Ou cria todas as tabelas, ou nenhuma
BEGIN ;



CREATE TABLE contas (
    -- Numero gerado automaticamnete 1, 2 , 3 
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- NOT NULL = obrigatorio
    titular TEXT NOT NULL,
    -- UNIQUE = nao repete | CHECK = exatamente 11 numeros
    cpf VARCHAR(11) NOT NULL UNIQUE CHECK (cpf ~ '^[0-9]{11}$'),
    -- Comeca em 0 e nunca fica negativo
    saldo NUMERIC(15,2) NOT NULL DEFAULT 0 CHECK (saldo >= 0),
    -- Data e hora automaticas
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);



-- TABELA 2 : cada operacao realizada
CREATE TABLE transacoes (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- Codigo unico do pedido: impede pagamento duplicado
    chave_idempotencia UUID NOT NULL UNIQUE,
    -- So aceita estes tres tipos
    tipo TEXT NOT NULL CHECK (tipo IN ('deposito', 'saque', 'transferencia')),
    -- Precisa ser maior que zero
    valor NUMERIC(15,2) NOT NULL CHECK (valor > 0),
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now()

);

-- TABELA 3 : extrato (negativo = saiu , positivo = entrou)
CREATE TABLE lancamentos (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- REFERENCES = a transacao e a conta precisam existir
    transacao_id BIGINT NOT NULL REFERENCES transacoes(id),
    conta_id BIGINT NOT NULL REFERENCES contas(id),
    valor NUMERIC(15,2) NOT NULL CHECK (valor <> 0)
);

-- Deixa a consulta do extrato mais rapida
CREATE INDEX idx_lancamentos_conta ON lancamentos (conta_id, id DESC);

-- Confirma tudo
COMMIT;



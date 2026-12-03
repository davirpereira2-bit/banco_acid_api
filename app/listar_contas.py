from app.conexao import conectar

# O with fecha a conexao sozinho no final
with conectar() as conexao:
    contas = conexao.execute(
        "SELECT titular, saldo FROM contas ORDER BY id"
    ).fetchall()

# Cada linha do banco vira um par: titular e saldo
for titular, saldo in contas:
    print(f"{titular}: R$ {saldo}")
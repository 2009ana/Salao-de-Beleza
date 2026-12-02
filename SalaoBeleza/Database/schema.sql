

CREATE TABLE IF NOT EXISTS "Clientes" (
    "Id" SERIAL PRIMARY KEY,
    "Nome" VARCHAR(100) NOT NULL,
    "Telefone" VARCHAR(20),
    "Email" VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS "Servicos" (
    "Id" SERIAL PRIMARY KEY,
    "Nome" VARCHAR(100) NOT NULL,
    "Preco" NUMERIC(18,2) NOT NULL,
    "DuracaoMinutos" INT NOT NULL
);

CREATE TABLE IF NOT EXISTS "Agendamentos" (
    "Id" SERIAL PRIMARY KEY,
    "ClienteId" INT NOT NULL,
    "ServicoId" INT NOT NULL,
    "DataHora" TIMESTAMP WITH TIME ZONE NOT NULL,
    "Status" VARCHAR(20) NOT NULL DEFAULT 'Pendente',

    CONSTRAINT "FK_Agendamentos_Clientes"
        FOREIGN KEY ("ClienteId")
        REFERENCES "Clientes"("Id")
        ON DELETE CASCADE,

    CONSTRAINT "FK_Agendamentos_Servicos"
        FOREIGN KEY ("ServicoId")
        REFERENCES "Servicos"("Id")
        ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS "IX_Agendamentos_ClienteId"
ON "Agendamentos" ("ClienteId");

CREATE INDEX IF NOT EXISTS "IX_Agendamentos_ServicoId"
ON "Agendamentos" ("ServicoId");

CREATE INDEX IF NOT EXISTS "IX_Agendamentos_DataHora"
ON "Agendamentos" ("DataHora");

INSERT INTO "Clientes" ("Nome", "Telefone", "Email")
VALUES
('Maria Silva', '(11) 98765-4321', 'maria.silva@email.com'),
('Ana Oliveira', '(11) 91234-5678', 'ana.oliveira@email.com')
ON CONFLICT DO NOTHING;



INSERT INTO "Servicos" ("Nome", "Preco", "DuracaoMinutos")
VALUES
('Corte Feminino', 80.00, 45),
('Escova / Penteado', 60.00, 30),
('Manicure e Pedicure', 50.00, 60)
ON CONFLICT DO NOTHING;
 
CREATE TABLE IF NOT EXISTS "Cabeleireiros" (
    "Id" SERIAL PRIMARY KEY,
    "Nome" VARCHAR(100) NOT NULL,
    "Senha" VARCHAR(100) NOT NULL
);

INSERT INTO "Cabeleireiros" ("Senha")
VALUES
('salao123')
ON CONFLICT DO NOTHING;


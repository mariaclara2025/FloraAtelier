-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_Pedido" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "id_cliente" INTEGER NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'Em Análise',
    "total" REAL NOT NULL,
    "custo_total" REAL NOT NULL DEFAULT 0.0,
    "lucro_estimado" REAL NOT NULL DEFAULT 0.0,
    "data" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "feedback" TEXT,
    "feedbackPublicado" BOOLEAN NOT NULL DEFAULT false,
    CONSTRAINT "Pedido_id_cliente_fkey" FOREIGN KEY ("id_cliente") REFERENCES "Usuario" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_Pedido" ("custo_total", "data", "id", "id_cliente", "lucro_estimado", "status", "total") SELECT "custo_total", "data", "id", "id_cliente", "lucro_estimado", "status", "total" FROM "Pedido";
DROP TABLE "Pedido";
ALTER TABLE "new_Pedido" RENAME TO "Pedido";
CREATE TABLE "new_Produto" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "descricao" TEXT,
    "preco" REAL NOT NULL DEFAULT 0.0,
    "preco_manual" BOOLEAN NOT NULL DEFAULT false,
    "custo_producao" REAL NOT NULL DEFAULT 0.0,
    "margem_lucro" REAL NOT NULL DEFAULT 0.0,
    "tempo_montagem_min" INTEGER NOT NULL DEFAULT 0,
    "imagem" TEXT,
    "tamanho" TEXT,
    "cor_principal" TEXT,
    "tipo" TEXT NOT NULL,
    "ativo" BOOLEAN NOT NULL DEFAULT true
);
INSERT INTO "new_Produto" ("cor_principal", "custo_producao", "descricao", "id", "imagem", "margem_lucro", "nome", "preco", "preco_manual", "tamanho", "tempo_montagem_min", "tipo") SELECT "cor_principal", "custo_producao", "descricao", "id", "imagem", "margem_lucro", "nome", "preco", "preco_manual", "tamanho", "tempo_montagem_min", "tipo" FROM "Produto";
DROP TABLE "Produto";
ALTER TABLE "new_Produto" RENAME TO "Produto";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;

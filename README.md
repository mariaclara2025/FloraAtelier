# 💐 Flora Atelier — Sistema de E-commerce & Engenharia de Produção

Sistema web completo desenvolvido para gestão de um ateliê de flores artesanais em chenille. A plataforma integra uma **vitrine virtual para clientes** com um **módulo administrativo de engenharia de produção e finanças**, calculando custos reais de fabricação em cascata, controlando estoque automaticamente e gerando relatórios gerenciais em PDF.

---

## ✨ Funcionalidades Principais

### 🛍️ Módulo do Cliente (Vitrine & Pedidos)
- **Autenticação e Perfis:** Cadastro e login com controle de sessão (`Cliente` e `Administrador`).
- **Catálogo Interativo:** Busca por nome, filtro por categoria e faixa de preço, além de carrossel com avaliações aprovadas.
- **Carrinho e Checkout Integrado:**
  - Registro do pedido com *snapshot* financeiro (preserva o custo e o preço exatos do momento da venda).
  - Baixa automática dos insumos no estoque conforme a ficha técnica dos buquês vendidos.
  - Geração automática de mensagem formatada com resumo do pedido para envio direto via **WhatsApp**.
- **Acompanhamento & Feedback:** Consulta do status do pedido em tempo real e envio de avaliação após a conclusão.

### 📊 Módulo Administrativo & Engenharia de Produção
- **Gestão de Insumos (`/insumos`):** Controle de matérias-primas (hastes, arames, fitas, embalagens), cálculo automático de custo unitário e controle de saldo disponível.
- **Ficha Técnica de Flores (`/flores`):** Montagem de receitas por flor combinando insumos e tempo de confecção (mão de obra calculada pelo valor/hora configurado).
- **Precificação Automática de Buquês (`/precificacao`):**
  - Cálculo de custo total (flores + embrulhos/extras + tempo de montagem) e sugestão de preço com base na margem de lucro desejada.
  - **Recálculo em Cascata:** Alterações no preço de insumos, valor/hora ou margem padrão atualizam automaticamente todos os produtos vinculados (exceto itens com preço manual fixo).
- **Vitrine & Catálogo (`/dashboard` e `/novo_produto`):** Edição rápida de produtos, upload de imagens e exclusão segura (*Soft Delete* para itens com histórico de vendas).
- **Controle Financeiro e Relatórios (`/custos` e `/relatorio.pdf`):** Lançamento de despesas operacionais, painel de faturamento, custo de produção, lucro líquido e exportação de relatórios semanais e mensais em PDF.
- **Moderação de Feedbacks (`/admin/feedbacks`):** Aprovação ou ocultação de depoimentos de clientes na vitrine pública.

---

## 🛠️ Tecnologias Utilizadas

- **Backend:** Node.js, Express, Express-Session
- **Banco de Dados & ORM:** SQLite, Prisma ORM
- **Frontend:** HTML5, EJS (Embedded JavaScript Templates), Tailwind CSS
- **Relatórios:** Geração dinâmica de PDF no servidor (`relatorioPdf.js`)

---

## 📁 Estrutura do Projeto

```text
FloraAtelier/
├── prisma/
│   ├── schema.prisma          # Modelagem do banco de dados
│   └── migrations/            # Histórico de migrações
├── public/                    # Arquivos estáticos (CSS, imagens, assets)
├── src/
│   ├── server.js              # Rotas, middlewares e configuração do servidor Express
│   └── services/
│       ├── financeiro.js      # Lógica de precificação, recálculo em cascata e resumo financeiro
│       ├── pedidos.js         # Criação de pedidos, snapshot financeiro e baixa de estoque
│       └── relatorioPdf.js    # Geração dos relatórios financeiros semanais e mensais
├── views/                     # Telas HTML/EJS (Vitrine e Painel Administrativo)
├── package.json
└── README.md

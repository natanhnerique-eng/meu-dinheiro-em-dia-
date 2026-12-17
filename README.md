# Meu Dinheiro em Dia

Sistema de organização financeira para **pessoa física e empresários**, em um único
arquivo (`index.html`, HTML/CSS/JavaScript puro, sem build). Funciona no Android e
no computador, direto pelo navegador.

> **Importante:** o Meu Dinheiro em Dia é uma ferramenta de **organização**.
> Ele **não guarda dinheiro, não recebe depósitos e não realiza pagamentos
> bancários**. Ele serve para acompanhar e planejar suas finanças.

## Segurança

- **Nunca** pede número de cartão, CVV, senha do banco ou acesso à conta bancária.
  Cartões são cadastrados só pelo **nome do banco** (crédito/débito e limite).
- O login é **local**: nome, e-mail e um PIN que ficam **só neste aparelho**
  (não é uma conta online). Serve para não abrir direto nos seus números.
- Todos os dados ficam no **localStorage do navegador** deste aparelho.
  Nada é enviado para servidor nenhum nesta versão.
- Use o **backup** (Adicionar → Backup) para exportar/importar seus dados em
  arquivo `.json`, principalmente antes de trocar de celular.

## O que está implementado

### Acesso e navegação
- Tela de boas-vindas + login local (nome/e-mail + PIN de 4 a 6 números).
- Tela inicial de escolha com duas áreas: **Minhas Finanças** (pessoal) e
  **Meu Negócio** (empresarial). **Nenhum valor aparece nessa tela nem nos
  cards de opção** — saldo e totais só aparecem dentro da área/página aberta.
- Cada área abre como **tela própria em tela cheia por cima** da inicial
  (como página de produto), com cabeçalho e botão voltar; dentro dela, cada
  opção (Lançamentos, Contas, Cartões, Boletos, Dívidas, Evolução,
  Relatórios, Clientes, Fornecedores) abre **sua própria página por cima**,
  com transição suave. O botão voltar do navegador/celular fecha a página
  aberta (rotas por hash, ex.: `#/negocio/boletos`).
- **Lembra a última área acessada** (selo na tela de escolha) após
  sair/entrar ou atualizar a página.
- Navegação inferior dentro da área aberta: Início, Lançamentos,
  **Adicionar** (botão central), Contas e Dívidas.
- Acessibilidade/toque: alvos de toque maiores, foco visível, ícones SVG,
  respeito a "reduzir movimento", tecla Esc fecha janelas, mostrar/ocultar PIN.
- Visual profissional azul-marinho/preto/verde, **modo escuro** (e claro),
  responsivo para celular e computador.

### Minhas Finanças (pessoa física)
- Receitas e despesas com **saldo atualizado automaticamente**.
- **Categorias personalizadas** (água, luz, internet, alimentação… — crie as suas).
- Data completa (dia/mês/ano) e **histórico de movimentações** com busca e filtros.
- **Excluir tudo** em Lançamentos (nas duas áreas): apaga só os lançamentos
  da área aberta, com confirmação digitando EXCLUIR e opção de exportar
  backup antes; cartões, dívidas, boletos, MEI e cadastros ficam intactos.
- **Evolução financeira por mês e ano**, com filtro por ano, botão
  "Ver evolução", gráfico de barras e tabela mês a mês.
- **Contas recorrentes** (gera 12 meses) e **despesas parceladas**
  (parcelas distribuídas mês a mês).
- Registro de contas **pagas e pendentes** (com destaque para atrasadas).

### Cartões e bancos
- Cadastro pelo nome do banco, **crédito ou débito**, limite total,
  dia de fechamento e de vencimento.
- **Limite disponível** calculado, barra de uso e **fatura do mês** detalhada.
- **Compras parceladas distribuídas nas faturas** correspondentes.

### Dívidas e financiamentos
- Empréstimo pessoal, **consignado**, **CLT**, financiamento e **carta de crédito**.
- Quantidade de parcelas **inclusive acima de 48** (até 600), valor da parcela,
  vencimentos, parcelas pagas/restantes, barra de progresso e **histórico**.

### Meu Negócio (pessoa jurídica)
- **Contas a pagar e a receber**, com controle de pagamentos (pago/pendente).
- Cadastro de **fornecedores** e **clientes**.
- **Relatórios financeiros** simples: abertos a receber/pagar, boletos
  atrasados e maiores despesas do mês por categoria.
- **Histórico de movimentações empresariais** separado do pessoal.

### MEI (dentro de Meu Negócio)
- Página própria **MEI — DAS e declaração**, abrindo por cima como as outras.
- Começa **zerado**: nada aparece até a pessoa informar a **data de
  abertura/início**; as competências do DAS e os anos da declaração só são
  mostrados **daquela data em diante** (sem meses anteriores como atrasados,
  e sem alertas antes de configurar).
- **DAS mensal**: os meses do ano a partir do início (com filtro por ano), vencimento no
  **dia 20 do mês seguinte** à competência, com prorrogação quando cai em
  sábado/domingo (feriados podem prorrogar também). Valor do DAS **editável**
  (padrão e por mês), marcar pago/pendente/atrasado e **alertas de 7/3/0
  dias** também na tela da área Meu Negócio.
- **Declaração Anual do MEI (DASN-SIMEI)**: registro por ano-base, prazo de
  **31 de maio do ano seguinte**, entregue/pendente/atrasado, data de entrega
  e número do recibo opcional.
- **Limite de faturamento**: campo editável comparado à soma das receitas de
  Meu Negócio no ano, com barra de progresso. Confira o limite vigente no
  Portal do Empreendedor (pode mudar por lei/ano) — o app não fixa valor.
- Links oficiais (nova aba): PGMEI da Receita Federal para emitir o DAS
  (https://www8.receita.fazenda.gov.br/SimplesNacional/Aplicacoes/ATSPO/pgmei.app/Identificacao)
  e Portal do Empreendedor para a declaração
  (https://www.gov.br/empresas-e-negocios/pt-br/empreendedor →
  Já sou MEI → Declaração Anual de Faturamento).
  O app **só acompanha** — não paga o DAS nem envia a declaração, e nunca
  pede senha gov.br. A DASN-SIMEI é da empresa (CNPJ) e não substitui o
  Imposto de Renda da pessoa física, se houver obrigação.

### Gestão de boletos
- Cadastro manual (fornecedor, valor, vencimento, código de barras digitável)
  com **confirmação antes de salvar** e visualização individual.
- **Escanear código de barras** pela câmera quando o navegador suporta
  (`BarcodeDetector`, ex.: Chrome no Android); onde não suporta, o app avisa e
  oferece o cadastro manual — sem promessa falsa.
- Resumos: vence hoje, próximos 7 dias e próximos 30 dias (mês).
- **Alertas com 7, 3 e 0 dias** de antecedência na tela inicial.
- Identificação de **boletos atrasados**, filtros por fornecedor/código,
  situação e ordenação (vencimento/valor/fornecedor), filtro
  **"Ver somente atrasados"** e **histórico de boletos pagos**.

### Avaliação do app (feedback)
- Página **Avaliar o app** (tela inicial, opções da área e botão Adicionar),
  com **1 a 5 estrelas** tocáveis, comentário livre e nome opcional; um
  convite discreto aparece depois de algum uso (dá para dispensar).
- A avaliação **fica salva só no aparelho de quem avaliou**, com data, e
  aparece na área do administrador **daquele aparelho**, com a média de
  estrelas. Há botão **Copiar avaliação** para a pessoa compartilhar o texto
  por conta própria, se quiser. **Nada é enviado automaticamente** para
  ninguém — receber avaliações de outros aparelhos exige servidor/conta
  online (próximo passo).

### Área do administrador (modo adm local)
- Acesso discreto na tela inicial (**Área do administrador**), **restrito ao
  criador**: para ativar o adm em um aparelho é preciso o **código de
  ativação** que só o criador conhece (no código-fonte fica apenas o hash
  SHA-256 dele, nunca o código em texto puro). Sem o código, não dá para
  criar PIN nem entrar — tentativas erradas geram espera crescente. Depois
  de ativado, o acesso é por um **PIN próprio** guardado só neste aparelho
  (hash local; sem recuperação por e-mail). Sair do app bloqueia o adm.
  Quem já tinha PIN criado continua entrando normalmente.
- Dentro: **estatísticas do aparelho** (lançamentos por área, cartões,
  dívidas, boletos, clientes/fornecedores, MEI configurado ou não,
  avaliações e média), **avaliações salvas** (com excluir), ligar/desligar
  funções simples (mostrar/ocultar a área MEI, convite de avaliação, tema
  padrão), **exportar/importar backup**, trocar o PIN e **limpar dados de
  teste** com confirmação forte (digitar LIMPAR) — por padrão mantém login,
  PIN do adm e avaliações; apagar cada um deles é opção separada.
- **Limite importante:** é um adm **local**. Controlar usuários de verdade
  (ver quem usa, liberar/bloquear pessoas, assinaturas/monetização) exige
  **conta online/servidor** — próximo passo documentado abaixo, ainda não
  implementado.

### Compatibilidade
- Lê os dados da versão anterior (`mded_entries_v1` / `mded_theme_v1` no
  localStorage) e importa os lançamentos antigos automaticamente, uma vez.

## Como rodar

Abra o `index.html` no navegador — ou sirva a pasta:

```bash
python3 -m http.server 8000
# depois abra http://localhost:8000
```

Não precisa instalar nada.

## Como publicar depois (quando quiser)

- **Vercel Hobby (grátis):** importe este repositório do GitHub na Vercel;
  como é um site estático de arquivo único, não há comando de build.
- **GitHub Pages:** Settings → Pages → publicar a partir da branch `main`.
- **Aplicativo Android (futuro):** empacotar o site (ex.: PWA/TWA ou Capacitor)
  reaproveitando o mesmo código.

## Próximos passos (ainda não implementados)

Estes itens fazem parte do plano, mas **não estão prontos** nesta versão:

- [ ] Conta online de verdade (cadastro/login em servidor) e sincronização
      entre aparelhos — hoje o login e os dados são só locais.
- [ ] Permitir que outras pessoas usem o sistema com seus próprios dados
      (depende do item acima).
- [ ] Adm de verdade no servidor (controlar usuários, liberar/bloquear,
      assinaturas) e **receber as avaliações/feedbacks de todos os
      aparelhos** num painel só — hoje o adm e as avaliações são locais.
- [ ] Notificações push de vencimento (hoje os alertas aparecem ao abrir o app).
- [ ] Leitura automática de valor/vencimento a partir do código de barras
      (hoje o escaneamento lê o código; valor e vencimento você confirma).
- [ ] Relatórios avançados/exportação (PDF/planilha) e fluxo de caixa projetado.
- [ ] Transformar em aplicativo Android publicado na loja.
- [ ] Estudar monetização/assinaturas (só faz sentido com conta online).

## Tecnologia

HTML, CSS e JavaScript puros em um arquivo só. Sem dependências, sem build.
Dados em `localStorage` (chave `mded_v2_state`).

# Meu Dinheiro em Dia

Sistema de organização financeira para **pessoa física e empresários**
(HTML/CSS/JavaScript puro, sem build). Funciona no Android e no computador,
direto pelo navegador — e pode ser **instalado como aplicativo (PWA)** na
tela inicial do celular.

> **Regras do criador:** o app é **totalmente gratuito**, **não pede dados
> de cartão de ninguém** (número, CVV ou senha) e **não pede informações
> pessoais** (sem e-mail, documento ou telefone dos usuários). Os dados
> financeiros de cada pessoa ficam **só no aparelho dela**.

> **Importante:** o Meu Dinheiro em Dia é uma ferramenta de **organização**.
> Ele **não guarda dinheiro, não recebe depósitos e não realiza pagamentos
> bancários**. Ele serve para acompanhar e planejar suas finanças.

## Segurança

- **Totalmente gratuito:** sem assinatura, sem cobrança, sem anúncios pagos.
- **Nunca** pede dados de cartão de ninguém (número, CVV ou senha), senha do
  banco ou acesso à conta bancária. Cartões são cadastrados só pelo **nome
  do banco** (crédito/débito e limite).
- **Nenhuma informação pessoal:** o acesso é **local**, só com um apelido
  opcional (para aparecer na tela) e um PIN que ficam **só neste aparelho**
  — sem e-mail, documento ou telefone, e sem conta online.
- Todos os dados financeiros ficam no **localStorage do navegador** deste
  aparelho e não são enviados a servidor nenhum. A única exceção futura,
  se o criador configurar o Supabase (abaixo), é a **avaliação anônima**
  (estrelas + comentário, sem nome/e-mail).
- Use o **backup** (Adicionar → Backup) para exportar/importar seus dados em
  arquivo `.json`, principalmente antes de trocar de celular.

## O que está implementado

### Acesso e navegação
- Tela de boas-vindas + acesso local (apelido opcional + PIN de 4 a 6 números, sem e-mail nem dados pessoais).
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
- **Clientes**: lista com busca e resumo (total a receber, já recebido,
  contas atrasadas); cada cliente mostra quanto ainda deve, quanto já
  pagou e quantas contas tem. Abrir o cliente mostra as contas a receber
  pendentes (com vencimento/atraso) e recebidas, com botão de **nova conta
  a receber já vinculada**, marcar como recebida, editar e excluir
  (excluir avisa das contas vinculadas e deixa manter os lançamentos no
  histórico). Só o nome é necessário — contato é opcional, sem documento.
- **Fornecedores**: o mesmo, espelhado para contas a pagar, incluindo os
  **boletos daquele fornecedor** na tela dele (acompanhados à parte para
  não contar o mesmo valor duas vezes). Lançamentos e boletos antigos são
  vinculados ao cadastro pelo nome automaticamente, sem apagar nada.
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
  com **1 a 5 estrelas** tocáveis e comentário livre — **anônima: sem nome,
  sem e-mail, sem nenhuma informação pessoal** (a tela pede para não colocar
  dados pessoais no comentário). Um convite discreto aparece depois de
  algum uso (dá para dispensar).
- **Comentários públicos na tela inicial:** a tela inicial mostra a seção
  **Avaliações de quem usa** com média de estrelas, total de avaliações e
  os comentários mais recentes (só estrelas + comentário + data, anônimos).
  Se o Supabase estiver pausado/indisponível, a seção some sem quebrar o
  app. Só o administrador apaga comentários.
- A avaliação também fica salva no aparelho de quem avaliou e aparece na
  área do administrador **daquele aparelho**, com botão **Copiar avaliação**.
- **Centralizado no Supabase gratuito do criador:** avaliar envia a
  avaliação anônima (só estrelas + comentário) para a tabela `avaliacoes`;
  qualquer pessoa lê os comentários na tela inicial e só o adm apaga.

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

## Instalar como aplicativo (PWA)

O app é um **PWA instalável**: `manifest.webmanifest`, `sw.js` (service
worker com cache para abrir offline, sempre buscando a versão nova quando
há internet) e ícones (`icon.svg`, `icon-192.png`, `icon-512.png`).

- **Android/Chrome:** abra o link, toque no card **Instalar app** na tela
  inicial (quando o navegador oferece) ou no menu **⋮ → Instalar app**.
- **iPhone/Safari:** toque em **Compartilhar → Adicionar à Tela de Início**.
- Depois de instalado, abre em tela cheia, com ícone próprio, e funciona
  offline com os dados salvos no aparelho. Continua totalmente gratuito.

## Avaliações centralizadas com Supabase (grátis) — ligado ao projeto do criador

Para o criador **receber as avaliações de todos os aparelhos** na área adm
(sem WhatsApp e sem custo), o caminho preparado é o **Supabase** (plano
gratuito). A integração já está no código, desligada enquanto as constantes
estiverem vazias. Passo a passo:

1. Criar conta gratuita em https://supabase.com e um projeto novo
   (plano Free; atenção: projeto grátis pausa após ~1 semana sem uso e
   precisa ser reativado no painel — nada se perde).
2. No painel: **SQL Editor → New query**, colar o arquivo
   `supabase-avaliacoes.sql` deste repositório e clicar em **Run**.
   Ele cria a tabela `avaliacoes` (só `estrelas`, `comentario`, `criado_em`
   — **sem nome, e-mail ou IP**) com RLS: qualquer pessoa pode **enviar e
   ler** (comentários públicos na tela inicial), só o administrador
   autenticado pode **apagar**.
3. Em **Authentication → Users**, criar o usuário administrador
   (e-mail + senha do criador). É esse login que a área adm usa para
   ler/apagar avaliações online.
4. Em **Settings → API**, copiar a **Project URL** e a **anon/public key**
   e preencher `SUPABASE_URL` e `SUPABASE_ANON_KEY` no topo do script em
   `index.html`. **Nunca** colocar a `service_role` key no app.
5. Republicar (GitHub + Vercel). A partir daí, avaliar envia a avaliação
   anônima ao Supabase, ela aparece **publicamente na tela inicial** do app
   e na **Área do administrador → Avaliações online**, onde só o criador
   apaga.

Os dados financeiros dos usuários **continuam só no aparelho de cada um** —
o Supabase recebe apenas estrelas + comentário da avaliação.

## Como publicar depois (quando quiser)

- **Vercel Hobby (grátis):** importe este repositório do GitHub na Vercel;
  é um site estático, sem comando de build. Publique **todos** os arquivos
  (`index.html`, `manifest.webmanifest`, `sw.js`, `icon.svg`,
  `icon-192.png`, `icon-512.png`) para o PWA funcionar.
- **GitHub Pages:** Settings → Pages → publicar a partir da branch `main`.
- **Aplicativo Android (futuro):** empacotar o site (ex.: PWA/TWA ou Capacitor)
  reaproveitando o mesmo código.

## Próximos passos (ainda não implementados)

Estes itens fazem parte do plano, mas **não estão prontos** nesta versão:

- [ ] Conta online de verdade (cadastro/login em servidor) e sincronização
      entre aparelhos — hoje o login e os dados são só locais.
- [ ] Permitir que outras pessoas usem o sistema com seus próprios dados
      (depende do item acima).
- [ ] Adm de verdade no servidor (controlar usuários, liberar/bloquear) —
      hoje o adm é local. **Avaliações centralizadas já estão preparadas**
      via Supabase gratuito, já ligado ao projeto do criador (URL + publishable key no app); falta só o criador rodar os GRANTs do SQL e criar o usuário adm no Auth
      as constantes (ver seção acima). Assinaturas/monetização **não** fazem
      parte do plano: o app é totalmente gratuito.
- [ ] Notificações push de vencimento (hoje os alertas aparecem ao abrir o app).
- [ ] Leitura automática de valor/vencimento a partir do código de barras
      (hoje o escaneamento lê o código; valor e vencimento você confirma).
- [ ] Relatórios avançados/exportação (PDF/planilha) e fluxo de caixa projetado.
- [ ] Transformar em aplicativo Android publicado na loja.
- ~~Monetização/assinaturas~~ — fora do plano: o app é **totalmente gratuito**.

## Tecnologia

HTML, CSS e JavaScript puros, sem dependências e sem build: `index.html`
(app), `manifest.webmanifest` + `sw.js` + ícones (PWA instalável/offline) e
`supabase-avaliacoes.sql` (avaliações anônimas centralizadas, quando o
criador configurar). Dados financeiros em `localStorage`
(chave `mded_v2_state`), só no aparelho de cada pessoa.

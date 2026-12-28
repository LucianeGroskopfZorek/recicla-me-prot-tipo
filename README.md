# Recicla-me

> **Reciclar é transformar o futuro**

Protótipo web clicável, *mobile-first*, desenvolvido para apoiar a coleta de lixo domiciliar (lixo comum) e a coleta seletiva em **Canoinhas/SC**.

---

## Vídeo do pitch

https://github.com/user-attachments/assets/6fe2111b-32aa-49fc-8c88-fc892ece59ef

---

## Equipe e reconhecimento

Esta versão do **Recicla-me** foi desenvolvida para concorrer ao **Prêmio INOVA**, pela equipe liderada por **Luciane Grosskopf Zorek**, com a participação de **Willian** e **Jhuan**.

O projeto Recicla-me possui também outra versão, desenvolvida pela equipe **Mateadores do Código** (Canoinhas/SC), sob a liderança de **Luciane Grosskopf Zorek**, com **Nicolas**, **Marcelo** e **Ronald**. Essa versão conquistou o título de **vice-campeã no ranking estadual do Hackathon Jovem Programador 2026**.

![Pódio do Hackathon Jovem Programador 2026, com a equipe Mateadores do Código em 2º lugar](<img width="899" height="1599" alt="Campeões Hackaton 20261" src="https://github.com/user-attachments/assets/89a4cd6a-2994-4ba7-9501-9161d8f06255" />
<img width="1201" height="1600" alt="Campeões Hackaton 2026" src="https://github.com/user-attachments/assets/bf4526e9-9b00-4525-8b05-103bafe4a295" />
)

---

## Sobre o projeto

A coleta de resíduos em Canoinhas/SC tem dias definidos por região, mas ocorre dentro de faixas de horário (**manhã**, das 05:00 às 14:00, e **tarde**, das 15:00 às 23:45), o que faz muitos moradores perderem a passagem do caminhão.

O **Recicla-me** resolve esse problema conectando três perfis em um fluxo simples e demonstrável:

1. **O motorista** registra o início da coleta no roteiro.
2. **Os moradores** cadastrados naquele bairro recebem um aviso visual imediato informando que o caminhão começou a passar.
3. **O gestor** acompanha em tempo real os horários de início das coletas, os cadastros por roteiro/canal e os atendimentos da Secretaria do Meio Ambiente.

---

## Funcionalidades por perfil

### 1. Morador (acesso público, sem login)
- **Início:** apresentação do aplicativo e acesso rápido para cadastro de avisos, consulta de dias e atendimento da Secretaria.
- **Dias de coleta:**
  - **Pelo meu bairro:** campo com busca entre os bairros de Canoinhas/SC. Em bairros atendidos por mais de um roteiro (*Centro*, *Campo d'Água Verde*, *Industrial* e *Jardim Esperança*), exibe um **mapa esquemático interativo** (Áreas A, B, C com cores e padrões distintos para acessibilidade) sincronizado com os cartões.
  - **Pelo dia da coleta:** filtro por tipo (*Lixo comum* / *Coleta seletiva*) e por dia da semana (`Seg` a `Sáb`).
- **Cadastro de avisos:** escolha do bairro/área e seleção de canal entre **WhatsApp**, **E-mail**, **SMS** ou **Notificação no app** (simulação visual), com aceite da LGPD.
- **Avisos:** lista de notificações recebidas com etiqueta do canal e contador de novos avisos no menu inferior.
- **Jogo da separação:** 10 rodadas educativas com ilustrações arrastáveis e 5 lixeiras 3D interativas (*Papel*, *Plástico*, *Vidro*, *Metal* e *Orgânico*), pontuação, 3 vidas e dicas a cada jogada.
- **Fale com a Secretaria do Meio Ambiente:** formulário em 3 passos (tipo de solicitação, local, contato identificado ou denúncia anônima), incluindo agendamento preferencial de poda/material verde com três confirmações e geração de protocolo (`RM-2026-000123`).
- **Mural do Programa Moeda Verde:** tela informativa dentro da área de avisos; o mural atual é demonstrativo e não está conectado a calendário de ações.

### 2. Motorista (área restrita — login simulado)
- Seleção entre **Rota da manhã** (roteiros `001`, `007`, `010`) e **Rota da tarde** (roteiros `002`, `003`, `004`, `005`, `006`, `008`, `009`).
- Visualização em lista e em mapa esquemático (`001` a `010`).
- Botão **Iniciar coleta / Finalizar coleta** com prévia animada de como a notificação chega ao celular do morador e atualização em tempo real das telas de *Avisos* e *Gestor*.

### 3. Gestor — Prefeitura / Empresa (área restrita — login simulado)
- Indicadores de moradores cadastrados, coletas registradas e avisos enviados.
- Gráfico de barras **Moradores por canal de aviso** (*WhatsApp*, *App*, *E-mail*, *SMS*).
- Gestão de **Protocolos da Secretaria** com contadores (*Novos*, *Em análise*, *Respondidos*), filtros por situação e tipo, alteração de status e envio de resposta ao morador.
- Tabela com o horário real de início das coletas e distribuição dos cadastros pelos 10 roteiros (`001` a `010`).

---

## Recursos visuais e técnicos

- **HTML único sem back-end:** `index.html` com React 18 (UMD), Babel Standalone e Tailwind CSS via CDN.
- **Mobile-first e responsivo:** layout em estilo aplicativo centralizado (`max-width: 480px`) no tablet/desktop, áreas seguras (`safe-area-inset`) e áreas de toque mínimas de `44 px`.
- **Modo claro e escuro:** segue a preferência do sistema por padrão, com botão de alternância no cabeçalho, persistência em `localStorage` e variáveis CSS semânticas.
- **Configuração PWA:** manifesto dinâmico (`display: standalone`) e ícone gerado a partir do logotipo oficial.

---

## Estrutura dos arquivos

```text
├── index.html   # Aplicação completa do protótipo Recicla-me
├── logo.png     # Logotipo oficial (Recicla-me — Reciclar é transformar o futuro)
└── README.md    # Documentação do projeto
```

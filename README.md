# Robot Framework E2E Web + API

Projeto de automação de testes com Robot Framework cobrindo fluxos web e API.

## Tecnologias
- Robot Framework
- SeleniumLibrary
- RequestsLibrary
- Python

## Cenários automatizados

### Web
- Login com sucesso
- Login inválido
- Adicionar produto ao carrinho
- Finalizar compra

### API
- Validar listagem de produtos

## Estrutura do projeto
```bash
test/
├── api/
│   └── produtos.robot
└── web/
    ├── login.robot
    ├── carrinho.robot
    └── checkout.robot
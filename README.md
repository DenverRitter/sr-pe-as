# S&R Auto — Projeto Integrador VI-B

**Empresa:** Silveira & Ritter – Peças e Auto Center  
**Desenvolvedor:** Denver Ritter  
**Plataforma:** Android  
**Tecnologias:** Flutter, Dart e SQLite

## 1. Apresentação

O **S&R Auto – Central Automotiva Digital** é um aplicativo móvel para aproximar a Silveira & Ritter de seus clientes, organizar informações de veículos e serviços e apoiar a administração dos atendimentos.

## 2. Documentação da primeira etapa

A proposta, requisitos, público-alvo, tecnologias, modelagem, banco planejado e wireframes estão em `docs/` e `wireframes/`.

- [Objetivo e problema](docs/01-projeto-objetivo-problema.md)
- [Público-alvo e requisitos](docs/02-publico-alvo-requisitos.md)
- [Características e funcionalidades](docs/03-caracteristicas-funcionalidades.md)
- [Tecnologias](docs/04-tecnologias.md)
- [Modelo ER planejado](docs/05-modelo-er.md)
- [Banco local SQLite](docs/06-banco-local-sqlite.md)
- [Design e wireframes](docs/07-design-wireframes.md)
- [Geração do APK](docs/08-geracao-apk.md)
- [Avaliação por pares](docs/09-avaliacao-por-pares.md)
- [Implementação da segunda etapa](docs/10-implementacao-segunda-etapa.md)
- [Checklist de entrega e situação final](docs/11-entrega-final.md)

## 3. Código-fonte

O aplicativo Flutter está organizado em `lib/`:
- `main.dart`: inicialização e tema.
- `database/app_database.dart`: banco SQLite e operações.
- `screens/`: telas de login, cadastro, início, serviços, veículos e agendamentos.

## 4. Funcionalidades implementadas

- Login local com perfis de cliente e administrador.
- Cadastro local de clientes.
- Consulta do catálogo e cadastro administrativo de serviços.
- Cadastro e consulta de veículos.
- Solicitação de agendamento com veículo, serviço, data, horário e observações.
- Consulta dos agendamentos do cliente.
- Gestão administrativa dos status dos agendamentos.
- Consulta de clientes pelo administrador.

## 5. Banco de dados

A implementação atual cria cinco tabelas: `users`, `vehicles`, `services`, `appointments` e `work_orders`. As chaves estrangeiras são habilitadas no SQLite. O modelo implementado está descrito em `docs/10-implementacao-segunda-etapa.md`; a modelagem mais ampla da primeira etapa permanece como planejamento.

## 6. Como executar

Requisitos: Flutter SDK estável, Android Studio/Android SDK e emulador ou dispositivo Android.

```bash
flutter create . --platforms=android
flutter pub get
flutter doctor
flutter run
```

Contas demonstrativas:
- Cliente: `cliente@srauto.com` / `123456`
- Administrador: `admin@srauto.com` / `123456`

## 7. Testes e APK

O workflow `.github/workflows/build-apk.yml` executa `flutter test`, compila o APK em modo release e publica o artefato `sr-auto-apk`. Para obter a versão mais recente, acesse **Actions → Build Android APK → execução mais recente → Artifacts**.

O APK já foi compilado com sucesso em uma execução anterior do workflow. A cada novo commit, o workflow volta a executar os testes e a compilação. O sucesso da compilação confirma a geração do pacote Android, mas não substitui o teste funcional em aparelho ou emulador.

## 8. Limitações conhecidas

Esta versão funciona localmente/offline. API remota, sincronização entre dispositivos, notificações, recuperação de senha e autenticação segura de produção não estão implementadas. As senhas em texto simples e as contas de demonstração são exclusivamente acadêmicas e não devem ser usadas em produção.

## 9. Vídeo demonstrativo

**Pendente:** gravar um vídeo de até dois minutos mostrando a organização do repositório, trechos do código, banco SQLite e aplicativo em execução no emulador. Publicar no YouTube como não listado e inserir o link em `docs/11-entrega-final.md`.

## 10. Identificação

**Projeto:** S&R Auto – Central Automotiva Digital  
**Desenvolvedor:** Denver Ritter  
**Empresa:** Silveira & Ritter – Peças e Auto Center  
**Disciplina:** Projeto Integrador VI-B

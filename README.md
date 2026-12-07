# S&R Auto — Projeto Integrador VI-B

**Empresa:** Silveira & Ritter – Peças e Auto Center  
**Desenvolvedor:** Denver Ritter  
**Plataforma:** Android  
**Etapas:** documentação (primeira etapa) e implementação inicial (segunda etapa)

## 1. Apresentação

O **S&R Auto – Central Automotiva Digital** é um aplicativo móvel para aproximar a Silveira & Ritter de seus clientes, organizar informações de veículos e serviços e apoiar a administração dos atendimentos.

## 2. Documentação da primeira etapa

A proposta, requisitos, público-alvo, tecnologias, modelagem, banco planejado e wireframes continuam disponíveis em `docs/` e `wireframes/`.

- [Nome, objetivo e problema](docs/01-projeto-objetivo-problema.md)
- [Público-alvo e requisitos](docs/02-publico-alvo-requisitos.md)
- [Características e funcionalidades](docs/03-caracteristicas-funcionalidades.md)
- [Tecnologias](docs/04-tecnologias.md)
- [Modelo ER planejado](docs/05-modelo-er.md)
- [Banco local SQLite](docs/06-banco-local-sqlite.md)
- [Design e wireframes](docs/07-design-wireframes.md)
- [Geração do APK](docs/08-geracao-apk.md)
- [Avaliação por pares](docs/09-avaliacao-por-pares.md)
- [Implementação da segunda etapa](docs/10-implementacao-segunda-etapa.md)

## 3. Código-fonte da segunda etapa

O aplicativo foi iniciado em Flutter/Dart, com organização em:

```text
lib/
  main.dart
  database/
    app_database.dart
  screens/
    login_screen.dart
    register_screen.dart
    home_screen.dart
    services_screen.dart
    vehicles_screen.dart
    appointment_form_screen.dart
    appointments_screen.dart
test/
.github/workflows/build-apk.yml
```

### Funcionalidades disponíveis no código
- Login local com perfis cliente e administrador.
- Cadastro local de clientes.
- Consulta de serviços e cadastro de serviços pelo administrador.
- Cadastro e consulta de veículos.
- Solicitação de agendamento com veículo, serviço, data, horário e observações.
- Consulta dos agendamentos do cliente.
- Gestão administrativa de status dos agendamentos.
- Consulta de clientes pelo administrador.

## 4. Banco de dados

A implementação local atual cria cinco tabelas: `users`, `vehicles`, `services`, `appointments` e `work_orders`. Os relacionamentos e restrições estão no código `lib/database/app_database.dart`.

A modelagem de oito tabelas documentada na primeira etapa representa o planejamento original; o esquema implementado nesta versão é o de cinco tabelas indicado acima.

## 5. Como executar

Requisitos: Flutter SDK estável, Android Studio/Android SDK e emulador ou dispositivo Android.

```bash
flutter create . --platforms=android
flutter pub get
flutter doctor
flutter run
```

Contas de demonstração:
- Cliente: `cliente@srauto.com` / `123456`
- Administrador: `admin@srauto.com` / `123456`

## 6. Gerar APK

```bash
flutter build apk --release
```

O APK será gerado em `build/app/outputs/flutter-apk/app-release.apk`.

O workflow `.github/workflows/build-apk.yml` permite compilar pelo GitHub Actions. Abra **Actions → Build Android APK** e baixe o artefato `sr-auto-apk` após a execução terminar com sucesso.

## 7. Limitações conhecidas

Esta versão é local/offline. API remota, sincronização entre dispositivos, notificações, recuperação de senha e autenticação segura de produção ainda não estão implementadas. As senhas em texto simples e as contas de demonstração são exclusivamente acadêmicas e não devem ser usadas em produção.

O APK e os testes funcionais precisam ser executados e validados em um ambiente com Flutter e Android SDK.

## 8. Vídeo demonstrativo

O vídeo de até dois minutos será gravado e publicado como não listado no YouTube. Inserir o link aqui após a gravação.

## 9. Identificação

**Projeto:** S&R Auto – Central Automotiva Digital  
**Desenvolvedor:** Denver Ritter  
**Empresa:** Silveira & Ritter – Peças e Auto Center  
**Disciplina:** Projeto Integrador VI-B

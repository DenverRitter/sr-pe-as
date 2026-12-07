# Implementação – Segunda etapa

O código Flutter está em `lib/`. O banco SQLite local é criado pela classe `AppDatabase` em `lib/database/app_database.dart`.

## Funcionalidades cobertas pelo código
- Login local de cliente e administrador.
- Cadastro local de clientes.
- Catálogo e cadastro administrativo de serviços.
- Cadastro e consulta de veículos.
- Solicitação de agendamento com veículo, serviço, data, horário e observações.
- Consulta de agendamentos e atualização administrativa de status.
- Consulta de clientes pelo administrador.

## Banco local
A implementação cria cinco tabelas:
1. `users`: contas de clientes e administradores.
2. `vehicles`: veículos vinculados aos usuários.
3. `services`: catálogo de serviços.
4. `appointments`: agendamentos que relacionam usuário, veículo e serviço.
5. `work_orders`: ordens de serviço relacionadas aos agendamentos.

As chaves estrangeiras são habilitadas com `PRAGMA foreign_keys = ON`. Cada tabela possui chave primária e os campos necessários ao seu propósito. O esquema efetivamente implementado é o descrito acima; a modelagem mais ampla da primeira etapa é o planejamento original.

## Execução local
```bash
flutter create . --platforms=android
flutter pub get
flutter run
```

## Testes e APK
O workflow `.github/workflows/build-apk.yml` executa `flutter test` e depois `flutter build apk --release`. O arquivo gerado é publicado como artefato `sr-auto-apk` na execução do GitHub Actions. A compilação de release já foi concluída com sucesso em execução anterior.

## Limitações
Esta versão usa SQLite offline. API, sincronização remota, notificações, recuperação de senha e autenticação segura de produção não estão implementadas. As senhas em texto simples e contas padrão são exclusivamente demonstrativas. A compilação automatizada não substitui testes de uso em aparelho ou emulador.

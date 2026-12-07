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
Tabelas: `users`, `vehicles`, `services`, `appointments` e `work_orders`. As chaves estrangeiras são habilitadas com `PRAGMA foreign_keys = ON`.

## Execução
```bash
flutter create . --platforms=android
flutter pub get
flutter run
```

## APK
O workflow `.github/workflows/build-apk.yml` compila o APK em GitHub Actions. Abra Actions, execute Build Android APK e baixe o artefato `sr-auto-apk`.

## Limitações
Esta versão usa SQLite offline. API, sincronização remota, notificações e autenticação de produção não estão implementadas. As senhas em texto simples e contas padrão são exclusivamente demonstrativas. O APK e os testes precisam ser executados e validados antes da entrega final.

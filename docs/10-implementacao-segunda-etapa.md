# Implementação – Segunda etapa

O código Flutter está em `lib/`. O banco SQLite local é criado pela classe `AppDatabase` em `lib/database/app_database.dart`.

## 1. Funcionalidades cobertas pelo código
- Login local de cliente e administrador.
- Cadastro local de clientes.
- Catálogo e cadastro administrativo de serviços.
- Cadastro e consulta de veículos.
- Solicitação de agendamento com veículo, serviço, data, horário e observações.
- Consulta de agendamentos e atualização administrativa de status.
- Consulta de clientes pelo administrador.

## 2. Banco de dados SQLite efetivamente implementado

A implementação atual cria cinco tabelas. Todas possuem chave primária e mais de três colunas. O banco habilita as chaves estrangeiras com `PRAGMA foreign_keys = ON`.

### 2.1 Tabela `users` — usuários
| Coluna | Tipo | Regra/finalidade |
|---|---|---|
| id | INTEGER | Chave primária autoincremental |
| name | TEXT | Nome do usuário, obrigatório |
| email | TEXT | E-mail obrigatório e único |
| password | TEXT | Senha demonstrativa, obrigatória |
| role | TEXT | Perfil obrigatório: `cliente` ou `admin` |

### 2.2 Tabela `vehicles` — veículos
| Coluna | Tipo | Regra/finalidade |
|---|---|---|
| id | INTEGER | Chave primária autoincremental |
| user_id | INTEGER | Chave estrangeira para `users.id` |
| plate | TEXT | Placa obrigatória e única |
| model | TEXT | Modelo obrigatório |
| year | INTEGER | Ano do veículo, opcional |

### 2.3 Tabela `services` — serviços
| Coluna | Tipo | Regra/finalidade |
|---|---|---|
| id | INTEGER | Chave primária autoincremental |
| name | TEXT | Nome do serviço, obrigatório |
| description | TEXT | Descrição obrigatória |
| price | REAL | Preço, padrão 0 |
| active | INTEGER | Indicador de serviço ativo, padrão 1 |

### 2.4 Tabela `appointments` — agendamentos
| Coluna | Tipo | Regra/finalidade |
|---|---|---|
| id | INTEGER | Chave primária autoincremental |
| user_id | INTEGER | Chave estrangeira para `users.id` |
| vehicle_id | INTEGER | Chave estrangeira para `vehicles.id` |
| service_id | INTEGER | Chave estrangeira para `services.id` |
| scheduled_at | TEXT | Data e horário em ISO-8601 |
| status | TEXT | Situação do agendamento, padrão `Pendente` |
| notes | TEXT | Observações opcionais |

### 2.5 Tabela `work_orders` — ordens de serviço
| Coluna | Tipo | Regra/finalidade |
|---|---|---|
| id | INTEGER | Chave primária autoincremental |
| appointment_id | INTEGER | Chave estrangeira para `appointments.id`, opcional |
| opened_at | TEXT | Data de abertura, obrigatória |
| description | TEXT | Descrição obrigatória |
| status | TEXT | Situação, padrão `Aberta` |
| total | REAL | Valor total, padrão 0 |

## 3. Relacionamentos implementados

| Tabela de origem | Tabela relacionada | Cardinalidade | Implementação |
|---|---|---|---|
| `users` | `vehicles` | 1:N | `vehicles.user_id → users.id` |
| `users` | `appointments` | 1:N | `appointments.user_id → users.id` |
| `vehicles` | `appointments` | 1:N | `appointments.vehicle_id → vehicles.id` |
| `services` | `appointments` | 1:N | `appointments.service_id → services.id` |
| `appointments` | `work_orders` | 1:N | `work_orders.appointment_id → appointments.id` |

Assim, o banco atende ao requisito mínimo de quatro tabelas, três colunas por tabela e relacionamentos entre tabelas.

## 4. Diferença entre modelo planejado e modelo implementado

A primeira etapa (`docs/05-modelo-er.md` e `docs/06-banco-local-sqlite.md`) apresenta um modelo conceitual planejado com oito entidades, incluindo clientes, itens de atendimento e fila de sincronização. Para esta implementação funcional inicial, o banco foi simplificado para as cinco tabelas descritas nesta página. Portanto, as oito entidades documentadas na primeira etapa não devem ser interpretadas como tabelas já criadas no aplicativo.

## 5. Execução local
```bash
flutter create . --platforms=android
flutter pub get
flutter run
```

Contas de demonstração:
- Cliente: `cliente@srauto.com` / `123456`
- Administrador: `admin@srauto.com` / `123456`

## 6. Testes e APK
O workflow `.github/workflows/build-apk.yml` executa `flutter test` e depois `flutter build apk --release`. O arquivo gerado é publicado como artefato `sr-auto-apk` no GitHub Actions. A execução #10 concluiu com sucesso os passos de testes, compilação e publicação do artefato.

Link da execução validada: https://github.com/DenverRitter/sr-pe-as/actions/runs/47947113675

A aprovação dos testes automatizados e a compilação não substituem a instalação e o teste funcional em aparelho ou emulador Android.

## 7. Limitações conhecidas
Esta versão usa SQLite offline. API, sincronização remota, notificações, recuperação de senha e autenticação segura de produção não estão implementadas. As senhas são armazenadas em texto simples e as contas padrão são exclusivamente demonstrativas; essa abordagem não é adequada para produção. A API e os recursos de segurança deverão ser implementados antes de qualquer uso real.

# Checklist de entrega – Projeto Integrador VI-B

**Projeto:** S&R Auto – Central Automotiva Digital  
**Desenvolvedor:** Denver Ritter  
**Repositório:** https://github.com/DenverRitter/sr-pe-as

## Itens da entrega

| Requisito | Situação | Onde encontrar |
|---|---|---|
| Repositório GitHub com código-fonte | Concluído | Pastas `lib/`, `test/` e `.github/` |
| Documentação da primeira etapa | Incluída e mantida | `docs/01` a `docs/09` |
| Wireframes | Incluídos | `wireframes/` |
| Banco local com pelo menos quatro tabelas | Implementado: cinco tabelas | `lib/database/app_database.dart` |
| Relacionamentos entre tabelas | Implementados com chaves estrangeiras | `lib/database/app_database.dart` |
| APK Android de release | Compilação automatizada concluída com sucesso | GitHub Actions → artefato `sr-auto-apk` |
| Testes automatizados | Workflow configurado para executar `flutter test` | `test/` e GitHub Actions |
| Teste funcional em aparelho/emulador | A realizar pelo aluno | Instalar APK e percorrer os fluxos |
| Vídeo de até dois minutos | Pendente | Publicar como não listado no YouTube e inserir link abaixo |

## Baixar o APK

Acesse o repositório, abra **Actions**, selecione a execução mais recente de **Build Android APK** e baixe o artefato `sr-auto-apk` em **Artifacts**. Os artefatos do Actions têm prazo de retenção limitado; gere uma nova compilação se o arquivo tiver expirado.

## Roteiro recomendado para o teste funcional
1. Instalar e abrir o aplicativo em emulador ou aparelho Android.
2. Entrar com a conta de cliente demonstrativa.
3. Cadastrar um veículo.
4. Consultar os serviços e solicitar um agendamento.
5. Sair e entrar com a conta de administrador.
6. Consultar o agendamento e alterar seu status.
7. Conferir a lista de clientes.

Contas de demonstração:
- Cliente: `cliente@srauto.com` / `123456`
- Administrador: `admin@srauto.com` / `123456`

## Roteiro do vídeo (máximo de dois minutos)
- Mostrar o repositório GitHub e a organização das pastas.
- Mostrar rapidamente o código principal e a estrutura das cinco tabelas SQLite.
- Executar o aplicativo no emulador e demonstrar um fluxo de cliente e um fluxo administrativo.
- Publicar o vídeo no YouTube como **não listado**.

**Link do vídeo no YouTube:** inserir aqui após a gravação.

## Observações e limitações
A aplicação entregue é uma versão acadêmica local/offline. API remota, sincronização entre dispositivos, notificações e autenticação de produção não fazem parte desta implementação. As credenciais e senhas em texto simples são apenas para demonstração; não utilizar em ambiente real.

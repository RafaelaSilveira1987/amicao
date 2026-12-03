## v1.0.6.3 — busca geral
- Busca e filtros exclusivos da Visão geral, na seção Busca de Cadastro, abrangendo adoção e restrição.
- Listas exibem seus registros sem busca ou filtros, mantendo paginação e ações. Parâmetros de busca são ignorados nas listas.
- Sem migration ou alteração de configuração. Homologar as três páginas e a busca no WAMP antes do deploy.

## v1.0.4.4
- Metadados Open Graph e Twitter Card no HTML público do login e favicon.
- Capa institucional JPEG 1200 × 630 usando logo original; URL pública de produção.
- Sem alterações no Dockerfile, banco ou regras de negócio.

## v1.0.4.3
- Rodapé institucional com crédito Desenvolvido por RS Digital Lab e link para o site, no login e nas páginas autenticadas.
- CSS responsivo e cache busting. Mantém Dockerfile e SQL da v1.0.4.2.

# v1.0.4
- Dashboard com totais exatos via PostgREST, perfil e navegação visual.
- Ações Visualizar e Editar separadas, miniaturas privadas e galeria.
- Filtros exatos por tipo de animal, raça e cor.
- Preserva upload, transferência e políticas corrigidas na v1.0.3. Sem migration nova.
- Validação de sintaxe local; homologação real pendente.

# v1.0.2
- Upload binário com Content-Type real da imagem, sem multipart.
- Classificação segura de erros do Storage e cache busting.
- Sem mudanças no banco ou políticas. Integração real pendente.

# v1.0.1
- Envio de imagens via multipart cURL, validação de erros do PHP, identificação da etapa de falha e leitura autenticada com Accept apropriado.
- Confirmações personalizadas para transferir e arquivar, preservando o botão de ação.
- Indicador de envio e tamanho de arquivo, cache busting.
- Sem alterações de schema ou RLS.
- Sintaxe PHP e JS validada; integração real pendente.

# v1.0.0
Base inicial: login, perfis, listas, cadastro opcional, edição, imagens privadas, transferência, arquivamento lógico, histórico e pesquisa. Identidade visual baseada na imagem enviada. SQL, Dockerfile e manual. Validação local de sintaxe PHP; integração real pendente.

## v1.0.3
- Corrige referência ambígua ao nome do objeto nas políticas de leitura e inclusão do Storage. Instalações existentes: executar database/migration-v1.0.3.sql.

## v1.0.4.1
- Corrige deploy Apache: habilita mod_rewrite, configura DocumentRoot literal em public, bloqueia raiz privada, desativa leitura de .htaccess no container e define ServerName. Sem mudanças no PHP, JS ou SQL.

## v1.0.4.2
- Alias Apache para /amicao/ e redirecionamento 308 para caminho com barra final.
- Cookie de sessão exclusivo AMICAOSESSID.
- Sem alteração de regras de negócio ou banco.

## v1.0.5
- Dashboard: 3 chamadas previstas em sessão válida, consulta de miniatura embutida, RPC de totais com RLS e índices.
- cURL reutilizado, bloqueio de sessão liberado em GET autenticado, Server-Timing, logo compactada, cache de assets e OPcache no Docker, mensagens de login.
- Migration obrigatória para banco existente. Homologação real pendente.

## v1.0.6
- Histórico com data local e nomes preservados.
- Novo cadastro apenas na visão geral.
- Criação administrativa de contas via Supabase Auth.

## v1.0.6.1
- Edição administrativa de nome, telefone, e-mail e senha opcional; sincronização Auth/perfil por migration.

## v1.0.6.2
- Nome ONG Amicão Muriaé na marca e metadados; título de login Central de adoção.
- Mostrar/ocultar a senha digitada no login, criação e edição de usuários.
- Lista de usuários compacta, responsiva, com identidade, contatos, perfil, status e ações alinhadas.
- Cache busting dos assets. Sem migration nova ou alterações de autenticação.

## v1.0.6.4
- Visão geral sem seção Busca de Cadastro e sem consulta de registros/miniaturas; indicadores e novo cadastro preservados.
- Busca por trecho do nome do tutor, sem distinção de maiúsculas/minúsculas, em cada lista, com paginação e limpar busca.
- Sem filtros por animal, raça ou cor. Sem migration.


## v1.0.6.5
- Removido o subtítulo Gestão de adoções do menu lateral.
- Visão geral compactada em desktop, com rolagem natural em telas menores e conteúdo excedente.
- Cache CSS atualizado. Sem migration.

## v1.0.7
- Ampliação do cadastro com novos campos da entrevista e do animal.
- Remoção do link complementar.
- Limite de 2 imagens por cadastro com exclusão individual.
- Exportação CSV compatível com Excel nas listas.
- Formulário de novo usuário oculto por botão.

## v1.0.7.1
- Movimentação independente da consulta de imagens; erro da galeria isolado.
- Diagnóstico de códigos PostgREST sem expor credenciais.
- Sem migration adicional.

## v1.0.7.2
- Consulta compartilhada de cadastro e galeria nas telas de visualização e edição.
- Fallback de edição sem galeria quando a consulta integrada falhar.
- Sem alterações de RLS ou schema. Homologação real pendente.

## v1.0.7.3
- Loader de login com logo original, aro animado e progresso estimado até 95%.
- 100% somente após confirmação do login e do perfil ativo no servidor; dashboard abre em seguida.
- Erros fecham o loader e preservam o formulário. POST tradicional continua disponível sem JavaScript.
- Sem mudanças no banco, RLS ou Dockerfile. Teste real no Supabase pendente.

## v1.0.7.4
- Fotos opcionais no novo cadastro, até duas de 5 MB.
- Aviso de envio parcial sem duplicar cadastro.
- Indicador animado de navegação e operações internas.
- Limite POST de 12 MB no Dockerfile.

## v1.0.7.5
- Isola URL e chave Supabase em constantes para impedir colisão com variáveis de formulário.
- Preserva campos de cadastro após erro de salvamento na sessão ativa.
- Melhora diagnóstico de chave inválida. Sem migration.


## v1.0.7.6 — Excluir registro nas listas
- Botão Excluir em Adoção responsável e Lista de restrição, exclusivo de administradores, com confirmação. Reutiliza o arquivamento (`deleted_at`), preservando histórico e imagens. Nenhuma migration adicional.
- Homologação: cancelar exclusão; confirmar em ambas as listas; conferir indicadores e histórico; verificar que usuário comum não vê o botão e não pode executar a ação.

## v1.0.7.7 — Exclusão por usuários ativos
- Execute database/migration-v1.0.7.7.sql antes da publicação (não execute schema.sql em banco existente).
- Administradores e usuários comuns ativos podem excluir nas duas listas e arquivar na edição. Confirmação e histórico preservados. A RPC restrita usa o token do usuário, sem chave administrativa, e não retorna dados arquivados. RLS de leitura e edição permanece inalterada. Usuários comuns não consultam registros arquivados nem seu histórico; administradores mantêm a auditoria. Não há exclusão física.
- Teste com dados fictícios: admin e usuário ativo nas duas listas, cancelamento, indicadores, histórico administrativo, tentativa repetida, conta inativa e acesso anônimo negados; confirmar que gestão de usuários permanece administrativa. Integração real pendente.

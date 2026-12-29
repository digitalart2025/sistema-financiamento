# Sistema de Financiamento no GitHub e Supabase

Passo a passo em português. Faça uma etapa de cada vez e confira o resultado antes de seguir.

## 1. Criar o projeto no Supabase

1. Entre em supabase.com e faça login.
2. Clique em New project.
3. Nome sugerido: sistema-financiamento.
4. Crie uma senha forte para o banco e guarde só com você. Nunca cole essa senha no site nem mande no chat.
5. Escolha a região mais perto do Brasil, se aparecer.
6. Clique em Create new project e espere terminar.

## 2. Rodar o schema

1. No menu do projeto, abra SQL Editor.
2. Clique em New query.
3. Abra o arquivo supabase/schema.sql deste pacote, copie tudo e cole no editor.
4. Clique em Run.
5. Confira em Table Editor se apareceram as tabelas vehicles, simulations e installment_payments.

O schema liga a segurança RLS. Cada usuário logado só vê e altera os próprios dados.

## 3. Criar seu usuário de login

1. No menu, abra Authentication e depois Users.
2. Clique em Add user e depois Create new user.
3. Informe seu e-mail e uma senha só para entrar no sistema.
4. Marque a opção de confirmar o e-mail, se aparecer.
5. Clique em Create user.

Não abra cadastro público. Só você cria usuários pelo painel do Supabase.

## 4. Pegar a Project URL e a chave anon

1. No projeto, abra Settings e depois API.
2. Copie a Project URL.
3. Copie a chave anon public.
4. Abra o arquivo config.js deste pacote e cole assim:

```js
window.SUPABASE_CONFIG = {
  url: "COLE_A_PROJECT_URL_AQUI",
  anonKey: "COLE_A_CHAVE_ANON_AQUI"
};
```

Nunca cole a chave service_role no site. Nunca cole a senha do banco no site. A chave anon pode ficar no site porque a segurança RLS protege os dados.

## 5. Criar o repositório no GitHub

1. Entre em github.com e faça login.
2. Clique em New repository.
3. Nome sugerido: sistema-financiamento.
4. Deixe como Public para usar o GitHub Pages gratuito, ou Private se sua conta permitir Pages privado.
5. Clique em Create repository.

Atenção: se o repositório for público, qualquer pessoa pode ver o código e a chave anon. Isso é normal neste modelo, desde que a chave seja só a anon e o RLS esteja ligado. Não suba senha, service_role nem dados de clientes em arquivos.

## 6. Subir os arquivos

1. No repositório, clique em Add file e depois Upload files.
2. Envie estes itens da raiz do pacote:
   - index.html
   - config.js já preenchido
   - LEIA-ME.md
   - pasta supabase com schema.sql
3. Clique em Commit changes.
4. Confira se o index.html ficou na raiz do repositório, e não dentro de outra pasta.

## 7. Ativar o GitHub Pages

1. No repositório, abra Settings e depois Pages.
2. Em Build and deployment, escolha Deploy from a branch.
3. Branch: main. Pasta: / (root).
4. Clique em Save.
5. Espere alguns minutos e abra o endereço que o GitHub mostrar, no formato:
   https://SEU-USUARIO.github.io/sistema-financiamento/

## 8. Redirects do Auth no Supabase

1. Volte ao Supabase, abra Authentication e depois URL Configuration.
2. Em Site URL, cole o endereço do GitHub Pages.
3. Em Redirect URLs, adicione o mesmo endereço e também com barra no final, se o painel pedir.
4. Clique em Save.

## 9. Testar

1. Abra o endereço do GitHub Pages no celular.
2. Entre com o e-mail e a senha criados no passo 3.
3. Cadastre um veículo.
4. Salve um financiamento com nome do cliente e data da primeira parcela.
5. Marque uma parcela como paga, saia, entre de novo e confira se continuou salva.
6. Confira o relatório.

## O que fica onde

- GitHub guarda a página: index.html, config.js e o script do banco.
- Supabase guarda os dados: veículos, financiamentos, clientes e parcelas pagas.
- Os dados que já estão no espaço do Muse não migram sozinhos para o Supabase. Se quiser, cadastre de novo ou peça ajuda para importar.

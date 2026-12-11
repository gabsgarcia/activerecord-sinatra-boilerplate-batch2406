# 📚 Meu app de livros — ActiveRecord Basics com Sinatra

Livecode da aula **ActiveRecord Basics** (batch 2406).

Construímos um app web simples que lista livros guardados em um banco de dados
e mostra a página de cada livro. O objetivo é ver o **ActiveRecord** funcionando
de verdade: criar uma tabela, ligar uma classe Ruby a ela e buscar dados
sem escrever SQL na mão.

Todos os arquivos que criamos na aula têm **comentários em português** explicando
cada linha. Leia o código com calma! 😉

---

## 🚀 Como rodar o projeto

No terminal:

```bash
# 1. Clone o repositório e entre na pasta
git clone git@github.com:gabsgarcia/activerecord-sinatra-boilerplate-batch2406.git
cd activerecord-sinatra-boilerplate-batch2406

# 2. Instale as gems
bundle install

# 3. Crie a tabela books (roda as migrations)
rake db:migrate

# 4. Popule o banco com 10 livros falsos (Faker)
rake db:seed

# 5. Suba o servidor
ruby app.rb
```

Abra no navegador: **http://localhost:4567** 🎉

> Para parar o servidor: `Ctrl + C` no terminal.

---

## 🗂️ O que tem em cada arquivo

| Arquivo | O que faz |
| --- | --- |
| [`db/migrate/..._create_books.rb`](db/migrate/) | **Migration**: cria a tabela `books` com as colunas `title`, `author` e as datas `created_at`/`updated_at` |
| [`db/schema.rb`](db/schema.rb) | Retrato atual do banco. É **gerado automaticamente** pelo `rake db:migrate`. Não edite na mão! |
| [`db/seeds.rb`](db/seeds.rb) | **Seeds**: cria 10 livros com dados falsos usando a gem Faker |
| [`models/book.rb`](models/book.rb) | **Model** `Book`: a classe Ruby ligada à tabela `books` |
| [`app.rb`](app.rb) | As **rotas** do app (o "controller") |
| [`views/index.erb`](views/index.erb) | Página inicial: lista de todos os livros |
| [`views/show.erb`](views/show.erb) | Página de um livro |

---

## 🔄 O caminho de uma requisição

```
Navegador  ──GET /books/3──▶  app.rb (rota)  ──Book.find(3)──▶  Model Book  ──SQL──▶  Banco (SQLite)
                                   │
                                   └──▶  erb :show  ──▶  HTML com @book  ──▶  Navegador
```

| Rota | O que acontece | View |
| --- | --- | --- |
| `GET /` | `@books = Book.all` (busca todos os livros) | `index.erb` |
| `GET /books/:id` | `@book = Book.find(params[:id])` (busca um livro pelo id) | `show.erb` |

---

## 🧠 Conceitos importantes da aula

### Migration
Um arquivo Ruby que descreve uma **mudança na estrutura** do banco (criar tabela,
adicionar coluna...). O ActiveRecord traduz para SQL.

```ruby
create_table :books do |t|
  t.string :title
  t.string :author
  t.timestamps
end
```

### Convenção de nomes ("convention over configuration")

| Model (classe) | Tabela |
| --- | --- |
| `Book` — **singular**, CamelCase | `books` — **plural**, snake_case |

Por causa dessa convenção, o ActiveRecord sabe sozinho que `Book` = tabela `books`.

### Métodos que o model ganha "de graça"
Herdando de `ActiveRecord::Base`, a classe `Book` (mesmo vazia!) já sabe:

```ruby
Book.all                                   # SELECT * FROM books
Book.find(1)                               # SELECT * FROM books WHERE id = 1
Book.where(author: "Machado de Assis")     # filtra por coluna
Book.count                                 # quantos livros existem
Book.create!(title: "Dom Casmurro", author: "Machado de Assis")

book = Book.first
book.title                                 # lê uma coluna
book.update(title: "Novo título")          # UPDATE
book.destroy                               # DELETE
```

### Tags ERB nas views

| Tag | O que faz |
| --- | --- |
| `<% codigo %>` | **Executa** o Ruby, mas **não mostra** nada (ex.: `each`, `end`) |
| `<%= codigo %>` | **Executa** o Ruby e **mostra** o resultado na página |
| `<%# comentario %>` | Comentário (não aparece no navegador) |

### Variáveis de instância (`@`)
Só as variáveis com `@` criadas na rota (`@books`, `@book`) ficam disponíveis na view.

---

## 🛠️ Comandos úteis

| Comando | Para que serve |
| --- | --- |
| `rake db:migrate` | Roda as migrations pendentes |
| `rake db:seed` | Popula o banco (roda `db/seeds.rb`) |
| `rake db:drop` | Apaga o banco |
| `rake db:create` | Cria o banco vazio |
| `rake db:timestamp` | Gera um timestamp para nomear uma nova migration |
| `rake console` | Abre um console (Pry) com os models carregados. Teste `Book.all` lá! |

💡 **Quer recomeçar do zero?**

```bash
rake db:drop db:create db:migrate db:seed
```

💡 **Dica:** o app mostra no terminal o **SQL** que o ActiveRecord executa.
Olhe o terminal enquanto navega pelas páginas!

---

## 🏋️ Desafios para praticar

1. Abra o `rake console` e crie um livro na mão com `Book.create!`.
2. Mostre também a data de criação (`created_at`) na página do livro.
3. Crie uma nova migration para adicionar a coluna `year` (integer) na tabela `books`.
   Dica: `add_column :books, :year, :integer`
4. Atualize o `seeds.rb` para preencher o `year` com `Faker::Number.between(from: 1900, to: 2024)`.
5. Mostre o total de livros na página inicial usando `Book.count`.

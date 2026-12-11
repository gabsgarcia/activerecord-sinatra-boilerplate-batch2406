# SEEDS: arquivo usado para "semear" (popular) o banco de dados com dados iniciais.
# Muito útil durante o desenvolvimento, para termos registros na tela sem
# precisar cadastrar tudo na mão.
#
# Para rodar este arquivo: rake db:seed
# (Lembre-se: a tabela "books" precisa existir antes, ou seja, rode rake db:migrate primeiro!)

# Faker é uma gem que gera dados falsos (fake) e aleatórios:
# nomes, e-mails, endereços, títulos de livros...
require 'faker'

# Repetimos o bloco 10 vezes -> 10 livros criados no banco
10.times do
  # Book.create! cria um objeto Book E já salva no banco (INSERT INTO books ...).
  # É o mesmo que fazer: book = Book.new(...) e depois book.save!
  # O "!" (bang) faz o método levantar um ERRO se não conseguir salvar,
  # em vez de falhar em silêncio — assim percebemos o problema na hora.
  Book.create!(
    # Os nomes das chaves (title, author) são as colunas da tabela books,
    # definidas na migration (db/migrate/..._create_books.rb)
    title: Faker::Book.title,   # título aleatório, ex.: "The Grapes of Wrath" (o Faker usa inglês por padrão)
    author: Faker::Book.author  # autor aleatório
  )
end

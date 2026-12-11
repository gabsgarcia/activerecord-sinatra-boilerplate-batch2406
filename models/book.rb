# MODEL: a classe Ruby que representa a tabela "books" do banco de dados.
#
# Convenção do ActiveRecord ("convention over configuration"):
#   - Model no SINGULAR  -> Book
#   - Tabela no PLURAL   -> books
# Por causa dessa convenção, o ActiveRecord sabe sozinho que Book = tabela books.
#
# Ao herdar de ActiveRecord::Base, a classe ganha "de graça" vários métodos
# para conversar com o banco, sem escrevermos SQL:
#   Book.all                                  # todos os livros
#   Book.find(1)                              # o livro com id 1
#   Book.where(author: "Machado de Assis")    # filtra por coluna
#   Book.create(title: "Dom Casmurro", author: "Machado de Assis")
#   book.update(title: "Novo título")
#   book.destroy
#
# Ela também lê as colunas da tabela e cria os getters/setters automaticamente:
#   book.title, book.author, book.created_at ...
# Por isso a classe pode ficar vazia!
class Book < ActiveRecord::Base

end

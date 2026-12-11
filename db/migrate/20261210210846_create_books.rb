# MIGRATION: um arquivo que descreve uma MUDANÇA na estrutura do banco de dados.
# Em vez de escrever SQL na mão (CREATE TABLE ...), escrevemos Ruby
# e o ActiveRecord traduz para SQL.
#
# - O número no início do nome do arquivo (20261210210846) é um timestamp
#   (ano, mês, dia, hora, minuto, segundo). Ele garante que as migrations
#   rodem na ORDEM em que foram criadas.
# - Para executar as migrations pendentes: rake db:migrate
# - Depois de rodar, o arquivo db/schema.rb é atualizado automaticamente
#   com o retrato atual do banco. (Nunca edite o schema.rb na mão!)
#
# O nome da classe (CreateBooks) precisa bater com o nome do arquivo (create_books).
# [8.1] indica a versão do ActiveRecord usada para escrever esta migration.
class CreateBooks <  ActiveRecord::Migration[8.1]
  # "change" contém a alteração que queremos fazer no banco.
  # O ActiveRecord também sabe desfazê-la (rake db:rollback).
  def change
    # Cria a tabela "books" — nome no PLURAL, por convenção.
    # Uma coluna "id" (chave primária, auto-incremento) é criada automaticamente.
    create_table :books do |t|
      # Coluna "title" do tipo string (texto curto)
      t.string :title
      # Coluna "author" do tipo string
      t.string :author
      # Cria duas colunas: created_at e updated_at.
      # O ActiveRecord preenche essas datas sozinho quando criamos/atualizamos um registro.
      t.timestamps
    end
  end
end

# app.rb é o "controller" da nossa aplicação Sinatra:
# aqui definimos as ROTAS (URLs) e o que acontece quando alguém acessa cada uma.

# Carrega a configuração do projeto (banco de dados, models da pasta /models, etc.)
require_relative "config/application"
# Sinatra: o framework web leve que usamos para criar as rotas
require "sinatra"
# Recarrega o código automaticamente quando salvamos um arquivo
# (não precisamos reiniciar o servidor a cada mudança)
require "sinatra/reloader"
# Faz a ligação entre o Sinatra e o ActiveRecord (nosso ORM)
require "sinatra/activerecord"

# Desativa a verificação do cabeçalho "Host" feita pelo Sinatra, para que o app
# continue acessível mesmo quando for aberto por um domínio que não seja localhost
# (ex.: através de um proxy). Isso já vem pronto no boilerplate do Le Wagon.
set :host_authorization, { permitted_hosts: [] }

# ROTA 1: página inicial -> GET http://localhost:4567/
# Mostra a lista de TODOS os livros.
get "/" do
  # Book.all é um método do ActiveRecord: busca todos os registros da tabela "books"
  # (por baixo dos panos ele executa: SELECT * FROM books)
  # Usamos uma variável de INSTÂNCIA (@books) para que ela fique disponível na view.
  @books = Book.all
  # Renderiza o arquivo views/index.erb
  erb :index
end

# ROTA 2: página de UM livro -> GET http://localhost:4567/books/1
# O ":id" é um parâmetro dinâmico: o que vier no lugar dele na URL
# fica disponível no hash params, em params[:id].
get "/books/:id" do
  # Ex.: se a URL for /books/3, então params[:id] == "3"
  book_id = params[:id]
  # Book.find(id) busca UM livro pelo seu id
  # (SQL: SELECT * FROM books WHERE id = 3 LIMIT 1)
  # Se o id não existir, o ActiveRecord levanta um erro (ActiveRecord::RecordNotFound).
  @book = Book.find(book_id)
  # Renderiza o arquivo views/show.erb (que terá acesso a @book)
  erb :show
end

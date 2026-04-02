class Receita < Sequel::Model
  plugin :timestamps, update_on_create: true
  plugin :validation_helpers
  
  def validate
    super
    validates_presence [:nome, :ingredientes, :preparo]
  end

  def self.pesquisar(termo)
    where(Sequel.ilike(:nome, "%#{termo}%")).or(Sequel.ilike(:descricao, "%#{termo}%"))
  end
end

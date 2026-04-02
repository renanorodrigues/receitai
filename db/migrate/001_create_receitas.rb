Sequel.migration do
  up do
    create_table(:receitas) do
      primary_key :id
      String :nome, null: false
      String :descricao
      String :ingredientes, null: false, text: true # JSON guardado como string
      String :preparo, null: false, text: true
      DateTime :created_at
      DateTime :updated_at
    end
  end

  down do
    drop_table(:receitas)
  end
end

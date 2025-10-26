class AddNameAgeEmailToDetails < ActiveRecord::Migration[7.2]
  def change
    add_column :details, :name, :string
    add_column :details, :age, :integer
    add_column :details, :email, :string
  end
end

class Addaddressto < ActiveRecord::Migration[7.2]
  def change
    add_column :details, :address, :string
  end
end

class AddRankToDetails < ActiveRecord::Migration[7.2]
  def change
    add_column :details, :rank, :integer
  end
end

class CreateDetails < ActiveRecord::Migration[7.2]
  def change
    create_table :details do |t|
      t.timestamps
    end
  end
end

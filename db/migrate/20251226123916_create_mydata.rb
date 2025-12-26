class CreateMydata < ActiveRecord::Migration[8.0]
  def change
    create_table :mydata do |t|
      t.string :text
      t.integer :int1
      t.integer :int2

      t.timestamps
    end
  end
end

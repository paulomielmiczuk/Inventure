class CreateBrokers < ActiveRecord::Migration[7.1]
  def change
    create_table :brokers do |t|
      t.string :name
      t.string :photo
      t.text :description
      t.integer :score

      t.timestamps
    end
  end
end

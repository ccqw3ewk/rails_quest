class AddMissingColumnsToTables < ActiveRecord::Migration[7.1]
  def change
    add_column :agents, :active, :boolean, default: true
    add_column :skills, :category, :string
    add_index :agent_skills, [:agent_id, :skill_id], unique: true
  end
end
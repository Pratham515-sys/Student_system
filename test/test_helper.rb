ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

# A schema load records its current version, not every older migration entry.
# Treat older migrations represented by that schema as applied in the test DB.
connection = ActiveRecord::Base.connection
if connection.table_exists?("schema_migrations") && connection.table_exists?("students") && connection.table_exists?("notes")
  columns = connection.columns(:students).map(&:name)
  current_schema = %w[email phone status].all? { |column| columns.include?(column) }
else
  current_schema = false
end

if current_schema
  schema_migration = ActiveRecord::Base.connection_pool.schema_migration
  schema_version = schema_migration.versions.max.to_i
  migrated_versions = schema_migration.versions
  ActiveRecord::MigrationContext.new(ActiveRecord::Migrator.migrations_paths).migrations.each do |migration|
    version = migration.version.to_s
    schema_migration.create_version(version) if migration.version <= schema_version && !migrated_versions.include?(version)
  end
end

require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors, with: :threads)

    # Add more helper methods to be used by all tests here...
  end
end

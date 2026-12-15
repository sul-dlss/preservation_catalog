# frozen_string_literal: true

module Audit
  # Check catalog based on filesystem, updating database
  # @see MoabRecordService::CheckExistence
  class MoabToCatalogJob < ApplicationJob
    queue_as :m2c

    limits_concurrency to: 1, key: ->(root, druid) { "#{root.id}/#{druid}" }, duration: 1.hour, on_conflict: :discard

    # @param [MoabStorageRoot] root mount containing the Moab
    # @param [String] druid
    def perform(root, druid)
      path = DruidTools::Druid.new(druid, root.storage_location).path.to_s
      moab = Moab::StorageObject.new(druid, path)
      MoabRecordService::CheckExistence.execute(druid: druid, incoming_version: moab.current_version_id, incoming_size: moab.size,
                                                moab_storage_root: root)
    end
  end
end

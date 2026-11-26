module ActiveCanvas
  # Macht ein ActiveCanvas-Modell mandantenfaehig (PPR-Erweiterung).
  #
  # - default_scope schraenkt automatisch auf den aktuellen Mandanten ein
  #   (parking_id == ActiveCanvas.current_tenant_id). Im globalen Kontext
  #   (current_tenant_id == nil) werden die globalen Datensaetze (parking_id IS NULL)
  #   geliefert -> die Plattform-Seite.
  # - Beim Anlegen wird parking_id automatisch auf den aktuellen Mandanten gesetzt.
  module Tenantable
    extend ActiveSupport::Concern

    included do
      default_scope { where(parking_id: ActiveCanvas.current_tenant_id) }
      before_validation :assign_active_canvas_tenant, on: :create
    end

    private

    def assign_active_canvas_tenant
      self.parking_id = ActiveCanvas.current_tenant_id if parking_id.nil?
    end
  end
end

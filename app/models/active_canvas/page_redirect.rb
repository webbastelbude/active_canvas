module ActiveCanvas
  class PageRedirect < ApplicationRecord
    include ActiveCanvas::Tenantable
    belongs_to :page

    validates :from_slug, presence: true, uniqueness: { scope: :parking_id }
  end
end

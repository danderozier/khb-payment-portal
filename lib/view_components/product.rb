# frozen_string_literal: true

module ViewComponents
  class Product
    attr_reader :id

    def initialize(product_id)
      @id = product_id
      @product ||= Stripe::Product.retrieve(@id)
      @price ||= Stripe::Price.list(product: @product.id, limit: 1).data.first
    end

    def name
      @product.name
    end

    def description
      @product.description
    end

    def price
      # @price.inspect
      Money.from_cents(@price.unit_amount, 'usd').format
    end
  end
end
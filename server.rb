require 'rubygems'
require 'bundler/setup'

require 'sinatra'
require 'stripe'
require 'i18n'
require 'money'

if settings.environment == :development
  require 'dotenv'
  Dotenv.load
end

require_relative './lib/view_components/product'

Stripe.api_key = ENV['STRIPE_API_KEY']

set :static, true
set :port, ENV['APP_PORT']

# I18n.config.available_locales = :en
Money.locale_backend = :currency

post '/create-checkout-session' do
  content_type 'application/json'

  session = Stripe::Checkout::Session.create({
    ui_mode: 'embedded',
    line_items: [{
      price: price.id,
      quantity: 1,
    }],
    mode: 'payment',
    return_url: ENV['APP_DOMAIN'] + '/return?session_id={CHECKOUT_SESSION_ID}',
  })

  {clientSecret: session.client_secret}.to_json
end

get '/session-status' do
  session = Stripe::Checkout::Session.retrieve(params[:session_id])

  {status: session.status, customer_email:  session.customer_details.email}.to_json
end

get '/' do
  products = ENV['STRIPE_PRODUCT_IDS'].split(',').map { |id| ViewComponents::Product.new(id.strip) }

  erb :index, locals: { products: products }
end

post '/checkout' do
  product = Stripe::Product.retrieve(params[:product_id])
  price = Stripe::Price.list(product: product.id, limit: 1).data.first

  session = Stripe::Checkout::Session.create({
    ui_mode: 'embedded',
    line_items: [{
      price: price.id,
      quantity: 1,
    }],
    mode: 'payment',
    return_url: ENV['APP_DOMAIN'] + '/return?session_id={CHECKOUT_SESSION_ID}',
    payment_method_configuration: ENV['STRIPE_PAYMENT_METHOD_CONFIGURATION_ID']
  })

  erb :checkout, locals: { client_secret: session.client_secret }
end

get '/return' do
  erb :return
end
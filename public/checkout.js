// This is your test publishable API key.
const publishableKey = document.querySelector("meta[name='stripe_publishable_key']").content;
const stripe = Stripe(publishableKey);

initialize();

// Create a Checkout Session
async function initialize() {
  const clientSecret = document.querySelector("meta[name='checkout_client_secret']").content;

  const checkout = await stripe.initEmbeddedCheckout({
    clientSecret: clientSecret,
  });

  // Mount Checkout
  checkout.mount('#checkout');
}
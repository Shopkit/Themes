{#
Description: Order data form page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<h1>{{ 'lang.storefront.cart.data.title'|t }}</h1>

			<ol class="breadcrumb margin-bottom-lg hidden-xs">
				<li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
				<li><a href="{{ site_url('cart') }}">{{ 'lang.storefront.cart.title'|t }}</a></li>
				<li class="active">{{ 'lang.storefront.cart.data.title'|t }}</li>
			</ol>

			<div class="margin-bottom visible-xs"></div>

			{{ form_open('cart/post/payment', {'role': 'form'}) }}

				<input type="hidden" name="user-auth-data" value="true">

				<div class="row">
					<div class="col-sm-12 col-md-8">

						{% if errors.form %}
							<div class="callout callout-danger">
								<h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
								{{ errors.form }}
							</div>
						{% endif %}

						{% if warnings.form %}
							<div class="callout callout-warning">
								<h4>{{ 'lang.storefront.layout.events.form.warning'|t }}</h4>
								{{ warnings.form }}
							</div>
						{% endif %}

						{% if success.form %}
							<div class="callout callout-success">
								<h4>{{ 'lang.storefront.layout.events.form.success'|t }}</h4>
								{{ success.form }}
							</div>
						{% endif %}

						{{ generic_macros.cart_notice() }}


						{% if not user.is_logged_in %}
							{% if store.settings.cart.users_registration == 'required' %}
								<div class="well well-default {{ store.theme_options.well_default_shadow }}">
									{{ 'lang.storefront.cart.data.users_registration.required'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
								</div>
							{% else %}
								{% if store.settings.rewards.signup and store.settings.rewards.message_login and cart.total_rewards_to_earn %}
									<div class="callout callout-info">
										<i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
										{{ store.settings.rewards.message_login|rewards_message(store.settings.rewards.signup_ratio) }} {{ 'lang.storefront.cart.data.users_registration.optional'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
									</div>
								{% elseif store.settings.cart.users_registration == 'optional' %}
									<div class="well well-default {{ store.theme_options.well_default_shadow }}">
										{{ 'lang.storefront.cart.data.users_registration.optional'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
									</div>
								{% endif %}
							{% endif %}
						{% endif %}

						{% if store.settings.cart.users_registration != 'required' or user.is_logged_in %}

							{% if user.is_logged_in %}
								{# If user is logged in, no need to show the form #}
								<div class="row">
									<div class="col-sm-6">
										<h3 class="margin-top-0 margin-bottom">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>
										{{ user.email }}<br>
										{{ user.l10n.tax_id_abbr }}: {{ user.fiscal_id ? user.fiscal_id : 'n/a' }}<br>
										{{ 'lang.storefront.order.client.company'|t }}: {{ user.company ? user.company : 'n/a' }}
									</div>
								</div>

								<div class="row">
									<div class="col-sm-6 word-break">
										<h3 class="margin-bottom">{{ 'lang.storefront.order.delivery.address'|t }}</h3>
										{% if user.delivery.address %}
											<p>
												{{ user.delivery.name }}<br>
												{{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
												{{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
												{{ user.delivery.country }}
											</p>
											<p>
												{{ user.delivery.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.delivery.phone : '' }}
											</p>
										{% else %}
											<p>{{ 'lang.storefront.order.delivery.no_address'|t }}</p>
										{% endif %}
										<a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
									</div>
									<div class="col-sm-6 word-break">
										<h3 class="margin-bottom">{{ 'lang.storefront.order.billing.address'|t }}</h3>
										{% if user.billing.address %}
											<p>
												{{ user.billing.name }}<br>
												{{ user.billing.address }} {{ user.billing.address_extra }}<br>
												{{ user.billing.zip_code }} {{ user.billing.city }}<br>
												{{ user.billing.country }}
											</p>
											<p>
												{{ user.billing.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.billing.phone : '' }}
											</p>
										{% else %}
											<p>{{ 'lang.storefront.order.billing.no_address'|t }}</p>
										{% endif %}
										<a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
									</div>
								</div>

								<div class="row">
									<div class="col-sm-12">
										{% if apps.newsletter and not user.subscribe_newsletter %}
											<div class="form-group margin-top">
												{% if store.settings.rewards.newsletter and store.settings.rewards.message_newsletter and not user.subscribe_newsletter %}
													<div class="callout callout-info margin-bottom-sm">
														<i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
														{{ store.settings.rewards.message_newsletter|rewards_message(store.settings.rewards.newsletter_ratio) }}
													</div>
												{% endif %}
												<div class="checkbox">
													<label>
														<input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
														{{ apps.newsletter.label }}
													</label>
												</div>
											</div>
										{% endif %}
									</div>
								</div>
							{% else %}

								<h3 class="margin-top-0 margin-bottom">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>

								<div class="row">
									<div class="col-sm-12">
										<div class="form-group">
											<label for="email">{{ 'lang.storefront.form.email.label'|t }} <small class="muted">(*)</small></label>
											<input type="email" name="email" id="email" autocomplete="email" class="form-control" value="{{ user.email }}" required>
										</div>

										{% if store.settings.cart.users_registration != 'disabled' %}
											<div class="checkbox">
												<label>
													<input type="checkbox" name="create_user" id="create_user" value="1" {% if user.create_user %} checked {% endif %}>
													{{ 'lang.storefront.form.create_user.label'|t }}
												</label>
											</div>
										{% endif %}

										{% if apps.newsletter %}
											<div class="checkbox">
												<label>
													<input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
													{{ apps.newsletter.label }}
												</label>
											</div>
										{% endif %}
									</div>
								</div>
								<div class="row">
									{% if store.settings.cart.field_company != 'hidden' %}
										<div class="col-sm-8">
											<div class="form-group">
												<label for="company">{{ 'lang.storefront.order.client.company'|t }} {{ store.settings.cart.field_company == 'required' ? '<small class="muted">(*)</small>' }}</label>
												<input type="text" name="company" id="company" autocomplete="organization" class="form-control" value="{{ user.company }}" placeholder="{{ store.settings.cart.field_company == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}" {{ store.settings.cart.field_company == 'required' ? 'required' }}>
											</div>
										</div>
									{% endif %}

									{% if store.settings.cart.field_fiscal_id != 'hidden' %}
										<div class="col-sm-4">
											<div class="form-group">
												<label for="fiscal_id">{{ user.l10n.tax_id_abbr }} {{ store.settings.cart.field_fiscal_id == 'required' ? '<small class="muted">(*)</small>' }}</label>
												<input type="text" name="fiscal_id" id="fiscal_id" class="form-control" value="{{ user.fiscal_id }}" placeholder="{{ store.settings.cart.field_fiscal_id == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}" {{ store.settings.cart.field_fiscal_id == 'required' ? 'required' }}>
											</div>
										</div>
									{% endif %}
								</div>

								{% if not cart.is_digital %}
									<h3 class="margin-bottom">{{ 'lang.storefront.order.delivery.address'|t }}</h3>

									<div class="delivery-info">
										<div class="row">
											<div class="col-sm-8">
												<div class="form-group">
													<label for="delivery_name">{{ 'lang.storefront.form.name.label'|t }} <small class="muted">(*)</small></label>
													<input type="text" name="delivery_name" id="delivery_name" autocomplete="shipping name" class="form-control" value="{{ user.delivery.name }}">
												</div>
											</div>
											{% if store.settings.cart.field_delivery_phone != 'hidden' %}
												<div class="col-sm-4">
													<div class="form-group">
														<label for="delivery_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_delivery_phone == 'required' ? '<small class="muted">(*)</small>' }}</label>
														<input type="tel" name="delivery_phone" id="delivery_phone" autocomplete="shipping tel" class="form-control intl-validate" value="{{ user.delivery.phone }}" placeholder="{{ store.settings.cart.field_delivery_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}">
													</div>
												</div>
											{% endif %}
										</div>

										<div class="row">
											<div class="col-sm-12">
												<div class="form-group">
													<label for="delivery_address">{{ 'lang.storefront.form.address.label'|t }} <small class="muted">(*)</small></label>
													<div class="row">
														<div class="col-sm-8">
															<input type="text" id="delivery_address" autocomplete="shipping address-line1" class="form-control" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="delivery_address" value="{{ user.delivery.address }}" data-places="route" required>
														</div>
														<div class="col-sm-4">
															<label for="delivery_address_extra" class="sr-only">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
															<input type="text" class="form-control" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="delivery_address_extra" id="delivery_address_extra" value="{{ user.delivery.address_extra }}" autocomplete="shipping address-line2">
														</div>
													</div>
												</div>
											</div>
										</div>

										<div class="row">
											<div class="col-sm-3">
												<div class="form-group">
													<label for="delivery_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <small class="muted">(*)</small></label>
													<input type="text" name="delivery_zip_code" id="delivery_zip_code" autocomplete="shipping postal-code" class="form-control" value="{{ user.delivery.zip_code }}" data-places="postal_code" required>
												</div>
											</div>
											<div class="col-sm-5">
												<div class="form-group">
													<label for="delivery_city">{{ 'lang.storefront.form.city.label'|t }} <small class="muted">(*)</small></label>
													<input type="text" name="delivery_city" id="delivery_city" autocomplete="shipping address-level2" class="form-control" value="{{ user.delivery.city }}" data-places="locality" required>
												</div>
											</div>
											<div class="col-sm-4">
												<div class="form-group">
													<label for="delivery_country">{{ 'lang.storefront.form.country.label'|t }} <small class="muted">(*)</small></label>
													<select name="delivery_country" id="delivery_country" autocomplete="shipping country" class="form-control" required>
														<option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
														{% for key, country in countries %}
															<option value="{{ key }}" {% if user.delivery.country_code == key %} selected {% endif %}>{{ country }}</option>
														{% endfor %}
													</select>
												</div>
											</div>
										</div>
									</div>
								{% endif %}

								<h3 class="margin-bottom">{{ 'lang.storefront.order.billing.address'|t }}</h3>
								{% if not cart.is_digital %}
									<div class="checkbox">
										<label>
											<input type="checkbox" name="billing_info_same_delivery" id="billing_info_same_delivery" value="1" {% if not user.billing.same_as_delivery is same as(false) %} checked {% endif %} data-target=".billing-info">
											{{ 'lang.storefront.order.billing_info_same_delivery'|t }}
										</label>
									</div>
								{% endif %}
								<div class="{% if not cart.is_digital and not user.billing.same_as_delivery is same as(false) %}hidden{% endif %} billing-info">
									<div class="row">
										<div class="col-sm-8">
											<div class="form-group">
												<label for="billing_name">{{ 'lang.storefront.form.name.label'|t }} <small class="normal">(*)</small></label>
												<input type="text" name="billing_name" id="billing_name" autocomplete="billing name" class="form-control" value="{{ user.billing.name }}">
											</div>
										</div>
										{% if store.settings.cart.field_billing_phone != 'hidden' %}
											<div class="col-sm-4">
												<div class="form-group">
													<label for="billing_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_billing_phone == 'required' ? '<small class="normal">(*)</small>' }}</label>
													<input type="tel" name="billing_phone" id="billing_phone" autocomplete="billing tel" class="form-control intl-validate" value="{{ user.billing.phone }}" placeholder="{{ store.settings.cart.field_billing_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}">
												</div>
											</div>
										{% endif %}
									</div>

									<div class="row">
										<div class="col-sm-12">
											<div class="form-group">
												<label for="billing_address">{{ 'lang.storefront.form.address.label'|t }} <small class="normal">(*)</small></label>
												<div class="row">
													<div class="col-sm-8">
														<input type="text" id="billing_address" autocomplete="billing address-line1" class="form-control" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="billing_address" value="{{ user.billing.address }}" data-places="route">
													</div>
													<div class="col-sm-4">
														<label for="billing_address_extra" class="sr-only">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
														<input type="text" class="form-control" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="billing_address_extra" id="billing_address_extra" autocomplete="billing address-line2" value="{{ user.billing.address_extra }}">
													</div>
												</div>
											</div>
										</div>
									</div>

									<div class="row">
										<div class="col-sm-3">
											<div class="form-group">
												<label for="billing_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <small class="normal">(*)</small></label>
												<input type="text" name="billing_zip_code" id="billing_zip_code" autocomplete="billing postal-code" class="form-control" value="{{ user.billing.zip_code }}" data-places="postal_code">
											</div>
										</div>
										<div class="col-sm-5">
											<div class="form-group">
												<label for="billing_city">{{ 'lang.storefront.form.city.label'|t }} <small class="normal">(*)</small></label>
												<input type="text" name="billing_city" id="billing_city" autocomplete="billing address-level2" class="form-control" value="{{ user.billing.city }}" data-places="locality">
											</div>
										</div>
										<div class="col-sm-4">
											<div class="form-group">
												<label for="billing_country">{{ 'lang.storefront.form.country.label'|t }} <small class="normal">(*)</small></label>
												<select name="billing_country" id="billing_country" autocomplete="billing country" class="form-control">
													<option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
													{% for key, country in countries %}
														<option value="{{ key }}" {% if user.billing.country_code == key %} selected {% endif %}>{{ country }}</option>
													{% endfor %}
												</select>
											</div>
										</div>
									</div>
								</div>

							{% endif %}

						{% endif %}

						<div class="row">
							<div class="col-sm-12 margin-top">
								<div class="form-group">
									<label for="observations">{{ 'lang.storefront.order.observations'|t }} <small class="muted">({{ 'lang.storefront.form.optional.placeholder'|t }})</small></label>
									<textarea cols="80" rows="4" class="form-control" id="observations" name="observations" placeholder="{{ 'lang.storefront.cart.data.observations.placeholder'|t }}">{{ user.observations }}</textarea>
								</div>
							</div>
						</div>
					</div>

					<div class="col-sm-12 col-sm-offset-0 col-md-3 col-md-offset-1">
						<h3 class="h1 margin-top-0 margin-bottom">{{ 'lang.storefront.cart.order_summary.title'|t }}</h3>

						<h3 class="margin-top-0">{{ 'lang.storefront.layout.subtotal.title'|t }}</h3>
						<p><span class="h4 text-muted">{{ cart.subtotal | money_with_sign }}</span></p><br>

						{% if cart.discount %}
							<h3 class="margin-top-0">
								<a class="link-inherit margin-top-0" data-toggle="collapse" href="#discount-detail" role="button" aria-expanded="true" aria-controls="discount-detail">{{ 'lang.storefront.order.discount'|t }} {{ icons('angle-down') }}</a>
							</h3>
							<p class="margin-0"><span class="h4 text-muted">{{ '- ' ~ cart.discount | money_with_sign }}</span></p>

							<div class="collapse in margin-left-xs text-muted" id="discount-detail">
								<br>
								{% if cart.coupon %}
									<div>
										<h4 class="margin-top-0 normal inline">{{ 'lang.storefront.order.discount.coupon'|t }}:</h4>
											<span class="h4 text-muted ">{{ cart.coupon.type == 'shipping' ? 'lang.storefront.cart.order_summary.free_shipping'|t : '- ' ~ cart.coupon.discount | money_with_sign }}</span>
									</div>
								{% endif %}
								{% if cart.rewards %}
									<div class="{{ cart.coupon ? 'margin-top-xs' }}">
										<h4 class="margin-top-0 normal inline">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }}:</h4>
											<span class="h4 text-muted">{{ '- ' ~ cart.rewards.discount | money_with_sign }}</span>
									</div>
								{% endif %}
							</div>
							<br>
						{% endif %}

						{% set no_shipping_text = 'lang.storefront.cart.order_summary.shipping.calculating.text'|t ~ ' <span data-toggle="tooltip" data-placement="top" title="' ~ 'lang.storefront.cart.order_summary.shipping.calculating.tooltip'|t ~ '">'~ icons('question-circle') ~'</span>' %}
						<h3 class="margin-top-0">{{ 'lang.storefront.cart.order_summary.shipping.title'|t }}</h3>
						<p class="h4 text-muted">{{ cart.shipping_methods ? (user.shipping_method ? (cart.coupon.type == 'shipping' or cart.total_shipping == 0 ? 'lang.storefront.cart.order_summary.shipping_total.free'|t : cart.total_shipping | money_with_sign) : no_shipping_text) : cart.total_shipping | money_with_sign }}</p><br>

						{% if cart.total_payment %}
							<h3 class="margin-top-0">{{ 'lang.storefront.cart.order_summary.total_payment'|t }} <span data-toggle="tooltip" data-placement="top" title="{{ user.payment_method.title }}">{{ icons('question-circle') }}</span></h3>
							<p class="h4 text-muted">{{ cart.total_payment | money_with_sign }}</p><br>
						{% endif %}

						{% if not store.taxes_included or cart.total_taxes == 0 %}
							<h3 class="margin-top-0">{{ user.l10n.tax_name }}</h3>
							<p class="h4 text-muted">{{ cart.total_taxes | money_with_sign }}</p><br>
						{% endif %}

						<div class="well well-default {{ store.theme_options.well_default_shadow }} well-dark">
							<h3 class="h1 margin-top-0">{{ 'lang.storefront.order.total'|t }}</h3>
							<p class="h1 price bold">{{ cart.total | money_with_sign }}</p>

							{% if store.taxes_included and cart.total_taxes > 0 %}
								<div>
									<small class="text-muted">{{ 'lang.storefront.cart.order_summary.taxes_included'|t([user.l10n.tax_name, cart.total_taxes|money_with_sign]) }}</small>
								</div>
							{% endif %}
						</div>

						{% if cart.coupon %}
							<hr>

							<div class="coupon-code">
								<label for="cupao">{{ 'lang.storefront.cart.order_summary.coupon_code.title'|t }}</label>

								<div class="coupon-code-label margin-top-xxs">
									<span class="label label-light-bg h5">
										{{ icons('tags') }}
										<span class="coupon-code-text">{{ cart.coupon.code }}</span>
										<a href="{{ site_url('cart/coupon/remove') }}" class="btn-close">{{ icons('times') }}</a>
									</span>
								</div>
							</div>
						{% endif %}

						{% if cart.rewards %}
							<hr>

							<div class="cart-rewards">
								<label for="rewards">{{ rewards_label }}</label>

								<div class="cart-rewards-label margin-top-xxs {{ cart.rewards ? '' : 'hidden' }}">
									<span class="label label-light-bg h5">
										{{ icons('trophy') }}
										<span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
										<a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
									</span>
								</div>
							</div>
						{% endif %}

						<hr>

						<p><button class="btn btn-lg btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }} ›</button></p>
					</div>

				</div>

			{{ form_close() }}

		</div>
	</section>

{% endblock %}

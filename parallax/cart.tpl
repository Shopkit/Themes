{#
Description: Shopping cart page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<h1>{{ 'lang.storefront.cart.title'|t }}</h1>
			<h2 class="sr-only">{{ 'lang.storefront.cart.title'|t }}</h2>

			<ol class="breadcrumb margin-bottom-lg hidden-xs">
				<li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
				<li class="active">{{ 'lang.storefront.cart.title'|t }}</li>
			</ol>

			<div class="margin-bottom visible-xs"></div>

			{% if cart.items %}
				{{ form_open('cart/post/data', {'class' : 'form'}) }}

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

						{% if store.settings.rewards.active and cart.total_rewards_to_earn and store.settings.rewards.message_checkout %}
							<div class="callout callout-info">
								<i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
								{{ store.settings.rewards.message_checkout|rewards_message(cart.total_rewards_to_earn) }}
							</div>
						{% endif %}

						<div class="table-responsive hidden-xs">
							<table class="table table-cart well-featured {{ store.theme_options.well_featured_shadow }}">
								<thead>
									<tr>
										<th colspan="2">{{ 'lang.storefront.account.orders.order.product.title'|t }}</th>
										<th>{{ 'lang.storefront.layout.product.quantity'|t }}</th>
										<th class="text-right">{{ 'lang.storefront.layout.subtotal.title'|t }}</th>
										<th class="text-center">{{ 'lang.storefront.layout.button.remove'|t }}</th>
									</tr>
								</thead>

								<tbody>

									{% for item in cart.items %}
										<tr data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
											<td class="cart-img"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy"></td>
											<td class="product-name">
												<h4 class="normal margin-top-0 margin-bottom-xxs"><a href="{{ item.product_url }}">{{ item.title }}</a></h4>

												<div class="unit-price text-muted small">{{ 'lang.storefront.cart.product.unit_price.label'|t }} <span class="semi-bold">{{ item.price | money_with_sign }}</span></div>


												{% if item.extras %}
                                                    <div class="items-extra-wrapper">
                                                        <a href="#item-extra-{{ item.item_id }}" class=" margin-top-xxs inline-block small text-default" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                        <ul class="list-group extra-options collapse margin-bottom-0 margin-top-xs" id="item-extra-{{ item.item_id }}">
                                                            {% for key, extra in item.extras %}
                                                                <li class="list-group-item">
                                                                    <div class="list-group-item-header">
                                                                        <h6 class="no-margin semi-bold">{{ extra.title }}</h6>
                                                                        <span class="badge badge-transparent normal"><span class="text-muted">{{ extra.qty }}x</span> {{ extra.price ?  extra.price | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }}</span>
                                                                    </div>
                                                                    <div class="text-truncate small margin-top-xxs" style="max-width: 200px; min-width: 100%" data-toggle="tooltip" title="{{ extra.value }}">{{ extra.value }}</div>
                                                                </li>
                                                            {% endfor %}
                                                        </ul>
                                                    </div>
                                                {% endif %}
											</td>
											<td class="text-nowrap">
												{% if user.wholesale is same as(true) %}
													{% set effective_min_qty = item.min_quantity_wholesale ?? (item.wholesale ? null : item.min_quantity) %}
													{% set effective_max_qty = item.max_quantity_wholesale ?? (item.wholesale ? null : item.max_quantity) %}
												{% else %}
													{% set effective_min_qty = item.min_quantity %}
													{% set effective_max_qty = item.max_quantity %}
												{% endif %}
												<div class="form-group">
													<label class="sr-only" for="qtd[{{ item.item_id }}]">{{ 'lang.storefront.layout.product.quantity'|t }}</label>
													<input class="form-control input-sm input-qtd" type="number" value="{{ item.qty }}" min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" {% endif %} name="qtd[{{ item.item_id }}]" {% if item.stock_sold_single %} data-toggle="tooltip" data-placement="bottom" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
												</div>&nbsp;<button type="submit" formaction="{{ site_url('cart/post/update') }}" class="btn btn-default btn-sm">{{ icons('sync') }}</button>
											</td>
											<td class="text-right text-nowrap">{{ item.subtotal | money_with_sign }}</td>
											<td class="text-center"><a href="{{ item.remove_link }}" class="btn btn-default btn-sm">{{ icons('trash') }}</a></td>
										</tr>
									{% endfor %}

								</tbody>
							</table>
						</div>

						<div class="mobile-cart well-featured {{ store.theme_options.well_featured_shadow }} margin-bottom visible-xs">
                            {% for item in cart.items %}
                                <div class="cart-item" data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                    <div class="cart-item-header">
                                        <div class="cart-img">
                                            <a href="{{ item.product_url }}"><img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.title|e }}" title="{{ item.title|e }}"></a>
                                        </div>

                                        <div class="cart-item-details">
                                            <div class="cart-item-title">
                                                <a href="{{ item.product_url }}" class="semi-bold"><h6>{{ item.title }}</h6></a>
                                                <div class="unit-price text-muted small">{{ 'lang.storefront.cart.product.unit_price.label'|t }} <span class="semi-bold">{{ item.price | money_with_sign }}</span></div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="cart-item-controls">
                                        {% if item.extras %}
                                            <div class="cart-item-extras well-default {{ store.theme_options.well_default_shadow }}">
                                                <a href="#mobile-item-extra-{{ item.item_id }}" class="inline-block small" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                <ul class="list-group extra-options collapse margin-bottom-0 margin-top-xs" id="mobile-item-extra-{{ item.item_id }}">
                                                    {% for key, extra in item.extras %}
                                                        <li class="list-group-item">
                                                            <div class="list-group-item-header">
                                                                <h6 class="margin-0 semi-bold">{{ extra.title }}</h6>
                                                                <span class="badge badge-transparent normal"><span class="text-muted">{{ extra.qty }}x</span> {{ extra.price ?  extra.price | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }}</span>
                                                            </div>
                                                            <div class="text-truncate small margin-top-xxs" style="max-width: 200px; min-width: 100%" data-toggle="tooltip" title="{{ extra.value }}">{{ extra.value }}</div>
                                                        </li>
                                                    {% endfor %}
                                                </ul>
                                            </div>
                                        {% endif %}

                                        <div class="cart-item-actions">
                                            <div class="form-group">
                                                <span class="qty-btn minus">{{ icons('minus') }}</span>
                                                {% if user.wholesale is same as(true) %}
                                                    {% set effective_min_qty = item.min_quantity_wholesale ?? (item.wholesale ? null : item.min_quantity) %}
                                                    {% set effective_max_qty = item.max_quantity_wholesale ?? (item.wholesale ? null : item.max_quantity) %}
                                                {% else %}
                                                    {% set effective_min_qty = item.min_quantity %}
                                                    {% set effective_max_qty = item.max_quantity %}
                                                {% endif %}
                                                <input class="form-control input-qtd" type="text" value="{{ item.qty }}" min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" {% endif %} name="qtd[{{ item.item_id }}]" {% if item.stock_sold_single %} data-toggle="tooltip" data-placement="left" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %} id="qty-{{ item.item_id }}">
                                                <span class="qty-btn plus">{{ icons('plus') }}</span>
                                            </div>

                                            <div class="cart-item-subtotal">
                                                <span class="cart-price bold price">{{ item.subtotal | money_with_sign }}</span>
                                                <a href="{{ item.remove_link }}" class="btn inline-block cart-remove-product-url">{{ icons('trash') }}</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            {% endfor %}
							<button type="submit" formaction="{{ site_url('cart/post/update') }}" class="hidden">{{ icons('sync', 'fa-lg') }}</button>
                        </div>

						{% if store.settings.cart.related_products_intelligent %}
							<div class="related-products margin-top affected-by-mobile-nav hidden" data-load="related-products" data-href="{{ site_url('related-products') }}" data-products="{{ cart.items|column('product_id')|json_encode }}" data-num-products="4" data-products-per-row="4" data-css-class-wrapper="cart-related-products" data-type="intelligent">
								<div class="text-center">
									<h3>{{ 'lang.storefront.cart.related_products.title'|t }}</h3>
									<div class="related-products-placement product-list-small margin-top"></div>
								</div>
							</div>
						{% endif %}
					</div>

					<div class="order-resume-container col-sm-12 col-sm-offset-0 col-md-3 col-md-offset-1">
						<div class="order-resume">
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

							<hr>

							<div class="coupon-code">
								<label for="cupao">{{ 'lang.storefront.cart.order_summary.coupon_code.title'|t }}</label>

								<div class="coupon-code-input {{ not cart.coupon ? '' : 'hidden' }}">
									<div class="input-group">
										<input type="text" value="{{ cart.coupon.code }}" class="form-control" id="cupao" name="cupao" placeholder="{{ 'lang.storefront.cart.order_summary.coupon_code.placeholder'|t }}">
										<div class="input-group-btn">
											<button type="submit" formaction="{{ site_url('cart/coupon/add') }}" class="btn btn-default">{{ 'lang.storefront.cart.order_summary.coupon_code.button'|t }}</button>
										</div>
									</div>
								</div>

								<div class="coupon-code-label margin-top-xxs {{ cart.coupon ? cart.coupon.code : 'hidden' }}">
									<span class="label label-light-bg h5">
										{{ icons('tags') }}
										<span class="coupon-code-text">{{ cart.coupon.code }}</span>
										<a href="{{ site_url('cart/coupon/remove') }}" class="btn-close">{{ icons('times') }}</a>
									</span>
								</div>
							</div>

							{% if user.is_logged_in and store.settings.rewards.active and user.rewards %}
								<hr>

								<div class="cart-rewards">
									<label for="rewards">{{ rewards_label }}</label>
									<p class="{{ not cart.rewards ? '' : 'hidden' }}">{{ store.settings.rewards.message_redeem_checkout|rewards_message(user.rewards) }}</p>
									<div class="cart-rewards-input {{ not cart.rewards ? '' : 'hidden' }}">
										<div class="input-group">
											<input type="number" value="" class="form-control" id="rewards" name="rewards" placeholder="{{ 'lang.storefront.cart.order_summary.cart_rewards.placeholder'|t([rewards_label|lower]) }}" min="0" max="{{ user.rewards }}">
											<div class="input-group-btn">
												<button type="submit" formaction="{{ site_url('cart/rewards/add') }}" class="btn btn-default">{{ 'lang.storefront.cart.order_summary.cart_rewards.button'|t }}</button>
											</div>
										</div>
									</div>
								</div>

								<div class="cart-rewards-label margin-top-xxs {{ cart.rewards ? '' : 'hidden' }}">
									<span class="label label-light-bg h5">
										{{ icons('trophy') }}
										<span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
										<a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
									</span>
								</div>
							{% endif %}

							<hr>

							<p><button type="submit" formaction="{{ site_url('cart/post/data') }}" class="btn btn-lg btn-primary {{ store.theme_options.button_primary_shadow }} margin-top-xs">{{ 'lang.storefront.layout.button.checkout'|t }} ›</button></p>

							<div id="payment-method-messaging-element"></div>
						</div>
					</div>
				</div>

				{{ form_close() }}
			{% else %}
				<p class="h2 margin-top-lg">{{ 'lang.storefront.cart.no_products'|t }}</p>
			{% endif %}

		</div>

	</section>

{% endblock %}

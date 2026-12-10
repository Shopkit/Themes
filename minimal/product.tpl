{#
Description: Product Page
#}

{% macro wishlist_block(product, user) %}
	{% if user.is_logged_in %}
		{% if not product.wishlist.status %}
			<p class="wishlist margin-top-sm margin-bottom-0"><a href="{{ product.wishlist.add_url }}" class="text-muted">{{ icons('heart') }} {{ 'lang.storefront.product.wishlist.add'|t }}</a></p>
		{% else %}
			<p class="wishlist margin-top-sm margin-bottom-0 added"><a href="{{ product.wishlist.remove_url }}" class="text-muted">{{ icons('heart') }} {{ 'lang.storefront.product.wishlist.remove'|t }}</a></p>
		{% endif %}
	{% endif %}
{% endmacro %}

{% import _self as product_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set product_is_vendible = product.status == 1 or (product.status == 3 and product.stock.stock_backorder) %}
	{% set product_title = product.title|e_attr %}

	<div class="{{ layout_container }}">

		<ol class="breadcrumb hidden-xs">
			<li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
			{% if product.categories|first.active %}
				<li><a href="{{ product.categories|first.url }}">{{ product.categories|first.title }}</a></li>
			{% endif %}
			<li class="active">{{ product.title }}</li>
		</ol>

		<article class="product-detail">

			<div class="big-image-holder">
				<img alt="{{ product.image.alt ? product.image.alt : product_title }}"/>
				<a class="btn-close" href="#">{{ icons('times') }}</a>
			</div>

			<div class="row">
				<div class="col-md-7 col-lg-6">

					<div class="slideshow slideshow-product">

						<div class="loader">{{ icons('sync', 'fa-spin') }}</div>

						<a href="#" class="btn-zoom">{{ icons('search-plus') }}</a>

						<div class="flexslider">
							<ul class="slides">

								<li class="slide">
									{% if product.image.video_url %}
										{# Display video with controls #}
										<video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ product.image.full }}" class="img-responsive" width="600" aria-label="{{ product.image.alt ? product.image.alt : product_title }}">
											<source src="{{ product.image.video_url }}" type="video/mp4">
											{{ product.image.alt ? product.image.alt : product_title }}
										</video>
									{% else %}
										<a href="{{ product.image.full }}" data-image="{{ product.image.full }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.full }}" alt="{{ product.image.alt ? product.image.alt : product_title }}" title="{{ product_title }}" width="600" class="lazy"></a>
									{% endif %}
								</li>

								{% if product.images %}
									{% for image in product.images %}
										<li class="slide">
											{% if image.video_url %}
												{# Display video with controls #}
												<video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ image.full }}" class="img-responsive" width="600" aria-label="{{ image.alt ? image.alt : product_title }}">
													<source src="{{ image.video_url }}" type="video/mp4">
													{{ image.alt ? image.alt : product_title }}
												</video>
											{% else %}
												<a href="{{ image.full }}" data-image="{{ image.full }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ image.full }}" alt="{{ image.alt ? image.alt : product_title }}" title="{{ product_title }}" width="600" class="lazy"></a>
											{% endif %}
										</li>
									{% endfor %}
								{% endif %}

							</ul>
						</div>
					</div>

				</div>

				<div class="col-md-5 col-md-offset-0 col-lg-5 col-lg-offset-1">

					{% if product.file %}
						<div class="row">
							<div class="col-xs-10">
								<h1 class="product-title">{{ product.title }}</h1>
							</div>
							<div class="col-xs-2 text-right">
								<a target="_blank" href="{{ product.file }}" class="text-muted file-download">{{ icons('download') }}</a>
							</div>
						</div>
					{% else %}
						<h1 class="product-title">{{ product.title }}</h1>
					{% endif %}

					<div class="row block-price">
						<div class="col-xs-6 col-md-8 col-lg-7">

							<div>

								{% if product.price_on_request == true %}
									<span class="data-product-price price margin-right-xs">{{ 'lang.storefront.macros.product.price_on_request'|t }}</span>
									<del class="promo-price"></del>
								{% else %}
									{% if product.promo == true %}
										<span class="data-product-price price margin-right-xs" data-price="{{ product.price_promo }}">{{ product.price_promo | money_with_sign }}</span>
										<del class="promo-price margin-right-xs">{{ product.price | money_with_sign }}</del>
									{% else %}
										<span class="data-product-price price margin-right-xs" data-price="{{ product.price }}">{{ product.price | money_with_sign }}</span>
										<del class="promo-price"></del>
									{% endif %}
								{% endif %}

								<div class="data-product-info">
									{% if user.wholesale is same as(true) and product.wholesale == true and store.settings.wholesale.show_regular_price %}
										<small class="text-muted block">{{ 'lang.storefront.product.wholesale.regular_price'|t }} <span class="data-price-non-wholesale">{{ product.price_non_wholesale | money_with_sign }}</span></small>
									{% endif %}

									{% if (product.wholesale != true or (product.wholesale == true and not user.wholesale)) and product.quantity_tiers|filter(t => t.wholesale == 0 and t.qty_from == 1) is not empty %}
										<small class="text-muted block">{{ 'lang.storefront.product.quantity_tiers.regular_price'|t }} {{ (product.tier.price_before_tier ?? product.price) | money_with_sign }}</small>
									{% endif %}

									{% if product.wholesale != true or (product.wholesale == true and not user.wholesale) %}
										<small class="text-muted block promo-percentage {% if product.price_promo_percentage == false %}hidden{% endif %}">
											{{ 'lang.storefront.product.discount_info'|t([ product.price_promo_percentage == true ? product.price_promo_percentage]) }}
										</small>
									{% endif %}

									{% if product.tax > 0 %}
										{% if store.taxes_included == false %}
											<small class="text-muted block"><em>{{ 'lang.storefront.product.tax.percentage_info'|t([user.l10n.tax_name, product.tax]) }}</em></small>
										{% else %}
											<small class="text-muted block"><em>{{ 'lang.storefront.product.tax_included_info'|t([user.l10n.tax_name]) }}</em></small>
										{% endif %}
									{% endif %}
								</div>

								{% if product.guarantee.garan or (product.eprel.icons and product.eprel.sheet_url) %}
									<p class="margin-top-sm product-guarantee-labels">
										{% if product.guarantee.garan %}
											{{ generic_macros.guarantee_label(product.guarantee, 'product-guarantee-modal') }}
										{% endif %}
										{% if product.eprel.icons and product.eprel.sheet_url %}
										<a href="{{ product.eprel.sheet_url }}" target="_blank" rel="noopener" class="energy-label-link">
											{% for icon in product.eprel.icons %}
												<img src="{{ icon }}" alt="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" title="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" width="55">
											{% endfor %}
										</a>
										{% endif %}
									</p>
								{% endif %}
							</div>

						</div>

						<div class="col-xs-6 col-md-4 col-lg-5">
							<div class="text-center share pull-right">
								<h2 class="text-muted text-uppercase">{{ 'lang.storefront.product.share.label'|t }}</h2>
								<a target="_blank" href="http://www.facebook.com/sharer.php?u={{ product.url }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a> &nbsp;
								<a target="_blank" href="https://wa.me/?text={{ "#{product.title}: #{product.url}"|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp') }}</a> &nbsp;
								<a target="_blank" href="https://twitter.com/share?url={{ product.url }}&text={{ character_limiter(description, 100)|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a> &nbsp;
								<a target="_blank" href="https://pinterest.com/pin/create/bookmarklet/?media={{ product.image.full }}&url={{ product.url }}&description={{ product.title|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a>
							</div>
						</div>
					</div>

					{% if product.campaign and product.campaign.campaign_layout != 'minimal_layout' %}
                        {{ generic_macros.product_campaign_block(product.campaign, product.price_vendible) }}
                    {% endif %}

					{% if store.settings.rewards.active and store.settings.rewards.message_product %}
						<div class="callout callout-info {{ product.rewards == 0 ? 'hidden' }}">
							<i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
							{{ store.settings.rewards.message_product|rewards_message(product.rewards) }}
						</div>
					{% endif %}

					{% set wholesale_flag = (user.wholesale is same as(true) and product.wholesale == true) ? 1 : 0 %}
					{% set effective_max_qty = wholesale_flag == 1
						? (product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity))
						: product.stock.max_quantity %}
					{% set active_tiers = [] %}
					{% for t in product.quantity_tiers %}
						{% if t.wholesale == wholesale_flag and (effective_max_qty is null or t.qty_from <= effective_max_qty) %}
							{% set active_tiers = active_tiers|merge([t]) %}
						{% endif %}
					{% endfor %}
					{% if active_tiers is not empty and product_is_vendible %}
						<div class="quantity-tiers-table {{ product.price_on_request ? 'hidden' }}" data-wholesale-flag="{{ wholesale_flag }}" data-quantity-tiers="{{ active_tiers|json_encode|e('html_attr') }}">
							<table class="table table-condensed">
								<thead>
									<tr>
										<th>{{ 'lang.storefront.product.quantity_tiers.qty'|t }}</th>
										<th class="text-right">{{ 'lang.storefront.product.quantity_tiers.discount'|t }}</th>
										<th class="text-right">{{ 'lang.storefront.product.quantity_tiers.price'|t }}</th>
									</tr>
								</thead>
								<tbody>
								{% for tier in active_tiers %}
									<tr class="quantity-tier-row" data-qty-from="{{ tier.qty_from }}" data-qty-to="{{ tier.qty_to }}" data-unit-price="{{ tier.unit_price }}">
										<td>
											{% if not tier.qty_to %}
												{{ tier.qty_from }}+
											{% elseif tier.qty_to == tier.qty_from %}
												{{ tier.qty_from }}
											{% else %}
												{{ tier.qty_from }} &ndash; {{ tier.qty_to }}
											{% endif %}
										</td>
										<td class="text-right tier-discount-percent">{{ tier.discount_percent }}%</td>
										<td class="text-right tier-unit-price">{{ tier.unit_price|money_with_sign }}</td>
									</tr>
								{% endfor %}
								</tbody>
							</table>
						</div>
					{% endif %}

					{% if product.status == 1 or (product.status == 3 and product.stock.stock_backorder) %}

						{{ form_open_cart(product.id, { 'class' : 'add-cart' }) }}

							{% if product.option_groups %}

								<div class="well well-default {{ store.theme_options.well_default_shadow }}">
									<div class="row">

										{% for option_groups in product.option_groups %}
											<div class="col-sm-{{ 12 / product.option_groups|length }}">

												<label for="{{ option_groups.title|slug }}">{{ option_groups.title }}</label>

												<select class="form-control select-product-options" name="option[]" id="{{ option_groups.title|slug }}">
													{% for option in option_groups.options %}
														<option value="{{ option.id }}" data-title="{{ option.title }}">
															{{ option.title }}
														</option>
													{% endfor %}
												</select>
											</div>
										{% endfor %}

									</div>
								</div>
							{% endif %}

							{% if product.extra_options %}
								<div class="extra-options margin-bottom {{ product.option_groups or not product_is_vendible  ? 'hidden' : '' }}">
									{% for extra_option in product.extra_options %}
										{% set field_disabled = extra_option.required ? '' : 'disabled' %}
										{% set field_required = extra_option.required ? 'required' : '' %}
										{% set field_checked = extra_option.required ? 'checked' : '' %}
										{% set field_hidden = extra_option.required ? '' : 'hidden' %}
										{% set field_size = extra_option.size ? 'maxlength="'~ extra_option.size ~'"' : 'maxlength="'~ (extra_option.type == 'textarea' ? '512' : '255') ~'"' %}
										{% set field_tip_title = extra_option.description ~ (extra_option.description and extra_option.single_quantity and extra_option.price ? '. ' : '') ~ (extra_option.single_quantity and extra_option.price ? 'lang.storefront.product.extra_options.single_quantity_info'|t : '') %}
										{% set field_tip = field_tip_title ? '<span data-toggle="tooltip" data-placement="top" title="'~ field_tip_title ~'">'~ icons('question-circle') ~'</span>' : ''  %}
										{% set field_description = extra_option.description ? extra_option.description : 'lang.storefront.product.extra_options.type_value'|t %}

										<div class="extra-option margin-bottom-0 margin-top-xs well well-default {{ store.theme_options.well_default_shadow }} well-sm" data-id="{{ extra_option.alias }}">
											{% if extra_option.type == 'input' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
													</label> {{ field_tip }}
												</div>
												<input type="text" class="margin-top-xs form-control {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

											{% elseif extra_option.type == 'textarea' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
													</label> {{ field_tip }}
												</div>
												<textarea class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}></textarea>

											{% elseif extra_option.type == 'select' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
													</label> {{ field_tip }}
												</div>
												<select class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" {{ field_required }} {{ field_disabled }}>
													<option value="" selected disabled>{{ 'lang.storefront.product.extra_options.select_option'|t }}</option>
													{% for option in extra_option.options %}
														<option value="{{ option|e }}">{{ option }}</option>
													{% endfor %}
												</select>

											{% elseif extra_option.type == 'checkbox' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" value="1" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
													</label> {{ field_tip }}
												</div>

											{% elseif extra_option.type == 'date' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
													</label> {{ field_tip }}
												</div>
												<input type="text" data-datepicker class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

											{% elseif extra_option.type == 'color' %}
												<div class="checkbox margin-0">
													<label>
														<input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
														{{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }} <span class="extra-option-option-label hidden">- <span></span></span>
													</label> {{ field_tip }}
												</div>
												<div class="list-colors {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}">
													{% for option in extra_option.options %}
														{% set option_background = option.type == 'color' ? 'background:'~ option.color ~';' : 'background:url('~ option.file.images.square ~') center / contain no-repeat;' %}
														<label for="{{ extra_option.alias ~ '_' ~ loop.index0 }}" class="relative badge badge-md extra-option-badge margin-top-xs margin-right-xxs" data-toggle="tooltip" title="{{ option.title }}">
															<div class="badge-color" style="{{ option_background }}"></div>
															<input type="radio" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ extra_option.alias ~ '_' ~ loop.index0 }}" value="{{ option.title }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>
														</label>
													{% endfor %}
												</div>
											{% endif %}
										</div>
									{% endfor %}
								</div>
							{% endif %}

							{% if user.wholesale is same as(true) %}
								{% set effective_min_qty = product.stock.min_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.min_quantity) %}
								{% set effective_max_qty = product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity) %}
							{% else %}
								{% set effective_min_qty = product.stock.min_quantity %}
								{% set effective_max_qty = product.stock.max_quantity %}
							{% endif %}
							{% set has_extra_options = product.extra_options is not empty %}

							<div class="data-product-info margin-bottom">
								<div class="row">
									<div class="col-sm-7 col-md-12 col-lg-7">
										<input type="number" class="form-control" value="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" min="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" {% endif %} name="qtd" aria-label="{{ 'lang.storefront.cart.product.qty'|t }}" {% if product.stock.stock_sold_single %} data-toggle="tooltip" data-placement="bottom" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
										<button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} text-uppercase">{{ icons('cart-plus') }} {{ 'lang.storefront.layout.button.buy'|t }}</button>
									</div>
									<div class="col-sm-5 col-md-12 col-lg-5">
										{{ product_macros.wishlist_block(product, user) }}
									</div>
								</div>
								{% if effective_min_qty or effective_max_qty %}
									{% set min_unit = effective_min_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
									{% set max_unit = effective_max_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
									<small class="text-muted help-block qty-limits">
										{% if effective_min_qty and effective_max_qty %}
											{{ 'lang.storefront.product.qty_info_min_max'|t|format(effective_min_qty, min_unit, effective_max_qty, max_unit) }}
										{% elseif effective_min_qty %}
											{{ 'lang.storefront.product.qty_info_min'|t|format(effective_min_qty, min_unit) }}
										{% elseif effective_max_qty %}
											{{ 'lang.storefront.product.qty_info_max'|t|format(effective_max_qty, max_unit) }}
										{% endif %}
									</small>
								{% endif %}
							</div>

							<div class="data-product-on-request">
								<div class="row">
									<div class="col-sm-7 col-md-12 col-lg-7">
										<a href="{{ site_url("contact?p=") ~ 'lang.storefront.product.label'|t([product.title])|url_encode }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} text-uppercase price-on-request">{{ icons('envelope') }} {{ 'lang.storefront.product.contact.button'|t }}</a>
									</div>
									<div class="col-sm-5 col-md-12 col-lg-5">
										{{ product_macros.wishlist_block(product, user) }}
									</div>
								</div>
							</div>

							{% set product_reference = product.reference and store.theme_options.show_product_sku == 'show' %}
							{% set product_barcode = product.barcode and store.theme_options.show_product_barcode == 'show' %}
							{% if product.stock.stock_show or product_reference or product_barcode %}
								<p class="text-muted small margin-top-xs margin-bottom-0{{ product.guarantee and not product.guarantee.garan ? ' margin-bottom-0' : '' }}">
									{% if product.stock.stock_show %}
										<span class="product-stock-qty">{{ 'lang.storefront.account.wishlist.stock_units'|t([product.stock.stock_qty]) }} {{ product_reference or product_barcode  ? ' | ' }}</span>
									{% endif %}
									{% if product_reference %}
										<span class="product-sku">{{ 'lang.storefront.product.sku.label'|t }} <span class="sku">{{ product.reference }}</span></span> {{ product_barcode  ? ' | ' }}
									{% endif %}
									{% if product_barcode %}
										<span class="product-ean">{{ 'lang.storefront.product.ean.label'|t }} <span class="ean">{{ product.barcode }}</span></span>
									{% endif %}
								</p>
							{% endif %}
							{% if product.guarantee and not product.guarantee.garan %}
							    <p class="margin-top-0">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-muted') }}</p>
							{% endif %}

						{{ form_close() }}

						<div id="payment-method-messaging-element"></div>

					{% elseif product.status == 3 %}
						<div class="well well-default {{ store.theme_options.well_default_shadow }} data-product-out_of_stock">
							{{ 'lang.storefront.product.status.out_of_stock'|t }}
						</div>
							{% if product.guarantee and not product.guarantee.garan %}
							    <p class="margin-top-0">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-muted') }}</p>
							{% endif %}
						{{ product_macros.wishlist_block(product, user) }}

					{% elseif product.status == 4 %}
						<div class="well well-default {{ store.theme_options.well_default_shadow }}">
							{{ 'lang.storefront.product.status.soon'|t }}
						</div>
						{% if product.guarantee and not product.guarantee.garan %}
						    <p class="margin-top-0">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-muted') }}</p>
						{% endif %}
						{{ product_macros.wishlist_block(product, user) }}

					{% endif %}

					{% if product.tabs %}
						<div class="panel-group product-tabs margin-top" id="product-tabs" role="tablist" aria-multiselectable="true">
							{% if product.description or product.campaign %}
								<div class="panel panel-default well-featured {{ store.theme_options.well_featured_shadow }}">
									<div class="panel-heading" role="tab" id="tab_description">
										<h4 class="panel-title"><a role="button" data-toggle="collapse" data-parent="#product-tabs" href="#panel_description" aria-expanded="true" aria-controls="panel_description">{{ 'lang.storefront.product.description.label'|t }}</a></h4>
									</div>
									<div id="panel_description" class="panel-collapse collapse in" role="tabpanel" aria-labelledby="tab_description">
										<div class="panel-body">
											{% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                                {{ generic_macros.product_campaign_simple(product.campaign) }}
                                            {% endif %}
											{{ product.description }}
										</div>
									</div>
								</div>
							{% endif %}

							{% for tab in product.tabs %}
								<div class="panel panel-default well-featured {{ store.theme_options.well_featured_shadow }}">
									<div class="panel-heading" role="tab" id="tab_{{ tab.slug }}">
										<h4 class="panel-title"><a role="button" data-toggle="collapse" data-parent="#product-tabs" href="#panel_{{ tab.slug }}" aria-expanded="true" aria-controls="panel_{{ tab.slug }}">{{ tab.title }}</a></h4>
									</div>
									<div id="panel_{{ tab.slug }}" class="panel-collapse collapse" role="tabpanel" aria-labelledby="tab_{{ tab.slug }}">
										<div class="panel-body">{{ tab.content }}</div>
									</div>
								</div>
							{% endfor %}
						</div>
					{% else %}
						<div class="description">
							{% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                {{ generic_macros.product_campaign_simple(product.campaign) }}
                            {% endif %}
							{{ product.description }}
						</div>
					{% endif %}

					{% if product.custom_fields or product.brand or product.tags %}
						<div class="table-product-attributes margin-bottom margin-top">
							<div class="table-responsive">
								<table class="table">
									{% if product.brand %}
										<tr class="product-brand">
											<th>{{ 'lang.storefront.product.brand.label'|t }}</th>
											<td><a href="{{ product.brand.url }}" class="text-link">{{ product.brand.title }}</a></td>
										</tr>
									{% endif %}

									{% if product.tags %}
										<tr class="product-tags">
											<th>{{ 'lang.storefront.product.tags.label'|t }}</th>
											<td>
												<ul class="list-inline list-unstyled">
													{% for tag in product.tags %}<li><a href="{{ tag.url }}" class="product-tag label label-outline">{{ tag.title }}</a></li>{% endfor %}
												</ul>
											</td>
										</tr>
									{% endif %}

									{% for custom_field in product.custom_fields %}
										<tr class="product-custom-fields" id="custom_field_{{ custom_field.alias }}">
											<th>{{ custom_field.title }}</th>
											<td>{% for custom_field_value in custom_field.values %}{{ custom_field_value.value }}{{ not loop.last ? ', ' }}{% endfor %}</td>
										</tr>
									{% endfor %}

									<caption class="sr-only">{{ 'lang.storefront.layout.product.characteristics'|t }}</caption>
								</table>
							</div>
						</div>
					{% endif %}

					{% if product.video_embed_url %}
						<div class="product-video">
							<div class="embed-responsive embed-responsive-16by9" data-service="{{ product.video_embed_url matches '/youtube/' ? 'youtube' : 'vimeo' }}" data-id="{{ product.video_embed_url|split('/')|last }}" data-ratio="16:9" data-autoscale>
								{% if not apps.cookies or (apps.cookies and not apps.cookies.consent_mode) %}
                                	<iframe width="560" height="315" src="{{ product.video_embed_url }}" allow="autoplay; encrypted-media" allowfullscreen title="{{ product_title }}"></iframe>
                            	{% endif %}
							</div>
						</div>
					{% endif %}

				</div>
			</div>

		</article>

		<div class="related-products hidden" data-load="related-products" data-products="{{ product.id }}" data-num-products="4" data-css-class-wrapper="product-related-products">
			<h3>{{ product.related_products.title }}</h3>
			<div class="related-products-placement margin-top"></div>
		</div>

	</div>

    {% if product.guarantee.garan %}
        {{ generic_macros.guarantee_modal('product-guarantee-modal', product.guarantee.label_url) }}
    {% endif %}

{% endblock %}

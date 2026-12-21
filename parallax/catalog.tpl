{#
Description: Product catalog page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-4 col-md-3">

					<h1 class="margin-top-0" data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.catalog.title'|t }}</h1>
					<h2 class="sr-only">{{ 'lang.storefront.catalog.title'|t }}</h2>
					<hr>

					{#  Setup order #}
					{% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

					{% if not get.order_by in order_options|keys %}
						{% set get = {'order_by': store.category_default_order|default('position')} %}
					{% endif %}

					{{ generic_macros.order_by(get, order_options, site_url("catalog?")) }}

				</div>

				<div class="col-sm-8 col-md-9">

					<div class="row product-list">

						{% for product in products("order:#{get.order_by} limit:#{products_per_page_catalog}") %}

							<div class="col-xs-{{ mobile_products_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / products_per_row }}">
								{{ generic_macros.product_list(product, loop.index0) }}
							</div>

							{% if loop.index0 % products_per_row == (products_per_row - 1) %}
								<div class="clearfix visible-lg"></div>
							{% endif %}
							{% if loop.index0 % 3 == 2 %}
								<div class="clearfix visible-md"></div>
							{% endif %}
							{% if loop.index0 % 2 == 1 %}
								<div class="clearfix visible-sm"></div>
							{% endif %}
							{% if mobile_products_per_row == '6' and (loop.index % 2 == 0) %}
								<div class="clearfix visible-xs"></div>
							{% endif %}

						{% else %}
							<p class="h2 text-center margin-top-lg">{{ 'lang.storefront.product_list.no_products'|t }}.</p>
						{% endfor %}

					</div>

					<nav class="text-center" data-animation="fadeInUp" data-delay="0">
						{{ pagination("products limit:#{products_per_page_catalog}") }}
					</nav>

				</div>

			</div>

		</div>
	</section>

{% endblock %}
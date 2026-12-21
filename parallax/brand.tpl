{#
Description: Product brand page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-4 col-md-3">

					<h1 class="margin-top-0" data-animation="fadeInUp" data-delay="0"><a href="{{ brand.url }}" class="link-inherit">{{ brand.title }}</a></h1>
					<h2 class="sr-only">{{ brand.title }}</h2>

					<ol class="breadcrumb" data-animation="fadeInUp" data-delay="0">
						<li>
							<a href="{{ site_url() }}"><span>{{ 'lang.storefront.layout.breadcrumb.home'|t }}</span></a>
						</li>
						<li>
							<a href="{{ site_url('brands') }}"><span>{{ 'lang.storefront.brand.title'|t }}</span></a>
						</li>
						<li class="active">
							<a href="{{ brand.url }}"><span>{{ brand.title }}</span></a>
						</li>
					</ol>

					{% if brand.description %}
						<p data-animation="fadeInUp" data-delay="0">{{ brand.description|nl2br }}</p>
					{% endif %}

					{% if brand.brand_url %}
						<div class="margin-top-sm" data-animation="fadeInUp" data-delay="0"><a href="{{ brand.brand_url }}" target="_blank" class="text-default">{{ brand.brand_url }}</a></div>
					{% endif %}

					{% if brand.manufacturer or brand.responsible or brand.importer %}
						<div class="gpsr-brand-content well well-featured {{ store.theme_options.well_featured_shadow }} margin-top" data-animation="fadeInUp" data-delay="0">
							<div class="margin-bottom">{{ 'lang.storefront.product.tab.gpsr.title'|t }}</div>

							{% if brand.manufacturer %}
								<div>{{ brand.manufacturer|nl2br }}</div>
							{% endif %}

							{% if brand.responsible %}
								<hr>
								<div>{{ brand.responsible|nl2br }}</div>
							{% endif %}

							{% if brand.importer %}
								<hr>
								<div>{{ brand.importer|nl2br }}</div>
							{% endif %}
						</div>
					{% endif %}

					<hr>

					{#  Setup order #}
					{% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

					{% if not get.order_by in order_options|keys %}
						{% set get = {'order_by': store.category_default_order|default('position')} %}
					{% endif %}

					{% set products = products("order:#{get.order_by} brand:#{brand.id} limit:#{products_per_page_catalog}") %}

					{% if products %}
						{{ generic_macros.order_by(get, order_options, brand.url ~ '?') }}
					{% endif %}

					{% set popular_products = products("order:sales brand:#{brand.id} limit:3 paginate:false") %}

					{% if popular_products|length == 3 %}
						<div class="panel panel-default block-popular" data-animation="fadeInUp" data-delay="1">

							<div class="panel-heading">{{ 'lang.storefront.brand.popular'|t }}</div>

							<ul class="list-group">

								{% for popular_product in popular_products %}
									<li class="list-group-item">
										<div class="media">
											<a class="media-left media-middle" href="{{ popular_product.url }}">
												<img class="img-circle" src="{{ popular_product.image.square }}" alt="{{ popular_product.image.alt ? popular_product.image.alt : popular_product.title|e_attr }}" title="{{ popular_product.title|e_attr }}" width="50">
											</a>
											<div class="media-body">
												<h3 class="media-heading h5">
													<a href="{{ popular_product.url }}" class="link-inherit">{{ popular_product.title }}</a>
												</h3>

												{% if popular_product.price_on_request == true %}
													<span class="price">{{ 'lang.storefront.macros.product.price_on_request'|t }}</span>
												{% else %}
													{% if popular_product.promo == true %}
														<span class="price">{{ popular_product.price_promo | money_with_sign }}</span> &nbsp; <del class="small">{{ popular_product.price | money_with_sign }}</del>
													{% else %}
														<span class="price">{{ popular_product.price | money_with_sign }}</span>
													{% endif %}
												{% endif %}
											</div>
										</div>
									</li>
								{% endfor %}

							</ul>
						</div>
					{% endif %}

				</div>

				<div class="col-sm-8 col-md-9">

					{% if products %}

						<div class="row product-list">

							{% for product in products %}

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

							{% endfor %}

						</div>

						<nav class="text-center" data-animation="fadeInUp" data-delay="0">
							{{ pagination("brand:#{brand.id} limit:#{products_per_page_catalog}") }}
						</nav>

					{% else %}
						<div class="row">
							<p class="h2 text-center margin-top-lg">{{ 'lang.storefront.brand.no_products'|t }}</p>
						</div>
					{% endif %}

				</div>

			</div>

		</div>
	</section>

{% endblock %}
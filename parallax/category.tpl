{#
Description: Product category page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{#  Set always the parent category as the main category for title and description #}
	{% if category.is_parent %}
		{% set parent_category = category %}
		{% set is_parent = true %}

		{% if category.parent %}
			{% set main_parent = category(category.parent) %}
		{% else %}
			{% set main_parent = category %}
		{% endif %}
	{% else %}
		{% set parent_category = category(category.parent) %}
		{% set main_parent = category(parent_category.parent) ?: parent_category %}
	{% endif %}

	{#  Setup order #}
	{% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

	{% if not get.order_by in order_options|keys %}
		{% set get = {'order_by': store.category_default_order|default('position')} %}
	{% endif %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-4 col-md-3">

					<h1 class="margin-top-0" data-animation="fadeInUp" data-delay="0"><a href="{{ category.url }}" class="link-inherit">{{ category.title }}</a></h1>
					<h2 class="sr-only">{{ category.title }}</h2>

					{% if category.parent %}
						<ol class="breadcrumb" data-animation="fadeInUp" data-delay="0">
							{% if main_parent and main_parent.id != category.id %}
								<li>
									<a href="{{ main_parent.url }}"><span>{{ main_parent.title }}</span></a>
								</li>
							{% endif %}
							{% if category.id != parent_category.id and parent_category.is_parent and parent_category.is_child %}
								<li>
									<a href="{{ parent_category.url }}"><span>{{ parent_category.title }}</span></a>
								</li>
							{% endif %}
							<li class="active">
								<a href="{{ category.url }}"><span>{{ category.title }}</span></a>
							</li>
						</ol>
					{% endif %}

					{% if category.description %}
						<p data-animation="fadeInUp" data-delay="0">{{ category.description }}</p>
					{% endif %}

					<hr>

					{% set products = products("order:#{get.order_by} category:#{category.id} limit:#{products_per_page_catalog}") %}

					{% if products %}
						{{ generic_macros.order_by(get, order_options, category.url ~ '?') }}
					{% endif %}

					{% if main_parent.children %}
						<div class="panel panel-default panel-categories" data-animation="fadeInUp" data-delay="0.75">

							<div class="panel-heading">
								<a href="{{ main_parent.url }}" class="link-inherit">{{ main_parent.title }}</a>
							</div>

							<div class="list-group">

								{% for sub_category in main_parent.children %}
									{% if sub_category.children %}
										<a data-toggle="collapse" href="{{ '#category_' ~ sub_category.id }}" data-href="{{ sub_category.url }}" aria-expanded="{{ (sub_category.id == category.id or sub_category.id == category.parent) ? 'true' :'false' }}" aria-controls="{{ 'category_' ~ sub_category.id }}" target="{{ '#category_' ~ sub_category.id }}" class="list-group-item {{ sub_category.id == category.id ? 'active' }}">
											{{ sub_category.title }} <span class="caret"></span>
										</a>

										<div class="nav-subcategories collapse {{ (sub_category.id == category.id or sub_category.id == category.parent) ? 'in' }}" role="menu" id="category_{{ sub_category.id }}">
											<ul >
												{% for children in sub_category.children %}
													<li class="{{ (category.id == children.id) ? 'active' }} menu-{{ children.handle }}">
														<a href="{{ children.url }}">{{ children.title }} <span class="total-products text-muted">({{ children.total_products }})</span></a>
													</li>
												{% endfor %}
											</ul>
										</div>
									{% else %}
										<a href="{{ sub_category.url }}" class="list-group-item {{ sub_category.id == category.id ? 'active' }}">
											{{ sub_category.title }} <span class="total-products text-muted">({{ sub_category.total_products }})</span>
										</a>
									{% endif %}
								{% endfor %}

							</div>
						</div>
					{% endif %}

					{% set popular_products = products("order:sales category:#{category.id} limit:3 paginate:false") %}

					{% if popular_products|length == 3 %}
						<div class="panel panel-default block-popular" data-animation="fadeInUp" data-delay="1">

							<div class="panel-heading">{{ 'lang.storefront.category.popular'|t }}</div>

							<ul class="list-group">

								{% for popular_product in popular_products %}
									<li class="list-group-item">
										<div class="media">
											<a class="media-left media-middle" href="{{ popular_product.url }}">
												<img class="img-circle lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ popular_product.image.square }}" alt="{{ popular_product.image.alt ? popular_product.image.alt : popular_product.title|e_attr }}" title="{{ popular_product.title|e_attr }}" width="50">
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
							{{ pagination("category:#{category.id} limit:#{products_per_page_catalog}") }}
						</nav>

					{% elseif is_parent and parent_category.children %}

						<div class="row category-list">
							{% for category in parent_category.children %}
								<div class="col-xs-{{ 12 / mobile_categories_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / categories_per_row }}">
									{{ generic_macros.category_list(category, loop.index0) }}
								</div>
								{% if loop.index0 % categories_per_row == (categories_per_row - 1) %}
                                    <div class="clearfix hidden-xs"></div>
                                {% endif %}
								{% if mobile_categories_per_row == 2 and (loop.index % 2 == 0) %}
                        			<div class="clearfix visible-xs"></div>
                    			{% endif %}
							{% endfor %}
						</div>

					{% else %}
						<div class="row">
							<p class="h2 text-center margin-top-lg">{{ 'lang.storefront.category.no_products'|t }}.</p>
						</div>
					{% endif %}

				</div>

			</div>

		</div>
	</section>

{% endblock %}
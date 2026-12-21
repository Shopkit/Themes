{#
Description: Product category page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{#  Parent category #}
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

	{% set products = products("order:#{get.order_by} category:#{category.id} limit:#{products_per_page_catalog}") %}

	<div class="content">
		<p class="breadcrumbs">
			<a href="{{ site_url() }}">{{ icons('home') }}</a> ›
			{% if main_parent and main_parent.id != category.id %}
				<a href="{{ main_parent.url }}">{{ main_parent.title }}</a> ›
			{% endif %}
			{% if category.id != parent_category.id and parent_category.is_parent and parent_category.is_child %}
				<a href="{{ parent_category.url }}">{{ parent_category.title }}</a> ›
			{% endif %}
			{{ category.title }}
		</p>

		<h1>{{ category.title }}</h1>
		<h2 class="sr-only">{{ category.title }}</h2>

		{% if products %}
			{{ generic_macros.order_by(get, order_options, category.url ~ '?') }}
		{% endif %}

		<p>{{ category.description }}</p>
	</div>

	<div class="content has-products clearfix">

		{% if products %}
			<section class="products">

				{% for product in products %}
					{{ generic_macros.product_list(product) }}
				{% endfor %}

			</section>

		{% elseif is_parent and parent_category.children %}

			<section class="categories-list">
				{% for category in parent_category.children %}
					{{ generic_macros.category_list(category) }}
				{% endfor %}
			</section>

		{% else %}

			<section class="products">
				<p>{{ 'lang.storefront.category.no_products'|t }}.</p>
			</section>

		{% endif %}

	</div>

	<nav class="content">
		<hr>
		{{ pagination("category:#{category.id} limit:#{products_per_page_catalog}", "pagination-centered") }}
	</nav>

{% endblock %}
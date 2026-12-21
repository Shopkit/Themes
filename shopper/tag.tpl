{#
Description: Product tag page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<div class="content">
		<p class="breadcrumbs">
			<a href="{{ site_url() }}">{{ icons('home') }}</a> ›
			{{ tag.title }}
		</p>

		<h1>{{ tag.title }}</h1>
		<h2 class="sr-only">{{ tag.title }}</h2>
		<p>{{ tag.description }}</p>
	</div>

	<div class="content has-products clearfix">

		{% set category_default_order = store.category_default_order|default('position') %}

		{% set products = products("order:#{category_default_order} tag:#{tag.handle} limit:#{products_per_page_catalog}") %}

		{% if products %}
			<section class="products">

				{% for product in products %}
					{{ generic_macros.product_list(product) }}
				{% endfor %}

			</section>

		{% else %}

			<section class="products">
				<p>{{ 'lang.storefront.tag.no_products'|t }}.</p>
			</section>

		{% endif %}

	</div>

	<nav class="content">
		<hr>
		{{ pagination("tag:#{tag.handle} limit:#{products_per_page_catalog}", "pagination-centered") }}
	</nav>

{% endblock %}
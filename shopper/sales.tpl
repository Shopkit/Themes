{#
Description: Promotions Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<div class="content">
		<h1>{{ store.page.sales.title }}</h1>
		<h2 class="sr-only">{{ store.page.sales.title }}</h2>

		{% if store.page.sales.content %}
			<div class="page-content margin-top">
				{{ store.page.sales.content }}
			</div>
		{% endif %}
	</div>

	<div class="content has-products clearfix">

		<section class="products">

			{% for product in products("on_sale limit:#{products_per_page_catalog}") %}
				{{ generic_macros.product_list(product) }}
			{% else %}
				<p>{{ 'lang.storefront.product_list.no_products'|t }}</p>
			{% endfor %}

		</section>

	</div>

	<nav class="content">
		<hr>
		{{ pagination("on_sale limit:#{products_per_page_catalog}", "pagination-centered") }}
	</nav>

{% endblock %}
{#
Description: Last products page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<div class="content">
		<h1>{{ store.page.new.title }}</h1>
		<h2 class="sr-only">{{ store.page.new.title }}</h2>

		{% if store.page.new.content %}
			<div class="page-content margin-top">
				{{ store.page.new.content }}
			</div>
		{% endif %}
	</div>

	<div class="content has-products clearfix">

		<section class="products">

			{% for product in products("new limit:#{products_per_page_catalog}") %}
				{{ generic_macros.product_list(product) }}
			{% else %}
				<p>{{ 'lang.storefront.product_list.no_products'|t }}.</p>
			{% endfor %}

		</section>

	</div>

	<nav class="content">
		<hr>
		{{ pagination("new limit:#{products_per_page_catalog}", "pagination-centered") }}
	</nav>

{% endblock %}
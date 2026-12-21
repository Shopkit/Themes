{#
Description: Promotions Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<h1 class="margin-top-0 margin-bottom" data-animation="fadeInUp" data-delay="0">{{ store.page.sales.title }}</h1>
			<h2 class="sr-only">{{ store.page.sales.title }}</h2>

			{% if store.page.sales.content %}
				<div class="row">
					<div class="col-sm-12">
						<div class="page-content margin-bottom">
							{{ store.page.sales.content }}
						</div>
					</div>
				</div>
			{% endif %}

			<div class="row product-list">

				{% for product in products("on_sale limit:#{products_per_page_catalog}") %}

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
				{{ pagination("on_sale limit:#{products_per_page_catalog}") }}
			</nav>

		</div>

	</section>

{% endblock %}
{#
Description: Product brand page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<div class="content">
		<p class="breadcrumbs">
			<a href="{{ site_url() }}">{{ icons('home') }}</a> ›
			<a href="{{ site_url('brands') }}">{{ 'lang.storefront.brand.title'|t }}</a> ›
			{{ brand.title }}
		</p>

		<h1>{{ brand.title }}</h1>
		<h2 class="sr-only">{{ brand.title }}</h2>
		<p>{{ brand.description|nl2br }}</p>

		{% if brand.brand_url %}
            <div class="margin-top-sm"><a href="{{ brand.brand_url }}" target="_blank">{{ brand.brand_url }}</a></div>
        {% endif %}

        {% if brand.manufacturer or brand.responsible or brand.importer %}
            <div class="gpsr-brand-content well well-default {{ store.theme_options.well_default_shadow }} margin-top">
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
	</div>

	<div class="content has-products clearfix">

		{% set category_default_order = store.category_default_order|default('position') %}

		{% set products = products("order:#{category_default_order} brand:#{brand.id} limit:#{products_per_page_catalog}") %}

		{% if products %}
			<section class="products">

				{% for product in products %}
					{{ generic_macros.product_list(product) }}
				{% endfor %}

			</section>

		{% else %}

			<section class="products">
				<p>{{ 'lang.storefront.brand.no_products'|t }}.</p>
			</section>

		{% endif %}

	</div>

	<nav class="content">
		<hr>
		{{ pagination("brand:#{brand.id} limit:#{products_per_page_catalog}", "pagination-centered") }}
	</nav>

{% endblock %}
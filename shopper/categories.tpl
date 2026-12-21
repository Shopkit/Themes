{#
Description: Categories list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set categories = categories("limit:#{categories_per_page}") %}

	<div class="content">
		<h1>{{ 'lang.storefront.categories.title'|t }}</h1>
		<h2 class="sr-only">{{ 'lang.storefront.categories.title'|t }}</h2>
	</div>

	<div class="content has-products clearfix">

		<section class="categories-list">

			{% for category in categories %}
				{{ generic_macros.category_list(category, false) }}
			{% else %}
				<p>{{ 'lang.storefront.categories.no_categories'|t }}.</p>
			{% endfor %}

		</section>

	</div>

	<nav class="content">
		<hr>
		{{ pagination("categories limit:#{categories_per_page}", "pagination-centered") }}
	</nav>

{% endblock %}
{#
Description: Categories list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set categories = categories("limit:#{categories_per_page}") %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-4 col-md-3">

					<h1 class="margin-top-0" data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.categories.title'|t }}</h1>
					<h2 class="sr-only">{{ 'lang.storefront.categories.title'|t }}</h2>
					<hr>

				</div>

				<div class="col-sm-8 col-md-9">

					<div class="row category-list">

						{% for category in categories %}

							<div class="col-xs-{{ 12 / mobile_categories_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / categories_per_row }}">
								{{ generic_macros.category_list(category, loop.index0, false) }}
							</div>

							{% if loop.index0 % categories_per_row == (categories_per_row - 1) %}
								<div class="clearfix hidden-xs"></div>
							{% endif %}
							{% if mobile_categories_per_row == 2 and (loop.index % 2 == 0) %}
                        		<div class="clearfix visible-xs"></div>
                    		{% endif %}

						{% else %}
							<p class="h2 text-center margin-top-lg">{{ 'lang.storefront.categories.no_categories'|t }}.</p>
						{% endfor %}

					</div>

					<nav class="text-center" data-animation="fadeInUp" data-delay="0">
						{{ pagination("categories limit:#{categories_per_page}") }}
					</nav>

				</div>

			</div>

		</div>
	</section>

{% endblock %}
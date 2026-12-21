{#
Description: Brands list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set brands = brands("order:#{store.brands_sorting} limit:#{brands_per_page}") %}
	{% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}
	{% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}

	<div class="content">
		<h1>{{ 'lang.storefront.brands.title'|t }}</h1>
		<h2 class="sr-only">{{ 'lang.storefront.brands.title'|t }}</h2>
	</div>

	<div class="content has-products clearfix">

		<section class="brands-list">

			{% for brand in brands %}
				<article class="brand-id-{{ brand.id }} brand {{ card_hover_effect }} {{ brand.image.video_url ? 'has-video' : '' }}">

					<div class="{{ store.theme_options.card_shadow }}">
						<div class="img">
							<a href="{{ brand.url }}" class="link-block">{{ brand.title }}</a>
							{{ generic_macros.media_image(brand.image, brand.image[card_thumbnail_type], brand.title) }}
						</div>

						<h3><a href="{{ brand.url }}">{{ brand.title }}</a></h3>

						<a href="{{ brand.url }}" class="button btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.macros.button.explore'|t }}</a>
					</div>

				</article>
			{% else %}
				<p>{{ 'lang.storefront.brands.no_brands'|t }}.</p>
			{% endfor %}

		</section>

	</div>

	<nav class="content">
		<hr>
		{{ pagination("brands limit:#{brands_per_page}", "pagination-centered") }}
	</nav>

{% endblock %}

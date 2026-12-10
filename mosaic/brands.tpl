{#
Description: Brands list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set brands = brands("order:#{store.brands_sorting} limit:#{brands_per_page}") %}

	<h1 class="wide">{{ 'lang.storefront.brands.title'|t }}</h1>

	{% if brands %}

		<ul class="unstyled brands-list">

			{% for brand in brands %}
				<li class="brand-id-{{ brand.id }} {{ brand.image.video_url ? 'has-video' : '' }}">
					{{ generic_macros.media_image(brand.image, brand.image.square, brand.title) }}
					<div class="description">
						<h2><a href="{{ brand.url }}">{{ brand.title }}</a></h2>

						<a href="{{ brand.url }}" class="button btn-primary {{ store.theme_options.button_primary_shadow }}"><span>{{ 'lang.storefront.macros.button.explore'|t }}</span></a>
					</div>
				</li>
			{% endfor %}

		</ul>

		{{ pagination("brands limit:#{brands_per_page}") }}

	{% else %}
		<p class="wide">{{ 'lang.storefront.brands.no_brands'|t }}.</p>
	{% endif %}

{% endblock %}
{#
Description: Brands list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set brands = brands("order:#{store.brands_sorting} limit:#{brands_per_page}") %}

	<section class="affected-by-mobile-nav site-content">

		<div class="{{ layout_container }}">

			<div class="row">
				<div class="col-sm-4 col-md-3">

					<h1 class="margin-top-0" data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.brands.title'|t }}</h1>
					<h2 class="sr-only">{{ 'lang.storefront.brands.title'|t }}</h2>
					<hr>

				</div>

				<div class="col-sm-8 col-md-9">

					<div class="row brands-list">

						{% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}
						{% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}
						{% for brand in brands %}

							<div class="col-xs-{{ 12 / mobile_brands_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / brands_per_row }}">
								<div class="brand-id-{{ brand.id }} brand {{ card_hover_effect }} {{ brand.image.video_url ? 'has-video' : '' }}" data-animation="fadeInUp" data-delay="{{ (loop.index0%3)/2 }}">

									<div class="{{ store.theme_options.card_shadow }}">
										<a href="{{ brand.url }}">{{ generic_macros.media_image(brand.image, brand.image[card_thumbnail_type], brand.title, 'primary-img lazy', 'data-src') }}</a>

										<div class="description">
											<h3><a href="{{ brand.url }}">{{ brand.title }}</a></h3>

											<div class="actions">
												<a href="{{ brand.url }}" class="btn btn-default {{ store.theme_options.button_default_shadow }}-grey btn-sm">{{ 'lang.storefront.macros.button.explore'|t }}</a>
											</div>

										</div>
									</div>

								</div>
							</div>

							{% if loop.index0 % brands_per_row == (brands_per_row - 1) %}
								<div class="clearfix hidden-xs"></div>
							{% endif %}
							{% if mobile_brands_per_row == 2 and (loop.index % 2 == 0) %}
                        		<div class="clearfix visible-xs"></div>
                    		{% endif %}

						{% else %}
							<p class="h2 text-center margin-top-lg">{{ 'lang.storefront.brands.no_brands'|t }}.</p>
						{% endfor %}

					</div>

					<nav class="text-center" data-animation="fadeInUp" data-delay="0">
						{{ pagination("brands limit:#{brands_per_page}") }}
					</nav>

				</div>

			</div>

		</div>
	</section>

{% endblock %}

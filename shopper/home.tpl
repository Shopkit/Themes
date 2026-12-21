{#
Description: Home Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set products_per_page_home = store.products_per_page_home %}
	{% set featured_products = products("featured limit:#{products_per_page_home}") %}
	{% set new_products = products("new limit:#{products_per_page_home}") %}

	<h1 class="sr-only">{{ store_name }}</h1>

	{% if categories and store.theme_options.home_num_categories > 0 %}
		<div class="home-categories">
			<div class="content has-products clearfix">

				<section class="categories-list">
					{% for category in categories %}
						{% if loop.index0 < (store.theme_options.home_num_categories ? store.theme_options.home_num_categories : 4) %}
							{{ generic_macros.category_list(category, false) }}
						{% endif %}
					{% endfor %}
				</section>

			</div>
		</div>
	{% endif %}

	{% if store.products_per_page_home and store.theme_options.show_section_products_featured != 'none' and featured_products %}

		<div class="home-featured-products">
			<div class="content">
				<h2>{{ 'lang.storefront.home.featured'|t }}</h2>
			</div>

			<div class="content has-products clearfix">

				<section class="products">

					{% for product in featured_products %}
						{{ generic_macros.product_list(product) }}
					{% endfor %}

				</section>

			</div>
		</div>
	{% endif %}

	{% if store.products_per_page_home and store.theme_options.show_section_products_new != 'none' and new_products %}
		<div class="home-recent-products">
			<div class="content">
				<h2>{{ 'lang.storefront.home.new'|t }}</h2>
			</div>

			<div class="content has-products clearfix">

				<section class="products">

					{% for product in new_products %}
						{{ generic_macros.product_list(product) }}
					{% endfor %}

				</section>

			</div>
		</div>
	{% endif %}

	{% if store.featured_blocks %}
		<section class="featured-blocks content">
			<div class="row-fluid">
				{% for featured_block in store.featured_blocks %}
					<div class="{{ loop.first ? 'offset' ~ (12 - 4 * store.featured_blocks|length) / 2 }} span4 col-featured-block">
						<div class="featured-block">
							<div style="-webkit-mask-image: url('{{ featured_block.icon }}');mask-image: url('{{ featured_block.icon }}');"></div>
							<h4 class="bold">{{ featured_block.title }}</h4>
							<p>{{ featured_block.description }}</p>
						</div>
					</div>
				{% endfor %}
			</div>
		</section>
	{% endif %}

	{% set brands = brands("order:#{store.theme_options.home_brands_sorting} limit:4") %}
	{% if brands %}
		<section class="brands-block content">
			<div class="row-fluid">
					<h2 class="margin-bottom">{{ 'lang.storefront.home.block.brands.title'|t }}</h2>

					{% for brand in brands %}
						<div class="{{ loop.first ? 'offset2' }} span2 col-brand brand {{ brand.image.video_url ? 'has-video' : '' }}">
							<a href="{{ brand.url }}" class="img-frame">{{ generic_macros.media_image(brand.image, brand.image.thumb, brand.title, '', 'src', '', '', true) }}</a>
						</div>
					{% endfor %}
					<p class="span12 small margin-top"><a href="{{ site_url('brands') }}" class="text-underline">{{ 'lang.storefront.brands.title'|t }}</a></p>
			</div>
		</section>
	{% endif %}

{% endblock %}

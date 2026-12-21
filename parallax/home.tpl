{#
Description: Home Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	{% set products_per_page_home = store.products_per_page_home %}
	{% set products_per_row_home = store.theme_options.home_products_per_row %}
	{% set featured_products = products("featured order:random limit:#{products_per_page_home}") %}
	{% set new_products = products("new limit:#{products_per_page_home}") %}

	<h1 class="sr-only">{{ store_name }}</h1>

	<div class="affected-by-mobile-nav">

		{% if categories and store.theme_options.home_num_categories > 0 %}
			<section class="block block-categories">
				<div class="{{ layout_container }}">
					<div class="row">

						{% for products_category in categories %}
							{% if loop.index0 < (store.theme_options.home_num_categories ? store.theme_options.home_num_categories : 4) %}
								<div class="{{ loop.first ? 'col-sm-offset-' ~ (12 - ((12 / store.theme_options.home_categories_per_row) * min(categories|length, store.theme_options.home_num_categories) )) / 2 }} {{ 'col-sm-' ~ (12 / store.theme_options.home_categories_per_row) }}">
									<div class="category {{ products_category.image.video_url ? 'has-video' : '' }}" data-animation="fadeInUp" data-delay="{{ loop.index/3 }}">
										<div class="description">
											<h2>{{ products_category.title }}</h2>
											<p><a href="{{ products_category.url }}" class="btn btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.home.category.button'|t }}</a></p>
										</div>

										<div class="extra-description">
											{{ products_category.description }}
										</div>

										<div class="image">
											{{ generic_macros.media_image(products_category.image, products_category.image.square, products_category.title|e_attr, 'lazy', 'data-src') }}
										</div>
									</div>
								</div>
							{% endif %}
						{% endfor %}
					</div>
				</div>
			</section>
		{% endif %}

		{% if store.products_per_page_home and store.theme_options.show_section_products_new != 'none' and new_products %}
			<section class="block block-recent">
				<h3 data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.home.new'|t }}</h3>

				<div class="{{ layout_container }}">
					<div class="row">

						{% for product in new_products %}

							<div class="col-xs-{{ mobile_products_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / products_per_row_home }}">
								{{ generic_macros.product_list(product, loop.index0) }}
							</div>

							{% if loop.index0 % products_per_row_home == (products_per_row_home - 1) %}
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
						{% endfor %}

					</div>
				</div>
			</section>
		{% endif %}

		{% if store.notice %}
			<section class="parallax text-center store-notice" {% if store.image_header_1 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_1 }});" {% endif %}>
				<div class="{{ layout_container }}">
					<span class="h1" data-animation="fadeInUp" data-delay="0">{{ store.notice }}</span>
				</div>
			</section>
		{% endif %}

		{% if store.products_per_page_home and store.theme_options.show_section_products_featured != 'none' and featured_products %}
			<section class="block block-featured">
				<h3 data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.home.featured'|t }}</h3>

				<div class="{{ layout_container }}">
					<div class="row">

						{% for product in featured_products %}

							<div class="col-xs-{{ mobile_products_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / products_per_row_home }}">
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
						{% endfor %}

					</div>
				</div>
			</section>
		{% endif %}

		{% set blog = blog_posts() %}

		{% if blog %}

			<section class="block block-blog">
				<h3 data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.blog.title'|t }}</h3>

				<div class="{{ layout_container }}">
					<div class="row">

						{% for post in blog %}
							{% if loop.index < 4 %}
								<article class="col-sm-4">
									<a class="blog-post" href="{{ post.url }}" data-animation="fadeInUp" data-delay="{{ loop.index/3 }}">
										{% if post.image %}
											<div class="image-post">
												<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ post.image.square }}" alt="{{ post.image.alt ? post.image.alt : post.title|e_attr }}" title="{{ post.title|e_attr }}" class="lazy">
											</div>
										{% endif %}
										<div class="description">
											<h4>{{ post.title }}</h4>
											<p class="small">{{ 'lang.storefront.blog.post_date'|t([post.date|format_datetime('long','none')]) }}</p>
											<p class="hidden-xs hidden-sm">{{ word_limiter(post.text|striptags, 50) }}</p>
										</div>
									</a>
								</article>
							{% endif %}
						{% endfor %}

					</div>
				</div>
			</section>

		{% endif %}

		{% if store.page.about.content %}
			<section class="parallax block-about" {% if store.image_header_2 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_2 }});" {% endif %}>
				<div class="{{ layout_container }}">

					<div class="row">
						<div class="col-sm-4 col-md-3">
							<h2 class="margin-top-0 h1" data-animation="fadeInUp" data-delay="0">{{ store.page.about.title }}</h2>
							<h3 class="bold h4" data-animation="fadeInUp" data-delay="0.25">{{ store.name }}</h3>
						</div>

						<div class="col-sm-7 col-sm-offset-1 col-md-7 col-md-offset-1">
							<div class="lead" data-animation="fadeInLeft" data-delay="0.5">
								{{ word_limiter(store.page.about.content|striptags, 50) }}
							</div>
							<p data-animation="fadeInLeft" data-delay="0.75"><a type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" href="{{ site_url('about') }}">{{ 'lang.storefront.blog.read_more'|t }}</a><p>
						</div>
					</div>
				</div>
			</section>
		{% endif %}

		{% if apps.facebook_page %}
			<section class="block block-bg text-center block-social">
				<div class="{{ layout_container }}">
					<h2 class="margin-top-0 h1" data-animation="fadeInUp" data-delay="0">Social</h2>

					<div data-animation="fadeInUp" data-delay="0.25">
						<div class="fb-page" data-href="{{ apps.facebook_page.facebook_url }}" data-small-header="true" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true"><blockquote cite="{{ apps.facebook_page.facebook_url }}" class="fb-xfbml-parse-ignore"><a href="{{ apps.facebook_page.facebook_url }}">{{ 'lang.storefront.layout.social.facebook'|t }}</a></blockquote></div>
					</div>

					<div class="social-networks" data-animation="fadeInUp" data-delay="0.5">
						{% if store.facebook %}
							<a href="{{ store.facebook }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.facebook'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('facebook-f', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.facebook'|t }}
							</a>
						{% endif %}

						{% if store.twitter %}
							<a href="{{ store.twitter }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.twitter'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('twitter', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.twitter'|t }}
							</a>
						{% endif %}

						{% if store.instagram %}
							<a href="{{ store.instagram }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.instagram'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('instagram', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.instagram'|t }}
							</a>
						{% endif %}

						{% if store.pinterest %}
							<a href="{{ store.pinterest }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.pinterest'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('pinterest', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.pinterest'|t }}
							</a>
						{% endif %}

						{% if store.youtube %}
							<a href="{{ store.youtube }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.youtube'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('youtube', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.youtube'|t }}
							</a>
						{% endif %}

						{% if store.linkedin %}
							<a href="{{ store.linkedin }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.linkedin'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('linkedin-square', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.linkedin'|t }}
							</a>
						{% endif %}

						{% if store.tiktok %}
							<a href="{{ store.tiktok }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">
								<span class="fa-stack fa-lg">
									{{ icons('circle', 'fa-stack-2x') }}
									{{ icons('tiktok', 'fa-stack-1x fa-inverse') }}
								</span>
								{{ 'lang.storefront.layout.social.tiktok'|t }}
							</a>
						{% endif %}

						<a href="{{ site_url('rss') }}" class="link-neutral" target="_blank" title="{{ 'lang.storefront.layout.social.rss'|t }}">
							<span class="fa-stack fa-lg">
								{{ icons('circle', 'fa-stack-2x') }}
								{{ icons('rss', 'fa-stack-1x fa-inverse') }}
							</span>
							{{ 'lang.storefront.layout.social.rss'|t }}
						</a>
					</div>

				</div>

			</section>
		{% endif %}

		{% if store.latitude and store.longitude %}
			<section class="parallax no-padding block-contact" {% if store.image_header_3 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_3 }});" {% endif %}>
				<div class="{{ layout_container }}">
					<div class="row">
						<div class="col-md-3">
							<div class="padding-2x">

								<h2 class="margin-top-0 h1" data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.contacts.title'|t }}</h2>

								<div data-animation="fadeInUp" data-delay="0.25">
									{% if store.show_email %}
										<p><strong>{{ 'lang.storefront.form.email.label'|t }}</strong><br>{{ safe_mailto(store.email) }}</p>
									{% endif %}

									{% if store.phone %}
										<p><strong>{{ 'lang.storefront.form.phone.label'|t }}</strong><br>
										<a href="tel:{{ store.phone }}">{{ store.phone }}</a></p>
									{% endif %}

									{% if store.cellphone %}
										<p><strong>{{ 'lang.storefront.form.cellphone.label'|t }}</strong><br>
										<a href="tel:{{ store.cellphone }}">{{ store.cellphone }}</a></p>
									{% endif %}

									{% if store.address %}
										<p><strong>{{ 'lang.storefront.form.address.label'|t }}</strong><br>
										{{ store.address|nl2br }}</p>
									{% endif %}
								</div>
							</div>
						</div>

						<div class="col-md-8 col-lg-offset-1">
							<div class="map" data-animation="fadeInLeft" data-delay="0.5">
								{% if store.latitude and store.longitude %}
									<iframe width="100%" title="map" height="400" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="https://maps.google.com/?q={{ store.latitude }},{{ store.longitude }}&amp;ie=UTF8&amp;t=m&amp;z=12&amp;output=embed"></iframe>
								{% endif %}
							</div>
						</div>
					</div>
				</div>
			</section>
		{% endif %}

		{% if store.featured_blocks %}
			<section class="block featured-blocks">
				<div class="{{ layout_container }}">
					<div class="row">
						{% for featured_block in store.featured_blocks %}
							<div class="{{ loop.first ? 'col-sm-offset-' ~ (12 - 4 * store.featured_blocks|length) / 2 }} col-sm-4 col-featured-block">
								<div class="featured-block">
									<div style="-webkit-mask-image: url('{{ featured_block.icon }}');mask-image: url('{{ featured_block.icon }}');"></div>
									<h3 class="bold h4">{{ featured_block.title }}</h3>
									<p>{{ featured_block.description }}</p>
								</div>
							</div>
						{% endfor %}
					</div>
				</div>
			</section>
		{% endif %}

		{% if apps.newsletter %}
			<section class="block block-newsletter newsletter">
				<div class="container text-center">
					<h3 data-animation="fadeInUp" data-delay="0">{{ 'lang.storefront.form.newsletter.label'|t }}</h3>
					<p data-animation="fadeInUp" data-delay="0.25">{{ apps.newsletter.description|default('lang.apps.newsletter.description'|t) }}</p>

					<div class="form-inline" data-animation="fadeInUp" data-delay="0.5">
						<div class="form-group">
							<label class="sr-only" for="newsletter_name">{{ 'lang.storefront.form.name.placeholder'|t }}</label>
							<input type="text" name="nome_newsletter" class="form-control" id="name_newsletter" placeholder="{{ 'lang.storefront.form.name.placeholder'|t }}" required>
						</div>
						<div class="form-group">
							<label class="sr-only" for="newsletter_email">{{ 'lang.storefront.form.email.placeholder'|t }}</label>
							<input type="email" name="email_newsletter" class="form-control" id="email_newsletter" placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}" required>
						</div>
						<button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} submit-newsletter">{{ 'lang.storefront.form.newsletter.button'|t }}</button>
					</div>
				</div>
			</section>
		{% endif %}

		{% set brands = brands("order:#{store.theme_options.home_brands_sorting} limit:6") %}
		{% if brands %}
			<section class="block brands-block">
				<div class="{{ layout_container }}">
					<h3>{{ 'lang.storefront.home.block.brands.title'|t }}</h3>
					<div class="row">
						{% for brand in brands %}
							<div class="col-xs-2 brand {{ brand.image.video_url ? 'has-video' : '' }}">
								<a href="{{ brand.url }}" class="img-frame">{{ generic_macros.media_image(brand.image, brand.image.thumb, brand.title, '', 'src', '', '', true) }}</a>
							</div>
						{% endfor %}
					</div>
					<p class="small margin-top"><a href="{{ site_url('brands') }}" class="text-muted text-underline">{{ 'lang.storefront.brands.title'|t }}</a></p>
				</div>
			</section>
		{% endif %}

	</div>

{% endblock %}

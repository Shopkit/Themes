{#
Template Name: Mosaic
Author: Shopkit
Version: 4.0
Description: This is the base layout. It's included in every page with this code: {% extends 'base.tpl' %}
#}

{% import 'macros.tpl' as generic_macros %}

{# Vars #}
{% set products_per_page_catalog = store.products_per_page_catalog ?: 12 %}
{% set categories_per_page = store.categories_per_page ?: 12 %}
{% set brands_per_page = store.brands_per_page ?: 24 %}
{% set store_name = store.name|e_attr  %}
{% set posts_per_page = store.theme_options.posts_per_page ?: 3 %}
{% set show_search_suggestions = store.theme_options.show_search_suggestions == 'block' ? '' : 'remove-typeahead' %}

<!DOCTYPE html>
<!--[if lt IE 7]>      <html class="no-js lt-ie9 lt-ie8 lt-ie7"> <![endif]-->
<!--[if IE 7]>         <html class="no-js lt-ie9 lt-ie8"> <![endif]-->
<!--[if IE 8]>         <html class="no-js lt-ie9"> <![endif]-->
<!--[if gt IE 8]><!--> <html class="no-js" lang="{{ store.storefront_language }}"> <!--<![endif]-->
<head>
	<meta charset="utf-8">
	<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
	<title>{{ title }}</title>
	<meta name="description" content="{{ description|e_attr }}">
	<meta name="keywords" content="{{ tags|e_attr }}">
	<meta name="viewport" content="width=device-width, initial-scale=1">

	{{ social_metadata }}

	{% if store.show_branding %}
		<meta name="author" content="Shopkit">
	{% endif %}

	{% if store.translate_meta %}
		<meta name="google-translate-customization" content="{{ store.translate_meta }}">
	{% endif %}

	<link rel="canonical" href="{{ canonical_url }}" />

	<link rel="alternate" href="{{ site_url('rss') }}" type="application/rss+xml" title="{{ store.name|e_attr }}">

	{% if store.favicon %}
		<link rel="shortcut icon" href="{{ store.favicon }}">
	{% endif %}

	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="{{ fonts }}" rel="stylesheet">

	<link id="theme-css" rel="stylesheet" href="{{ store.assets.css }}">
	{{ icon_library }}

	{% if store.custom_css %}
		<style>{{ store.custom_css }}</style>
	{% endif %}

	<script src="{{ assets_url('assets/common/vendor/modernizr/2.7.1/modernizr.min.js') }}"></script>
	<script src="{{ assets_url('assets/common/vendor/jquery/1.9.1/jquery.min.js') }}"></script>

	{{ head_content }}

</head>
<body class="template-mosaic {{ css_class }} {{ store.theme_options.icon_library }}">

	<div class="sidebar">

		<header>

			{% if store.settings.cart.users_registration != 'disabled' %}
				{% if user.is_logged_in %}
					<a href="{{ site_url('account') }}" class="link-account btn-slide" data-target=".account">{{ icons('user') }}</a>
				{% else %}
					<a href="{{ site_url('signin') }}" class="link-signin">{{ icons('sign-in') }}</a>
				{% endif %}
			{% endif %}

			<a href="{{ site_url('cart') }}" class="btn-cart btn-slide" data-target=".cart">
				<span>{{ cart.item_count }}</span>
				{{ icons('shopping-cart') }}
			</a>

			<a href="#" class="btn-navbar">
				{{ icons('bars') }}
			</a>

			{% if apps.newsletter %}
				<a href="#" class="btn-newsletter btn-slide" data-target=".newsletter">
					{{ icons('envelope') }}
				</a>
			{% endif %}

			<div class="inner-header">

				{% if store.logo %}
					<a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store.name|e_attr }}"></a>
				{% else %}
					<h1 class="logo"><a href="{{ site_url() }}">{{ store.name }}</a></h1>
				{% endif %}

				<div class="content-header">
					<h3>{{ store.description }}</h3>
					<h4>{{ store.notice }}</h4>
					<hr>

					<nav class="main-nav">
						<ul class="unstyled">
							{% for primary_navigation in store.navigation.primary %}
								<li class="menu-{{ primary_navigation.menu_text|slug }}"><a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a></li>
							{% endfor %}
						</ul>
					</nav>

					{% if store.theme_options.show_search %}
						<form action="{{ site_url('search') }}" class="search-bar {{ show_search_suggestions }}">
							{{ icons('search') }}
							<input type="search" value="{{ search ? search.query }}" placeholder="{{ 'lang.storefront.layout.header.search'|t }}" name="q">
							<button type="submit" class="sr-only">{{ 'lang.storefront.layout.header.search'|t }}</button>
						</form>
					{% endif %}
				</div>

			</div>

			<nav class="secondary-nav">
				<ul class="unstyled">
					<li><a href="#" class="btn-slide" data-target=".categories">{{ 'lang.storefront.layout.categories.title'|t }}</a></li><li><a href="#" class="btn-slide" data-target=".pages">{{ 'lang.storefront.layout.footer.pages.title'|t }}</a></li>
				</ul>
			</nav>

		</header>

		<footer>

			<nav class="social-nav">
				<ul class="unstyled">
					{% if apps.newsletter %}<li><a href="#" class="btn-newsletter btn-slide" data-target=".newsletter">{{ icons('envelope') }}</a></li>{% endif %}
					{% if store.facebook %}<li><a target="_blank" href="{{ store.facebook }}">{{ icons('facebook-f') }}</a></li>{% endif %}
					{% if store.twitter %}<li><a target="_blank" href="{{ store.twitter }}">{{ icons('twitter') }}</a></li>{% endif %}
					{% if store.instagram %}<li><a target="_blank" href="{{ store.instagram }}">{{ icons('instagram') }}</a></li>{% endif %}
					{% if store.pinterest %}<li><a target="_blank" href="{{ store.pinterest }}">{{ icons('pinterest') }}</a></li>{% endif %}
					{% if store.youtube %}<li><a target="_blank" href="{{ store.youtube }}">{{ icons('youtube') }}</a></li>{% endif %}
					{% if store.linkedin %}<li><a target="_blank" href="{{ store.linkedin }}">{{ icons('linkedin-square') }}</a></li>{% endif %}
					{% if store.tiktok %}<li><a target="_blank" href="{{ store.tiktok }}" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok') }}</a></li>{% endif %}
					<li class="link-social-rss"><a href="{{ site_url('rss') }}">{{ icons('rss') }}</a></li>
					{% if apps.google_translate %}
						{{ generic_macros.google_translate(apps.google_translate) }}
					{% endif %}
				</ul>
			</nav>

			{% if store.is_ssl %}
				<div class="text-center" style="margin-bottom:30px;"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ assets_url('templates/assets/common/icons/secure-site-ssl.png') }}" alt="Site Seguro" title="Site Seguro" style="height: 30px;" class="lazy"></div>
			{% endif %}

			{% if store.theme_options.footer_images %}
				<div class="row">
					<div class="footer-images margin-bottom">
						{% for footer_image in store.theme_options.footer_images %}
							{{ footer_image.link ? '<a href="' ~ footer_image.link ~ '" target="_blank">' : '' }}
							<img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ footer_image.image.full }}" alt="{{ footer_image.title }}" title="{{ footer_image.title }}">
							{{ footer_image.link ? '</a>' : '' }}
						{% endfor %}
					</div>
				</div>
			{% endif %}

			<p>&copy; <strong>{{ store.name }}</strong> {{ "now"|date("Y") }}. {{ 'lang.storefront.layout.footer.copyright'|t }}.</p>
			{% if store.footer_info %}<p>{{ store.footer_info|nl2br }}</p>{% endif %}

			{% if store.show_branding %}
				<div class="powered-by">
					{{ 'lang.storefront.layout.footer.poweredby'|t }}<br><a href="https://shopk.it/?utm_source={{ store.username }}&amp;utm_medium=referral&amp;utm_campaign=Shopkit-Stores-Branding" title="Powered by Shopkit e-commerce" target="_blank" rel="nofollow"><img src="{{ assets_url('assets/frontend/img/logo-shopkit-black.png') }}" alt="Powered by Shopkit e-commerce" title="Powered by Shopkit e-commerce" style="height:25px;" height="25" width="105"></a>
				</div>
			{% endif %}
		</footer>

	</div>

	<div class="cart slide-bar well-featured {{ store.theme_options.well_featured_shadow }}">

		<header role="none">
			<h3>{{ 'lang.storefront.cart.title'|t }}</h3>
			<span class="price">{{ cart.subtotal | money_with_sign }}</span>
		</header>

		<section>
			{% if cart.items %}

				{% for item in cart.items %}
					<div class="cart-item">
						<p><strong>{{ item.qty }}x</strong> {{ item.title }}</p>
						{% if item.extras %}
                            <div class="items-extra-wrapper">
                                {% set item_extra_tip = '' %}
                                {% for key, extra in item.extras %}
                                    {% set item_extra_tip = item_extra_tip ~ extra.title ~': '~ extra.value ~ (loop.last ? '' : '</br>') %}
                                {% endfor %}
                                <span href="#item-extra-{{ item.item_id }}" class="inline-block small" data-toggle="tooltip" title="{{ item_extra_tip }}" data-html="true">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span></span>
                            </div>
                        {% endif %}
						<p class="price"><strong>{{ item.price | money_with_sign }}</strong>
					</div>

					<hr>
				{% endfor %}

				<div class="cart-buttons">
					<a href="{{ site_url('cart') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} margin-bottom-sm">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
                    <a href="{{ site_url('cart/data') }}" class="btn btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }}</a>
				</div>

			{% else %}
				<p>{{ 'lang.storefront.cart.no_products'|t }}</p>
			{% endif %}

			<div class="payment-logos">
				{% for payment in store.payments %}
					{% if payment.active and payment.image %}
						<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ payment.image }}" alt="{{ payment.title }}" title="{{ payment.title }}" class="lazy">
					{% endif %}
				{% endfor %}
			</div>

			<div class="text-center"><a class="close" href="#" data-target=".cart">&times;</a></div>

		</section>

	</div>

	<div class="categories slide-bar well-featured {{ store.theme_options.well_featured_shadow }}">

		<header role="none">
			<h3>{{ 'lang.storefront.layout.categories.title'|t }}</h3>
		</header>

		<section>

			<ul class="unstyled list">
				{% for catalog_menu in store.navigation.catalogs_menus %}
					<li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
						<a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
					</li>
				{% endfor %}

				{% for products_category in categories %}
					<li class="{{ (category.id == products_category.id) ? 'active' }} {{ 'menu-' ~ products_category.handle }}">

						{% if products_category.children %}
							<a href="{{ '#category_' ~ products_category.id }}" data-href="{{ products_category.url }}" data-toggle="collapse" target="{{ '#category_' ~ products_category.id }}">{{ products_category.title }} &nbsp; {{ icons('angle-down') }}</a>

							<ul id="{{ 'category_' ~ products_category.id }}" class="sub-categories collapse {{ (category.parent == products_category.id or product.categories[0].parent == products_category.id or category.id == products_category.id or products_category.id == product.categories[0].id) ? 'in' }}">
								{% for sub_category in products_category.children %}
									<li class="{{ (category.id == sub_category.id or product.categories[0].id == sub_category.id) ? 'active' }} {{ 'menu-' ~ sub_category.handle }}">

										{% if sub_category.children %}
											<a href="{{ '#sub_category_' ~ sub_category.id }}" data-href="{{ sub_category.url }}" data-toggle="collapse" target="{{ '#sub_category_' ~ sub_category.id }}">{{ sub_category.title }} &nbsp; {{ icons('angle-down') }}</a>

											<ul id="{{ 'sub_category_' ~ sub_category.id }}" class="collapse sub-subcategories {{ (category.parent == sub_category.id or product.categories[0].parent == sub_category.id or category.id == sub_category.id or sub_category.id == product.categories[0].id) ? 'in' }}">
												{% for children in sub_category.children %}
													<li class="{{ (category.id == children.id or product.categories[0].id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
														<a href="{{ children.url }}">{{ children.title }}</a>
													</li>
												{% endfor %}
											</ul>
										{% else %}
											<a href="{{ sub_category.url }}">{{ sub_category.title }}</a>
										{% endif %}
									</li>
								{% endfor %}
							</ul>
						{% else %}
							<a href="{{ products_category.url }}">{{ products_category.title }}</a>
						{% endif %}
					</li>
				{% endfor %}
			</ul>

			<div class="text-center"><a class="close" href="#" data-target=".categories">&times;</a></div>
		</section>

	</div>

	{% if store.settings.cart.users_registration != 'disabled' and user.is_logged_in %}
		<div class="account slide-bar well-featured {{ store.theme_options.well_featured_shadow }}">
			<header role="none">
				<h3>{{ 'lang.storefront.layout.greetings'|t }} {{ user.name|first_word }}</h3>
			</header>
			<section>
				<ul class="unstyled list">
					<li class="{{ current_page == 'account' ? 'active' }}"><a href="{{ site_url('account') }}">{{ 'lang.storefront.account.my_account'|t }}</a></li>
					<li class="{{ current_page == 'account-orders' ? 'active' }}"><a href="{{ site_url('account/orders')}}">{{ 'lang.storefront.layout.orders.title'|t }}</a></li>
					<li class="{{ current_page == 'account-profile' ? 'active' }}"><a href="{{ site_url('account/profile')}}">{{ 'lang.storefront.layout.client.title'|t }}</a></li>
					<li class="{{ current_page == 'account-wishlist' ? 'active' }}"><a href="{{ site_url('account/wishlist')}}">{{ 'lang.storefront.layout.wishlist.title'|t }}</a></li>
					{% if store.settings.rewards.active %}<li class="{{ current_page == 'account-rewards' ? 'active' }}"><a href="{{ site_url('account/rewards')}}">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }} ({{ user.rewards }})</a></li>{% endif %}
					<li><a href="{{ site_url('account/logout')}}">{{ 'lang.storefront.layout.logout.title'|t }}</a></li>
				</ul>
				<div class="text-center"><a class="close" href="#" data-target=".account">&times;</a></div>
			</section>
		</div>
	{% endif %}

	{% if apps.newsletter %}
		<div class="newsletter slide-bar well-featured {{ store.theme_options.well_featured_shadow }}">
			<header role="none">
				<h3>{{ 'lang.storefront.form.newsletter.label'|t }}</h3>
			</header>

			<section class="padding">
				<p>Inscreva-se na nossa newsletter para receber todas as novidades no seu e-mail.</p>
				<br>

				<input name="nome_newsletter" type="text" placeholder="{{ 'lang.storefront.form.name.label'|t }}" class="input-block-level" required="">
				<input name="email_newsletter" type="email" placeholder="{{ 'lang.storefront.form.email.label'|t }}" class="input-block-level" required="">
				<button class="btn btn-primary {{ store.theme_options.button_primary_shadow }} submit-newsletter" type="button">{{ 'lang.storefront.form.newsletter.button'|t }}</button>

				<div class="text-center"><a class="close" href="#" data-target=".newsletter">&times;</a></div>
			</section>
		</div>
	{% endif %}

	<div class="pages slide-bar well-featured {{ store.theme_options.well_featured_shadow }}">

		<header role="none">
			<h3>{{ 'lang.storefront.layout.footer.pages.title'|t }}</h3>
		</header>

		<section>

			<ul class="unstyled list">
				{% for secondary_navigation in store.navigation.secondary %}
					<li class="menu-{{ secondary_navigation.menu_text|slug }}"><a href="{{ secondary_navigation.menu_url }}" {{ secondary_navigation.target_blank ? 'target="_blank"' }}>{{ secondary_navigation.menu_text|e('html') }}</a></li>
				{% endfor %}
			</ul>

			<div class="text-center"><a class="close" href="#" data-target=".pages">&times;</a></div>

		</section>

	</div>

	<section class="main">

		{% block content %}{% endblock %}

		{% set reviews = reviews("order:random product:#{product.id} limit:6") %}

		{% if apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
			{{ generic_macros.reviews_block(reviews) }}
		{% endif %}

	</section>

	{% if store.theme_options.popups|length > 0 %}
		{% for popup in store.theme_options.popups %}
			{% if get.preview or (('all' in popup.location) or (current_page in popup.location)) %}
				{% if popup.type == 'popup' %}
					<div class="modal fade banner-theme-options" id="banner-{{ popup.type }}-{{ popup.unique_id }}" data-unique_id="{{ popup.unique_id }}" data-type="{{ popup.type }}" data-show_timing="{{ popup.show_timing }}" role="dialog" aria-labelledby="banner-popupLabel" aria-modal="true">
						<div class="modal-dialog {{ popup.modal_size }}" role="document">
							<div class="modal-content">
								<div class="modal-body" style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}">
									<button type="button" class="close" data-index="{{ popup.id }}" data-unique_id="{{ popup.unique_id }}" aria-label="Close" style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}"><span aria-hidden="true">&times;</span></button>
									<div class="banner-content {{ popup.image.full ? 'image-' ~ popup.image_position : 'no-image' }} {{ popup.content ? 'has-content' : 'no-content' }}">
										{% if popup.image.full %}
											<div class="popup-image-wrapper">
												{% if popup.image.video_url %}
                                                    <video class="popup-video" data-size="{{ popup.image_background_size }}" style="object-fit:{{ popup.image_background_size ? popup.image_background_size }};object-position:{{ popup.image_background_size == 'cover' ? (popup.image_background_position_x ~ ' ' ~ popup.image_background_position_y ~ ';') : '' }}" autoplay muted loop playsinline poster="{{ popup.image.full }}" aria-label="{{ popup.image.alt ? popup.image.alt : popup.title }}" preload="auto" webkit-playsinline>
                                                        <source src="{{ popup.image.video_url }}" type="video/mp4">
                                                            {{ popup.image.alt ? popup.image.alt : popup.title }}
                                                	</video>
                                                {% else %}
													<div class="banner-image" data-size="{{ popup.image_background_size }}" style="background-image:url({{ popup.image.full }});background-size:{{ popup.image_background_size ? popup.image_background_size }};background-position:{{ popup.image_background_size == 'cover' ? (popup.image_background_position_x ~ ' ' ~ popup.image_background_position_y ~ ';') : '' }}"></div>
												{% endif %}
											</div>
										{% endif %}
										{% if popup.content %}
											<div class="popup-content-wrapper">
												<div class="banner-text">{{ popup.content }}</div>
												{{ generic_macros.popup_interactions(popup) }}
											</div>
										{% else %}
											{% if popup.interaction == 'button' or popup.interaction == 'newsletter' %}
												<div class="popup-content-wrapper">
													{{ generic_macros.popup_interactions(popup) }}
												</div>
											{% endif %}
										{% endif %}
									</div>
								</div>
							</div>
						</div>
					</div>
				{% elseif popup.type == 'slide' or popup.type == 'banner' %}
					<div id="banner-{{ popup.type }}-{{ popup.unique_id }}" class="{{ popup.type == 'slide' ? popup.slide_position : popup.banner_position }} banner-theme-options hidden {{ popup.type == 'banner' and popup.style == 'full' ? 'banner-inline' : 'banner-floating' }} {{ popup.modal_size }}" data-unique_id="{{ popup.unique_id }}" data-type="{{ popup.type }}" data-show_timing="{{ popup.show_timing }}">
						<div class="banner-wrapper {{ popup.type == 'banner' ? 'size-' ~ popup.style : '' }}" style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}">
							<button type="button" class="close" data-index="{{ popup.id }}" data-unique_id="{{ popup.unique_id }}" aria-label="Close" style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}">
								<span aria-hidden="true">&times;</span>
							</button>
							<div class="banner-content {{ popup.image.full ? 'image-' ~ popup.image_position : 'no-image' }} {{ popup.content ? 'has-content' : 'no-content' }}">
								{% if popup.image.full and popup.type == 'slide' %}
									<div class="popup-image-wrapper">
										{% if popup.image.video_url %}
                                            <video class="popup-video" data-size="{{ popup.image_background_size }}" style="object-fit:{{ popup.image_background_size ? popup.image_background_size }};object-position:{{ popup.image_background_size == 'cover' ? (popup.image_background_position_x ~ ' ' ~ popup.image_background_position_y ~ ';') : '' }}" autoplay muted loop playsinline poster="{{ popup.image.full }}" aria-label="{{ popup.image.alt ? popup.image.alt : popup.title }}" preload="auto" webkit-playsinline>
                                                <source src="{{ popup.image.video_url }}" type="video/mp4">
                                                            {{ popup.image.alt ? popup.image.alt : popup.title }}
                                        	</video>
                                        {% else %}
											<div class="banner-image" data-size="{{ popup.image_background_size }}" style="background-image:url({{ popup.image.full }});background-size:{{ popup.image_background_size ? popup.image_background_size }};background-position:{{ popup.image_background_size == 'cover' ? (popup.image_background_position_x ~ ' ' ~ popup.image_background_position_y ~ ';') : '' }}"></div>
										{% endif %}
									</div>
								{% endif %}
								{% if popup.content %}
									<div class="popup-content-wrapper">
										<div class="banner-text">{{ popup.content }}</div>
										{{ generic_macros.popup_interactions(popup) }}
									</div>
								{% else %}
									{% if popup.interaction == 'button' or popup.interaction == 'newsletter' %}
										<div class="popup-content-wrapper">
											{{ generic_macros.popup_interactions(popup) }}
										</div>
									{% endif %}
								{% endif %}
							</div>
						</div>
					</div>
				{% endif %}
			{% endif %}
		{% endfor %}
	{% endif %}

	{% if current_page == 'contact' and store.settings.withdrawal_form_active %}
		<div class="modal hide fade" id="withdrawal-modal" tabindex="-1" role="dialog" aria-labelledby="withdrawal-modal-title">
			<div class="modal-dialog" role="document">
				<div class="modal-content text-left">
					<div class="modal-header">
						<button type="button" class="close" data-dismiss="modal" aria-label="{{ 'lang.storefront.layout.button.close'|t }}"><span aria-hidden="true">&times;</span></button>
						<h3 class="modal-title" id="withdrawal-modal-title">{{ 'lang.storefront.withdrawal.modal.title'|t }}</h3>
					</div>
					{{ form_open(site_url('withdrawal_form'), { 'id' : 'withdrawal-form', 'method' : 'post' }) }}
						<input type="hidden" name="confirmed" value="0">

						<div class="modal-body js-withdrawal-step1">
							<div class="form-group">
								<label for="withdrawal-name">{{ 'lang.storefront.form.name.label'|t }} <small class="muted">(*)</small></label>
								<input type="text" name="name" id="withdrawal-name" class="form-control input-block-level" placeholder="{{ 'lang.storefront.form.name.placeholder'|t }}" value="{{ user.name|e_attr }}" required>
							</div>
							<div class="form-group">
								<label for="withdrawal-email">{{ 'lang.storefront.form.email.label'|t }} <small class="muted">(*)</small></label>
								<input type="email" name="email" id="withdrawal-email" class="form-control input-block-level" placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}" value="{{ user.email|e_attr }}" required>
							</div>
							<div class="form-group">
								<label for="withdrawal-order-number">{{ 'lang.storefront.withdrawal.form.order_number.label'|t }} <small class="muted">(*)</small></label>
								<input type="text" name="order_number" id="withdrawal-order-number" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.form.order_number.help'|t }}" required>
							</div>
							<div class="form-group">
								<label>{{ 'lang.storefront.withdrawal.scope.label'|t }}</label>
								<div class="radio"><label><input type="radio" name="scope" value="all" checked> {{ 'lang.storefront.withdrawal.scope.all'|t }}</label></div>
								<div class="radio"><label><input type="radio" name="scope" value="some"> {{ 'lang.storefront.withdrawal.scope.some'|t }}</label></div>
							</div>
							<div class="form-group">
								<label for="withdrawal-products">{{ 'lang.storefront.withdrawal.products.label'|t }}</label>
								<textarea name="products" id="withdrawal-products" rows="2" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.products.help'|t }}"></textarea>
							</div>
							<div class="form-group">
								<label for="withdrawal-notes">{{ 'lang.storefront.withdrawal.notes.label'|t }}</label>
								<textarea name="notes" id="withdrawal-notes" rows="2" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.notes.help'|t }}"></textarea>
							</div>
						</div>

						<div class="modal-body js-withdrawal-step2 hidden">
							<p class="text-info">{{ 'lang.storefront.withdrawal.review.intro'|t }}</p>
							<div class="withdrawal-recap">
								<p><strong>{{ 'lang.storefront.form.name.label'|t }}:</strong> <span class="js-recap-name"></span></p>
								<p><strong>{{ 'lang.storefront.form.email.label'|t }}:</strong> <span class="js-recap-email"></span></p>
								<p><strong>{{ 'lang.storefront.withdrawal.form.order_number.label'|t }}:</strong> <span class="js-recap-order"></span></p>
								<p><strong>{{ 'lang.storefront.withdrawal.scope.label'|t }}:</strong> <span class="js-recap-scope"></span></p>
								<p class="js-recap-products-row"><strong>{{ 'lang.storefront.withdrawal.products.label'|t }}:</strong> <span class="js-recap-products"></span></p>
								<p class="js-recap-notes-row"><strong>{{ 'lang.storefront.withdrawal.notes.label'|t }}:</strong> <span class="js-recap-notes"></span></p>
							</div>
							<div class="g-recaptcha margin-top-xs margin-bottom-sm" id="g-recaptcha-withdrawal"></div>
						</div>

						<div class="modal-body js-withdrawal-step3 hidden">
							<div class="alert js-withdrawal-result" data-success="alert-success" data-danger="alert-danger" data-default-error="{{ 'lang.storefront.withdrawal.messages.error'|t }}"></div>
						</div>

						<div class="modal-footer">
							<button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-continue js-withdrawal-step1">{{ 'lang.storefront.withdrawal.continue'|t }}</button>
							<button type="button" class="btn btn-default js-withdrawal-back js-withdrawal-step2 hidden">{{ 'lang.storefront.withdrawal.back'|t }}</button>
							<button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-confirm js-withdrawal-step2 hidden">{{ 'lang.storefront.withdrawal.confirm_button'|t }}</button>
							<button type="button" class="btn btn-default js-withdrawal-back-result js-withdrawal-step3 hidden">{{ 'lang.storefront.withdrawal.back'|t }}</button>
						</div>
					{{ form_close() }}
				</div>
			</div>
		</div>
	{% endif %}

	{% if current_page == 'account-orders' %}
		{% if store.settings.order_return_active and user.order_detail.status == 8 and user.order_detail.delivered_at %}
			<div class="modal hide fade" id="return-modal" tabindex="-1" role="dialog" aria-labelledby="return-modalLabel" aria-modal="true">
				{{ form_open(site_url('return_form/' ~ user.order_detail.id), { 'method' : 'post' }) }}
					<div class="modal-header">
						<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
						<h3>{{ 'lang.storefront.account.orders.order_detail.return.title'|t }}</h3>
					</div>
					<div class="modal-body">

						<div class="alert alert-danger hidden">
							<button type="button" class="close" data-dismiss="alert">×</button>
							<h5>{{ 'lang.storefront.layout.events.form.error'|t }}</h5>
							<div class="errors"></div>
						</div>

						{% set return_date = store.settings.order_return_time ? user.order_detail.delivered_at|date_modify('+' ~ store.settings.order_return_time ~ ' days') : '' %}

						{% if return_date and return_date < date('now') %}
							<p>{{ 'lang.storefront.account.orders.order_detail.return.expired'|t(return_date|format_datetime('long', 'none')) }}</p>
						{% else %}
							{% if store.settings.order_return_time %}
								<div class="alert alert-info">
									<button type="button" class="close" data-dismiss="alert">×</button>
									<i class="icon margin-right-xxs">{{ icons('info-circle') }}</i>
									{{ 'lang.storefront.account.orders.order_detail.return.expire'|t(return_date|format_datetime('long', 'none')) }}.
								</div>
							{% endif %}

							{% if user.order_detail.products|filter(product => product.is_product) %}
								<ul class="list-group list-return-products well-featured {{ store.theme_options.well_featured_shadow }}">
									{% for product in user.order_detail.products|filter(product => product.is_product) %}
										{% set product_subtotal = (product.price * product.quantity) + product.price_extras %}
										<li class="list-group-item list-radio-block">
											<label for="return_product_{{ product.id }}">
												<div class="list-radio-content">
													<div class="list-radio-input">
														<input type="checkbox" name="return[{{ product.id }}][{{ product.id_option ?: '' }}]" id="return-{{ product.id ~ ( product.id_option ? '-' ~ product.id_option : '') }}" value="1" class="return-checkbox no-margin">
													</div>
													<div class="list-radio-image padding-right-xs">
														<img src="{{ product.image.square }}" class="media-object img-thumbnail" width="60" height="60">
													</div>
													<div class="list-radio-description">
														<div class="shipping-method">
															<h4>{{ product.title|replace({(' - ' ~ product.option): ''}) }}</h4>
															<p>{{ product.quantity }}x {{ product.price|money_with_sign(user.order_detail.currency) }}{% if product.option %} &mdash; <span>{{ product.option }}</span>{% endif %}</p>
														</div>
													</div>
													<div class="list-radio-qtd">
														<label for="qtd-{{ product.id ~ ( product.id_option ? '-' ~ product.id_option : '') }}" class="small">{{ 'lang.storefront.account.orders.order_detail.return.quantity'|t }}</label>
														<input type="number" name="qtd[{{ product.id }}][{{ product.id_option ?: '' }}]" id="qtd-{{ product.id ~ ( product.id_option ? '-' ~ product.id_option : '') }}" class="form-control input-sm return-qtd pull-right no-margin" style="width: 70px;" value="1" min="1" max="{{ product.quantity }}" disabled>
													</div>
												</div>
											</label>
										</li>
									{% endfor %}
								</ul>
							{% endif %}

							<div class="form-group">
								<label for="reason">{{ 'lang.storefront.account.orders.order_detail.return.reason.label'|t }}</label>
								<select name="reason" id="reason" class="form-control input-block-level" required>
									<option value="" selected disabled></option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option1'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option1'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option2'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option2'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option3'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option3'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option4'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option4'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option5'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option5'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option6'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option6'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option7'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option7'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option8'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option8'|t }}</option>
									<option value="{{ 'lang.storefront.account.orders.order_detail.return.reason.option9'|t }}">{{ 'lang.storefront.account.orders.order_detail.return.reason.option9'|t }}</option>
								</select>
							</div>

							<div class="form-group">
								<label for="observations">{{ 'lang.storefront.account.orders.order_detail.return.observations.label'|t }}</label>
								<textarea cols="80" rows="4" class="form-control input-block-level" id="observations" name="observations" placeholder="{{ 'lang.storefront.account.orders.order_detail.return.observations.placeholder'|t }}"></textarea>
							</div>

							<div class="return-methods form-group">
								<label for="return_method">{{ 'lang.storefront.account.orders.order_detail.return.method.title'|t }}</label>

								<ul class="list-group well-featured">
									<li class="list-group-item list-radio-block">
										<label for="return_method_0">
											<div class="list-radio-content">
												<div class="list-radio-input">
													<input type="radio" name="return_method" id="return_method_0" value="self" required>
												</div>
												<div class="list-radio-description">
													<div class="return-method">
														{{ 'lang.storefront.account.orders.order_detail.return.method.self'|t }}
													</div>
												</div>
												<div class="list-radio-price">
												</div>
											</div>
										</label>
									</li>
									{% if store.settings.order_return_request %}
										<li class="list-group-item list-radio-block">
											<label for="return_method_1">
												<div class="list-radio-content">
													<div class="list-radio-input">
														<input type="radio" name="return_method" id="return_method_1" value="pickup" required>
													</div>
													<div class="list-radio-description">
														<div class="return-method">
															{{ 'lang.storefront.account.orders.order_detail.return.method.pickup'|t }}
														</div>
													</div>
													<div class="list-radio-price">
													</div>
												</div>
											</label>
										</li>
									{% endif %}
								</ul>
							</div>

							{% if store.settings.order_return_page %}
								<div class="accept_terms form-group">
									<div class="checkbox">
										<label>
											<input type="checkbox" name="accept_terms" id="accept_terms" value="1" required>
											{{ 'lang.storefront.return.terms'|t([store.settings.order_return_page.url]) }}
										</label>
									</div>
								</div>
							{% endif %}
						{% endif %}
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						{% if not return_date or return_date > date('now') %}
							<button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.account.orders.order_detail.return.submit'|t }}</button>
						{% endif %}
					</div>
				{{ form_close() }}
			</div>
		{% endif %}
	{% endif %}


        {# Events #}
        {% if events.wishlist %}
            <div class="modal fade" id="wishlist-modal" tabindex="-1" role="dialog" aria-labelledby="wishlist-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="text-center">
                                {% if events.wishlist.added %}
                                    {{ icons('heart', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.wishlist.added'|t }}</h3>
                                {% elseif events.wishlist.removed %}
                                    {{ icons('heart', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.wishlist.removed'|t }}</h3>
                                {% endif %}
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.keep_buying'|t }}</button>
                            <a href="{{ site_url('account/wishlist') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.wishlist.see'|t }}</a>
                        </div>
                    </div>
                </div>
            </div>
            <script>
                $(document).ready(function(){
                    $('#wishlist-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.cart %}
            <div class="modal fade" id="cart-modal" tabindex="-1" role="dialog" aria-labelledby="cart-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">

                                {% if events.cart.stock_qty or events.cart.stock_sold_single or events.cart.no_stock or events.cart.min_quantity or events.cart.max_quantity %}

                                    {% if events.cart.stock_qty %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.not_enough_stock'|t }}</h3>
                                    {% endif %}
                                    {% if events.cart.stock_sold_single %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="text-muted">{{ 'lang.storefront.layout.events.cart.stock_sold_single'|t }} <strong>{{ events.cart.stock_sold_single }}</strong></h4>
                                    {% endif %}
                                    {% if events.cart.no_stock %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.products_without_stock'|t }}</h3>
                                    {% endif %}
                                    {% if events.cart.min_quantity %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="text-muted"><strong>{{ events.cart.min_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.min_quantity'|t|format(events.cart.min_quantity_value) }}</h4>
                                    {% endif %}
                                    {% if events.cart.max_quantity %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="text-muted"><strong>{{ events.cart.max_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.max_quantity'|t|format(events.cart.max_quantity_value) }}</h4>
                                    {% endif %}

                                {% else %}

                                    {% if events.cart.added %}
                                        {{ icons('check', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.added'|t }}</h3>
                                    {% elseif events.cart.error %}
                                        {{ icons('times', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.error'|t }}</h3>
                                    {% elseif events.cart.updated %}
                                        {{ icons('sync', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.updated'|t }}</h3>
                                    {% elseif events.cart.session_updated_items or events.cart.session_not_updated_items or events.cart.session_updated %}
                                        {{ icons('sync', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.updated'|t }}</h3>

                                        {% if events.cart.session_updated_items %}
                                            <h4 class="text-left margin-top">{{ 'lang.storefront.layout.events.cart.updated_items'|t }}</h4>
                                            <ul class="text-left">
                                                {% for product in events.cart.session_updated_items %}
                                                    <li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
                                                {% endfor %}
                                            </ul>
                                        {% endif %}
                                        {% if events.cart.session_not_updated_items %}
                                            <h4 class="text-left margin-top">{{ 'lang.storefront.layout.events.cart.not_updated_items'|t }}</h4>
                                            <ul class="text-left">
                                                {% for product in events.cart.session_not_updated_items %}
                                                    <li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
                                                {% endfor %}
                                            </ul>
                                        {% endif %}
                                    {% elseif events.cart.deleted %}
                                        {{ icons('trash', 'fa-4x') }}
                                        <h3>{{ 'lang.storefront.layout.events.cart.deleted'|t }}</h3>
                                    {% endif %}

                                {% endif %}

                            </div>
                        </div>

                        <div class="modal-footer">
                            {% if events.cart.added or events.cart.session_updated_items or events.cart.session_not_updated_items %}
                                <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.keep_buying'|t }}</button>
                                <a href="{{ site_url('cart') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
                            {% else %}
                                <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                            {% endif %}
                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#cart-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.unsubscribe %}
            <div class="modal fade" id="unsubscribe-modal" tabindex="-1" role="dialog" aria-labelledby="unsubscribe-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">
                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="text-center">
                                {{ icons('envelope', 'fa-4x') }}

                                <h3>{{ 'lang.storefront.layout.events.unsubscribe_title'|t }}</h3>
                                <p>{{ 'lang.storefront.layout.events.unsubscribe_text'|t }}</p>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                        </div>
                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#unsubscribe-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.payment_status %}
            <div class="modal fade" id="payment-modal" tabindex="-1" role="dialog" aria-labelledby="payment-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.payment_status.success is same as (true) %}
                                    {{ icons('check', 'fa-4x') }}
                                {% elseif events.payment_status.success is same as (false) %}
                                    {{ icons('times', 'fa-4x') }}
                                {% else %}
                                    {{ icons('check', 'fa-4x') }}
                                {% endif %}

                                <h3>{{ events.payment_status.message }}</h3>
                            </div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#payment-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.contact_form_success or events.contact_form_errors %}
            <div class="modal fade" id="contact-modal" tabindex="-1" role="dialog" aria-labelledby="contact-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.contact_form_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.contact_form_success.title'|t }}</h3>
                                    <p>{{ 'lang.storefront.layout.events.contact_form_success.text'|t }}</p>
                                {% endif %}

                                {% if events.contact_form_errors %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.contact_form_error'|t }}</h3>
                                    <p>{{ events.contact_form_errors }}</p>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#contact-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.return_form_success %}
            <div class="modal fade" id="return-events-modal" tabindex="-1" role="dialog" aria-labelledby="return-events-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.return_form_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.return_form_success.title'|t }}</h3>
                                    <p>{{ 'lang.storefront.layout.events.return_form_success.text'|t }}</p>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#return-events-modal').modal('show');
                });
            </script>
        {% endif %}

        {% if events.return_cancel_success or events.return_cancel_errors %}
            <div class="modal fade" id="return-form-errors-modal" tabindex="-1" role="dialog" aria-labelledby="return-form-errors-modal-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.return_cancel_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.return_cancel_success'|t }}</h3>
                                {% elseif events.return_cancel_errors %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3>{{ 'lang.storefront.layout.events.return_cancel_errors'|t }}</h3>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(document).ready(function(){
                    $('#return-form-errors-modal').modal('show');
                });
            </script>
        {% endif %}

        <div class="modal fade" id="user-geolocation-modal" role="dialog" aria-labelledby="user-geolocation-modalLabel" aria-modal="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    {{ form_open(site_url('user_location'), { 'method' : 'post' }) }}
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
                            <h3 class="user-geolocation-modal-choose-country-region">{{ 'lang.storefront.layout.modals.geolocation.choose_country'|t }}</h3>
                        </div>
                        <div class="modal-body">
                            <p><span class="flag-icon user-geolocation-modal-flag"></span> <span class="user-geolocation-modal-flag-ask-country">{{ 'lang.storefront.layout.modals.geolocation.ask_country'|t }}</span></p>

                            <select name="user-geolocation-modal-select-country" id="user-geolocation-modal-select-country" class="form-control" aria-label="{{ 'lang.storefront.form.country.select.default'|t }}">
                                {% for key, country in countries %}
                                    <option value="{{ key }}">{{ country }}</option>
                                {% endfor %}
                            </select>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }} user-geolocation-modal-cancel" data-dismiss="modal">{{ 'lang.storefront.layout.button.cancel'|t }}</button>
                            <button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} user-geolocation-modal-change-country-region">{{ 'lang.storefront.layout.modals.geolocation.button.change_country'|t }}</button>
                        </div>
                    {{ form_close() }}
                </div>
            </div>
        </div>

        {# End Events #}

	<!--[if lt IE 8]>
	<div class="modal hide fade modal-alert" aria-modal="true">
		<div class="modal-header">
			<button type="button" class="close" data-dismiss="modal">×</button>
			<h3>Actualize o seu browser</h3>
		</div>
		<div class="modal-body">
			<p class="chromeframe">Está a usar um browser (navegador) desactualizado.<br><a href="http://browsehappy.com/" target="_blank">Actualize o seu browser</a> ou instale o  <a href="http://www.google.com/chromeframe/?redirect=true" target="_blank">Google Chrome Frame</a> para ter uma melhor e mais segura experiência de navegação.</p>
		</div>
		<div class="modal-footer">
			<a href="#" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</a>
		</div>
	</div>
	<![endif]-->

	<div id="fb-root"></div>

	<script src="{{ store.assets.plugins }}"></script>
	<script src="{{ store.assets.scripts }}"></script>

	<script>
		var basecolor = '{{ store.basecolor }}';

		{% if store.custom_js %}
			{{ store.custom_js }}
		{% endif %}

	</script>

	{{ footer_content }}

</body>
</html>

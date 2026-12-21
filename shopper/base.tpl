{#
Template Name: Shopper
Author: Shopkit
Version: 4.0
Description: This is the base layout. It is included in every page with this code {% extends 'base.tpl' %}
#}

{% import 'macros.tpl' as generic_macros %}

{# Vars #}
{% set products_per_page_home = store.products_per_page_home ?: 8 %}
{% set products_per_page_catalog = store.products_per_page_catalog ?: 16 %}
{% set categories_per_page = store.categories_per_page ?: 16 %}
{% set brands_per_page = store.brands_per_page ?: 32 %}
{% set layout_container = store.theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container' %}
{% set show_search_suggestions = store.theme_options.show_search_suggestions == 'block' ? '' : 'remove-typeahead' %}
{% set store_name  = store.name|e_attr  %}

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

	{% if store.favicon %}
		<link rel="shortcut icon" href="{{ store.favicon }}">
	{% endif %}

	<link rel="alternate" href="{{ site_url('rss') }}" type="application/rss+xml" title="{{ store.name|e_attr }}">

	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="{{ fonts }}" rel="stylesheet">

	{{ icon_library }}
	<link id="theme-css" rel="stylesheet" href="{{ store.assets.css }}">

	{% if store.custom_css %}
		<style>{{ store.custom_css }}</style>
	{% endif %}

	<!--[if IE 7]>
		<link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/3.2.0/css/font-awesome-ie7.min.css">
	<![endif]-->

	<script src="{{ assets_url('assets/common/vendor/modernizr/2.7.1/modernizr.min.js') }}"></script>
	<script src="{{ assets_url('assets/common/vendor/jquery/1.9.1/jquery.min.js') }}"></script>

	{{ head_content }}

</head>
<body class="template-shopper {{ css_class }} {{ store.theme_options.header_position }} {{ store.theme_options.icon_library }}">

	<header class="">
		<div class="{{ layout_container }}">
			<div class="row-fluid">

				<div class="span6">
					{% if store.logo %}
						<a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store.name|e_attr }}"></a>
					{% else %}
						<h1 class="logo"><a href="{{ site_url() }}">{{ store.name }}</a></h1>
					{% endif %}
				</div>

				<div class="span6 text-center">

					<div class="cart-wrapper">

						<a class="cart pull-right" href="{{ site_url('cart') }}">
							{{ icons('shopping-cart') }} &nbsp; &nbsp; <span class="cart-num-products"><strong>{{ cart.item_count }}</strong> {{ 'lang.storefront.macros.products.title'|t }} &nbsp; &ndash; &nbsp; </span><strong class="color">{{ cart.subtotal | money_with_sign }}</strong>
						</a>

						<div class="popover bottom show well-featured {{ store.theme_options.well_featured_shadow }}">
							<div class="arrow"></div>
							<h3 class="popover-title">{{ 'lang.storefront.cart.title'|t }} <a class="close" href="#">&times;</a></h3>
							<div class="popover-content">

								{% if cart.items %}
									<ul class="unstyled">
										{% for item in cart.items %}
											<li>
												<strong>{{ item.qty }}x</strong> <a href="{{ item.product_url }}">{{ item.title }}</a>
												{% if item.extras %}
													<div class="items-extra-wrapper">
														{% set item_extra_tip = '' %}
														{% for key, extra in item.extras %}
															{% set item_extra_tip = item_extra_tip ~ extra.title ~': '~ extra.value ~ (loop.last ? '' : '</br>') %}
														{% endfor %}
														<span href="#item-extra-{{ item.item_id }}" class="inline-block small" data-toggle="tooltip" title="{{ item_extra_tip }}" data-html="true">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span></span>
													</div>
												{% endif %}
												<span class="price">{{ item.price | money_with_sign }}</span></li>
										{% endfor %}
									</ul>

									<div class="cart-info">
										<a href="{{ site_url('cart') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} margin-bottom-sm">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
                    					<a href="{{ site_url('cart/data') }}" class="btn btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }}</a>
									</div>

								{% else %}
									<p class="centered">{{ 'lang.storefront.cart.no_products'|t }}</p>
								{% endif %}

							</div>
						</div>
					</div>

					{% if store.settings.cart.users_registration != 'disabled' %}
						{% if user.is_logged_in %}
							<a href="{{ site_url('account') }}" class="link-account text-truncate">{{ icons('user') }} &nbsp; &nbsp; {{ 'lang.storefront.layout.greetings'|t }} <strong>{{ user.name|first_word }}</strong></a>
						{% else %}
							<a href="{{ site_url('signin') }}" class="link-signin">{{ icons('sign-in') }} &nbsp; &nbsp; {{ 'lang.storefront.login.signin.title'|t }}</a>
						{% endif %}
					{% endif %}

				</div>

			</div>
		</div>
	</header>

	<div class="{{ layout_container }}">
		<nav class="navbar navbar-inverse">

			<div class="navbar-inner">

				<div class="{{ layout_container }}">

					<a class="btn btn-navbar">
						{{ icons('bars', 'fa-lg') }}
					</a>

					<div class="nav-collapse trigger-priority-nav collapse">
						<ul class="nav">
							{% for primary_navigation in store.navigation.primary %}
								<li class="menu-{{ primary_navigation.menu_text|slug }}"><a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a></li>
							{% endfor %}
						</ul>

						<div class="categories pull-right {% if apps.google_translate %}has-language{% endif %}">
							<a href="#">{{ 'lang.storefront.layout.categories.title'|t }} {{ icons('angle-down') }}</a>

							<ul class="unstyled">
								{% for catalog_menu in store.navigation.catalogs_menus %}
									<li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
										<a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
									</li>
								{% endfor %}

								{% for products_category in categories %}
									<li class="{{ (category.id == products_category.id) ? 'active' }} {{ 'menu-' ~ products_category.handle }}">

										{% if products_category.children %}
											<a data-total-products="{{ products_category.total_products }}" href="{{ '#category_' ~ products_category.id }}" data-href="{{ products_category.url }}" data-toggle="collapse" target="{{ '#category_' ~ products_category.id }}">{{ products_category.title }} {{ icons('angle-down') }}</a>

											<ul id="{{ 'category_' ~ products_category.id }}" class="sub-categories collapse {{ (category.parent == products_category.id or category.id == products_category.id) ? 'in' }}">

												{% for sub_category in products_category.children %}
													<li class="{{ (category.id == sub_category.id) ? 'active' }} {{ 'menu-' ~ sub_category.handle }}">

														{% if sub_category.children %}
															<a href="{{ '#sub_category_' ~ sub_category.id }}" data-href="{{ sub_category.url }}" data-toggle="collapse" target="{{ '#sub_category_' ~ sub_category.id }}">{{ sub_category.title }} {{ icons('angle-down') }}</a>

															<ul id="sub_category_{{ sub_category.id }}" class="collapse sub-subcategories {{ (category.parent == sub_category.id or category.id == sub_category.id) ? 'in' }}">
																{% for children in sub_category.children %}
																	<li class="{{ (category.id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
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
											<a data-total-products="{{ products_category.total_products }}" href="{{ products_category.url }}">{{ products_category.title }}</a>
										{% endif %}
									</li>
								{% endfor %}
							</ul>

						</div>

						{% if store.theme_options.show_search %}
							<form class="navbar-search pull-right {{ show_search_suggestions }}" action="{{ site_url('search') }}">
								{{ icons('search') }}
								<input type="text" value="{{ search ? search.query }}" class="search-query span2" placeholder="{{ 'lang.storefront.layout.header.search'|t }}" name="q">
								<button type="submit" class="sr-only">{{ 'lang.storefront.layout.header.search'|t }}</button>
							</form>
						{% endif %}

						{% if apps.google_translate %}
							{{ generic_macros.google_translate(apps.google_translate, 'visible-desktop') }}
						{% endif %}
					</div>

					{% if apps.google_translate %}
						{{ generic_macros.google_translate(apps.google_translate, 'hidden-desktop') }}
					{% endif %}

				</div>
			</div>

		</nav>

		{{ generic_macros.gallery() }}

		{% block content %}{% endblock %}

		{% set reviews = reviews("order:random product:#{product.id} limit:6") %}

		{% if apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
			{{ generic_macros.reviews_block(reviews) }}
		{% endif %}
	</div>

	<footer>
		<div class="{{ layout_container }}">
			<div class="blocks">
				<div class="row-fluid">

					{% if apps.facebook_page %}
					<div class="span3 hidden-phone">
						<h2>{{ 'lang.storefront.layout.social.facebook'|t }}</h2>
						<div class="fb-page" data-href="{{ apps.facebook_page.facebook_url }}" data-small-header="false" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true"><blockquote cite="{{ apps.facebook_page.facebook_url }}" class="fb-xfbml-parse-ignore"><a href="{{ apps.facebook_page.facebook_url }}">{{ 'lang.storefront.layout.social.facebook'|t }}</a></blockquote></div>
					</div>
					{% endif %}

					{% if apps.newsletter %}
						<div class="span3 newsletter">
							<h2>{{ 'lang.storefront.form.newsletter.label'|t }}</h2>

							<p>Inscreva-se na nossa newsletter para receber todas as novidades no seu e-mail.</p>
							<br>
							<input name="nome_newsletter" type="text" placeholder="{{ 'lang.storefront.form.name.label'|t }}" class="input-block-level" required="">
							<input name="email_newsletter" type="email" placeholder="{{ 'lang.storefront.form.email.label'|t }}" class="input-block-level" required="">
							<button class="btn btn-primary {{ store.theme_options.button_primary_shadow }} submit-newsletter" type="button">{{ 'lang.storefront.form.newsletter.button'|t }}</button>
						</div>
					{% endif %}

					{% if store.navigation.secondary %}
						<div class="span3">
							<h2>{{ 'lang.storefront.layout.footer.pages.title'|t }}</h2>
							{% for secondary_navigation in store.navigation.secondary %}
								<p class="menu-{{ secondary_navigation.menu_text|slug }}"><a href="{{ secondary_navigation.menu_url }}" {{ secondary_navigation.target_blank ? 'target="_blank"' }}>{{ secondary_navigation.menu_text|e('html') }}</a></p>
							{% endfor %}
						</div>
					{% endif %}

					<div class="span3">
						<h2>{{ 'lang.storefront.contacts.title'|t }}</h2>

						{% if store.show_email %}
							<p><strong>{{ 'lang.storefront.form.email.label'|t }}</strong><br>
								{{ safe_mailto(store.email) }}</p>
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

				<div class="row-fluid">
					<div class="span6 copyright">
						&copy; <strong>{{ store.name }}</strong> {{ "now"|date("Y") }}. {{ 'lang.storefront.layout.footer.copyright'|t }}.
						<span class="footer-nav">
							<br><br>
							{% for primary_navigation in store.navigation.primary %}
								<a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a>{{ not loop.last ? ' &nbsp; | &nbsp; ' }}
							{% endfor %}
						</span>
					</div>

					{% if store.footer_info %}
						<div class="span6 footer-info copyright">
							{{ store.footer_info|nl2br }}
						</div>
					{% endif %}
				</div>

				<div class="row-fluid">
					<div class="copyright footer-icons text-center">
						<div class="payment-logos">
							{% for payment in store.payments %}
								{% if payment.active and payment.image %}
									<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ payment.image }}" alt="{{ payment.title }}" title="{{ payment.title }}" class="lazy">
								{% endif %}
							{% endfor %}
						</div>

						{% if store.theme_options.footer_images %}
							<div class="footer-images margin-top">
								{% for footer_image in store.theme_options.footer_images %}
									{{ footer_image.link ? '<a href="' ~ footer_image.link ~ '" target="_blank">' : '' }}
									<img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ footer_image.image.full }}" alt="{{ footer_image.title }}" title="{{ footer_image.title }}">
									{{ footer_image.link ? '</a>' : '' }}
								{% endfor %}
							</div>
						{% endif %}
					</div>

					<div class="copyright footer-icons text-center">
						<div class="social-networks">
							{% if store.facebook %}
								<a target="_blank" href="{{ store.facebook }}" class="facebook" title="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a>
							{% endif %}

							{% if store.twitter %}
								<a target="_blank" href="{{ store.twitter }}" class="twitter" title="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a>
							{% endif %}

							{% if store.instagram %}
								<a target="_blank" href="{{ store.instagram }}" class="instagram" title="{{ 'lang.storefront.layout.social.instagram'|t }}">{{ icons('instagram') }}</a>
							{% endif %}

							{% if store.pinterest %}
								<a target="_blank" href="{{ store.pinterest }}" class="pinterest" title="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a>
							{% endif %}

							{% if store.youtube %}
								<a target="_blank" href="{{ store.youtube }}" class="youtube" title="{{ 'lang.storefront.layout.social.youtube'|t }}">{{ icons('youtube') }}</a>
							{% endif %}

							{% if store.linkedin %}
								<a target="_blank" href="{{ store.linkedin }}" class="linkedin" title="{{ 'lang.storefront.layout.social.linkedin'|t }}">{{ icons('linkedin-square') }}</a>
							{% endif %}

							{% if store.tiktok %}
								<a target="_blank" href="{{ store.tiktok }}" class="tiktok" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok') }}</a>
							{% endif %}

							<a href="{{ site_url('rss') }}" class="rss" title="{{ 'lang.storefront.layout.social.rss'|t }}">{{ icons('rss') }}</a>
						</div>
					</div>

				</div>

				{% if store.is_ssl %}
					<div class="text-center" style="margin-top:30px;"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ assets_url('templates/assets/common/icons/secure-site-ssl.png') }}" alt="Site Seguro" title="Site Seguro" style="height: 30px;" class="lazy"></div>
				{% endif %}

				{% if store.show_branding %}
					<div class="powered-by margin-top-lg">
						{% set shopkit_logo = store.dark_mode ? 'white.png' : 'black.png' %}
						{{ 'lang.storefront.layout.footer.poweredby'|t }}<br><a href="https://shopk.it/?utm_source={{ store.username }}&amp;utm_medium=referral&amp;utm_campaign=Shopkit-Stores-Branding" title="Powered by Shopkit e-commerce" target="_blank" rel="nofollow"><img src="{{ assets_url('assets/frontend/img/logo-shopkit-' ~ shopkit_logo) }}" alt="Powered by Shopkit e-commerce" title="Powered by Shopkit e-commerce" style="height:25px;" height="25" width="105"></a>
					</div>
				{% endif %}
			</div>
		</div>
	</footer>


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

	<script>
		{% if store.custom_js %}
			{{ store.custom_js }}
		{% endif %}
	</script>

	<script src="{{ store.assets.plugins }}"></script>
	<script src="{{ store.assets.scripts }}"></script>

	{{ footer_content }}

</body>
</html>

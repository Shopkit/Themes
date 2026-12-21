{#
Template Name: Parallax
Author: Shopkit
Version: 4.0
#}

{% import 'macros.tpl' as generic_macros %}

{# Vars #}
{% set store_name = store.name|e_attr  %}
{% set products_per_page_home = store.products_per_page_home ?: 4 %}
{% set products_per_row = store.theme_options.products_per_row is not null ? store.theme_options.products_per_row : '4' %}
{% set products_per_page_catalog = store.products_per_page_catalog ?: 18 %}
{% set categories_per_page = store.categories_per_page ?: 18 %}
{% set categories_per_row = store.theme_options.categories_per_row ?: 4 %}
{% set mobile_categories_per_row = store.theme_options.mobile_categories_per_row ?: 1 %}
{% set brands_per_row = store.theme_options.brands_per_row ?: 6 %}
{% set mobile_brands_per_row = store.theme_options.mobile_brands_per_row ?: 2 %}
{% set brands_per_page = store.brands_per_page ?: 36 %}
{% set layout_container = store.theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container' %}
{% set show_product_background = store.theme_options.show_product_background == 'show' ? 'show' : 'hidden' %}
{% set mobile_products_per_row = store.theme_options.mobile_products_per_row == '2' ? '6' : '12' %}
{% set show_search_suggestions = store.theme_options.show_search_suggestions == 'block' ? '' : 'remove-typeahead' %}
{% set show_animation_effect = store.theme_options.show_animation_effect == 'show' ? 'fade-effect' : '' %}

<!DOCTYPE html>
<!--[if lt IE 7]>      <html class="no-js lt-ie9 lt-ie8 lt-ie7"> <![endif]-->
<!--[if IE 7]>         <html class="no-js lt-ie9 lt-ie8"> <![endif]-->
<!--[if IE 8]>         <html class="no-js lt-ie9"> <![endif]-->
<!--[if IE 9]>         <html class="no-js ie9"> <![endif]-->
<!--[if gt IE 9]><!--> <html class="no-js" lang="{{ store.storefront_language }}"> <!--<![endif]-->
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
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

		<link href="{{ site_url('rss') }}" rel="alternate" type="application/rss+xml" title="{{ store.name|e_attr }}">

		<link rel="preconnect" href="https://fonts.googleapis.com">
		<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
		<link href="{{ fonts }}" rel="stylesheet">

		{{ icon_library }}
		<link id="theme-css" href="{{ store.assets.css }}" rel="stylesheet">

		{% if store.custom_css %}
			<style>{{ store.custom_css }}</style>
		{% endif %}

		<script src="{{ assets_url('assets/common/vendor/modernizr/2.7.1/modernizr.min.js') }}"></script>
		<script src="{{ assets_url('assets/common/vendor/jquery/1.11.2/jquery.min.js') }}"></script>

		{{ head_content }}

	</head>

	<body class="{{ css_class }} {{ store.theme_options.modal_mask_blur != '0' ? 'modal-backdrop-blur' }} {{ store.theme_options.icon_library }} {{ show_animation_effect }}">

		<div class="site-wrapper">

			<nav class="mobile-site-nav well-default">

				{% if store.theme_options.show_search %}
					{{ form_open(site_url('search'), { 'method' : 'get', 'class' : 'form-search', 'role' : 'search' }) }}
						<div class="form-group pull-left {{ show_search_suggestions }}">
							<span>{{ icons('search') }}</span>
							<input type="search" value="{{ search ? search.query }}" class="form-control" placeholder="{{ 'lang.storefront.layout.header.search'|t }}" name="q">
						</div>
						{% if apps.google_translate %}
							{{ generic_macros.google_translate(apps.google_translate, 'hidden-desktop') }}
						{% endif %}
						<button type="submit" class="btn btn-default {{ store.theme_options.button_default_shadow }}">Submit</button>
					{{ form_close() }}
				{% endif %}

				{% if user.is_logged_in %}
					<h4 class="word-break">{{ 'lang.storefront.layout.greetings'|t }} {{ user.name|first_word }}</h4>
					<ul>
						<li class="{{ current_page == 'account' ? 'active' }}"><a href="{{ site_url('account')}}">{{ 'lang.storefront.account.my_account'|t }}</a></li>
						<li class="{{ current_page == 'account-orders' ? 'active' }}"><a href="{{ site_url('account/orders')}}">{{ 'lang.storefront.layout.orders.title'|t }}</a></li>
						<li class="{{ current_page == 'account-profile' ? 'active' }}"><a href="{{ site_url('account/profile')}}">{{ 'lang.storefront.layout.client.title'|t }}</a></li>
						<li class="{{ current_page == 'account-wishlist' ? 'active' }}"><a href="{{ site_url('account/wishlist')}}">{{ 'lang.storefront.layout.wishlist.title'|t }}</a></li>
						{% if store.settings.rewards.active %}<li class="{{ current_page == 'account-rewards' ? 'active' }}"><a href="{{ site_url('account/rewards')}}">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }} ({{ user.rewards }})</a></li>{% endif %}
						<li><a href="{{ site_url('account/logout')}}">{{ 'lang.storefront.layout.logout.title'|t }}</a></li>
					</ul>
				{% endif %}

				<h4>{{ 'lang.storefront.layout.menu.title'|t }}</h4>

				<ul>
					{% for primary_navigation in store.navigation.primary %}
						<li class="menu-{{ primary_navigation.menu_text|slug }}"><a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a></li>
					{% endfor %}
				</ul>

				<h4>{{ 'lang.storefront.layout.categories.title'|t }}</h4>

				<ul class="unstyled">
					{% for catalog_menu in store.navigation.catalogs_menus %}
						<li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
							<a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
						</li>
					{% endfor %}

					{% for products_category in categories %}
						<li class="{{ (category.id == products_category.id) ? 'active' }} {{ 'menu-' ~ products_category.handle }}">

							{% if products_category.children %}
								<a href="#category_{{ products_category.id }}" data-href="{{ products_category.url }}" data-toggle="collapse" target="#category_{{ products_category.id }}">{{ products_category.title }} &nbsp; {{ icons('angle-down') }}</a>

								<ul id="category_{{ products_category.id }}" class="collapse {{ (category.parent == products_category.id or category.id == products_category.id) ? 'in' }}">

									{% for sub_category in products_category.children %}
										<li class="{{ (category.id == sub_category.id) ? 'active' }} {{ 'menu-' ~ sub_category.handle }}">

											{% if sub_category.children %}
												<a data-toggle="collapse" target="{{ '#sub_category_' ~ sub_category.id }}" href="{{ '#sub_category_' ~ sub_category.id }}" data-href="{{ sub_category.url }}">{{ sub_category.title }} &nbsp; {{ icons('angle-down') }}</a>

												<ul id="{{ 'sub_category_' ~ sub_category.id }}" class="dropdown-submenu collapse {{ (category.parent == sub_category.id or category.id == sub_category.id) ? 'in' }}">
													{% for children in sub_category.children %}
														<li class="{{ (category.id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
															<a href="{{ children.url }}">{{ children.title }} <span class="total-products text-muted">({{ children.total_products }})</span></a>
														</li>
													{% endfor %}
												</ul>
											{% else %}
												<a href="{{ sub_category.url }}">{{ sub_category.title }} <span class="total-products text-muted">({{ sub_category.total_products }})</span></a>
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

			</nav>

			<nav class="cart-nav well-featured">

				<h4>
					{{ 'lang.storefront.cart.title'|t }}
					<a href="{{ site_url('cart') }}" class="btn-close-cart-nav">&times;</a>
				</h4>

				{% if cart.items %}
					<ul class="cart-items">

						{% for item in cart.items %}
							<li data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
								<div class="image">
									<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy">
								</div>
								<div class="item">
									<h5><a href="{{ item.product_url }}">{{ item.title }}</a></h5>
									{% if item.extras %}
										<div class="items-extra-wrapper">
											{% set item_extra_tip = '' %}
											{% for key, extra in item.extras %}
												{% set item_extra_tip = item_extra_tip ~ extra.title ~': '~ extra.value ~ (loop.last ? '' : '</br>') %}
											{% endfor %}
											<span href="#item-extra-{{ item.item_id }}" class="inline-block small text-default" data-toggle="tooltip" title="{{ item_extra_tip }}" data-html="true">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span></span>
										</div>
									{% endif %}
									<span class="price">{{ item.price | money_with_sign }}</span>
									<p class="qty">{{ 'lang.storefront.layout.product.quantity'|t }}: {{ item.qty }}</p>
								</div>
								<div class="actions">
									<a class="btn btn-default {{ store.theme_options.button_default_shadow }} btn-xs" href="{{ item.remove_link }}">{{ icons('trash') }}</a>
								</div>
							</li>
						{% endfor %}

					</ul>

					<p class="text-center h4 bold">{{ 'lang.storefront.layout.subtotal.title'|t }}</p>
					<p class="price h1 text-center">{{ cart.subtotal | money_with_sign }}</p>
					<br>
					<p class="text-center margin-bottom cart-buttons">
						<a href="{{ site_url('cart/data') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} btn-lg margin-bottom">{{ icons('share') }} {{ 'lang.storefront.layout.button.checkout'|t }}</a>
						<a href="{{ site_url('cart') }}" class="btn-view-cart small text-muted text-uppercase">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
					</p>

				{% else %}
					<span class="no-products h1">{{ 'lang.storefront.cart.no_products'|t }}</span>
				{% endif %}

			</nav>

			<header class="site-nav {{ store.theme_options.header_position }} {% if current_page != 'home' or (current_page == 'home' and store.theme_options.header_position != 'fixed-header') or (current_page == 'home' and (store.theme_options.header_position == 'fixed-header') and ('all' not in store.theme_options.gallery_location and 'home' not in store.theme_options.gallery_location)) %} with-background {% endif %}">

				<div class="site-nav-wrapper" data-animation="fadeInDown" data-delay="0.25">

					<nav class="main-nav affected-by-mobile-nav">

						<div class="{{ layout_container }}">

							<div class="main-nav-inner">

								{% if store.logo %}
									<a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store.name|e_attr }}" title="{{ store.name|e_attr }}"></a>
								{% else %}
									<h1 class="logo"><a href="{{ site_url() }}">{{ store.name }}</a></h1>
								{% endif %}

								<ul>
									{% for primary_navigation in store.navigation.primary %}
										<li class="menu-{{ primary_navigation.menu_text|slug }}"><a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a></li>
									{% endfor %}
								</ul>
								{% if store.settings.cart.users_registration != 'disabled' %}
									{% if user.is_logged_in %}
										<a href="{{ site_url('account') }}" class="link-account text-truncate">{{ icons('user') }}<span class="visible-lg-inline"> {{ 'lang.storefront.layout.greetings'|t }} {{ user.name|first_word }}</span></a>
									{% else %}
										<a href="{{ site_url('signin') }}" class="link-signin">{{ icons('sign-in') }}<span class="visible-lg-inline"> {{ 'lang.storefront.login.signin.title'|t }}</span></a>
									{% endif %}
								{% endif %}
								<a href="{{ site_url('cart') }}" class="btn-cart">
									{{ icons('shopping-cart') }}<span class="cart-subtotal"> {{ cart.subtotal | money_with_sign }}</span>
									{% if cart.item_count > 0 %}<span class="cart-total-items">{{ cart.item_count }}</span>{% endif %}
								</a>

								<a href="#" class="btn-mobile-nav">{{ icons('bars', 'fa-lg') }}</a>

							</div>

							<span class="bottom-line clearfix"></span>

						</div>
					</nav>

					<nav class="secondary-nav affected-by-mobile-nav visible">
						<div class="secondary-nav-inner trigger-priority-nav {% if current_page == 'home' and store.theme_options.header_position == 'fixed-header' %} collapse {% endif %}">
							<div class="{{ layout_container }}">
								<ul class="list-reset">
									{% for catalog_menu in store.navigation.catalogs_menus %}
										<li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
											<a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
										</li>
									{% endfor %}

									{% for products_category in categories %}
										<li class="menu-{{ products_category.handle }} {{ (category.id == products_category.id) ? 'active' }} {{ products_category.children ? 'dropdown' }}">

											{% if products_category.children %}
												<a class="dropdown-toggle" data-toggle="dropdown" href="{{ products_category.url }}" data-href="{{ products_category.url }}">
													{{ products_category.title }} <span class="caret"></span>
												</a>
												<ul class="dropdown-menu well-featured {{ store.theme_options.well_featured_shadow }}" role="menu">
													{% for sub_category in products_category.children %}
														<li class="{{ sub_category.children ? 'subdropdown' }} {{ 'menu-' ~ sub_category.handle }} {{ (category.id == sub_category.id) ? 'active' }}">

															{% if sub_category.children %}
																<a class="dropdown-toggle" data-toggle="dropdown" href="#" data-href="{{ sub_category.url }}">{{ sub_category.title }} <span class="caret"></span></a>

																<ul id="secondary_sub_category_{{ sub_category.id }}" class="dropdown-submenu" role="menu">
																	{% for children in sub_category.children %}
																		<li class="{{ 'menu-' ~ children.handle }} {{ (category.id == children.id) ? 'active' }}">
																			<a href="{{ children.url }}">{{ children.title }} <span class="total-products text-muted">({{ children.total_products }})</span></a>
																		</li>
																	{% endfor %}
																</ul>
															{% else %}
																<a href="{{ sub_category.url }}">{{ sub_category.title }} <span class="total-products text-muted">({{ sub_category.total_products }})</span></a>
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

								{% if store.theme_options.show_search %}
									<div class="search-form">
										{{ form_open(site_url('search'), { 'method' : 'get', 'class' : 'form-search', 'role' : 'search' }) }}
											<div class="form-group {{ show_search_suggestions }}">
												<button type="submit" class="btn btn-default">{{ icons('search') }}</button>
												<input type="search" value="{{ search ? search.query }}" name="q" class="form-control" id="search" placeholder="{{ 'lang.storefront.layout.header.search'|t }}">
											</div>
										{{ form_close() }}
									</div>
								{% endif %}

								{% if apps.google_translate %}
									{{ generic_macros.google_translate(apps.google_translate, '') }}
								{% endif %}

							</div>
						</div>
					</nav>
				</div>

			</header>

			{{ generic_macros.gallery() }}

			{% block content %}{% endblock %}

			<div class="affected-by-mobile-nav">
				{% set reviews = reviews("order:random product:#{product.id} limit:6") %}

				{% if apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
					{{ generic_macros.reviews_block(reviews) }}
				{% endif %}

				{% if store.navigation.secondary %}
					<section class="block block-bg-dark text-center block-pages">
						<div class="{{ layout_container }}">
							<div data-animation="fadeInUp" data-delay="0">
								{% for secondary_navigation in store.navigation.secondary %}
									<a href="{{ secondary_navigation.menu_url }}" class="menu-{{ secondary_navigation.menu_text|slug }}" {{ secondary_navigation.target_blank ? 'target="_blank"' }}>{{ secondary_navigation.menu_text|e('html') }}</a>{{ not loop.last ? ' &nbsp; | &nbsp; ' }}
								{% endfor %}
							</div>
						</div>
					</section>
				{% endif %}

				<footer class="text-center">
					<div class="{{ layout_container }}">
						<div class="payment-logos">
							{% for payment in store.payments %}
								{% if payment.active and payment.image %}
									<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ payment.image }}" alt="{{ payment.title }}" title="{{ payment.title }}" class="lazy">
								{% endif %}
							{% endfor %}
						</div>

						{% if store.theme_options.footer_images %}
							<div class="footer-images">
								{% for footer_image in store.theme_options.footer_images %}
									{{ footer_image.link ? '<a href="' ~ footer_image.link ~ '" target="_blank">' : '' }}
									<img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ footer_image.image.full }}" alt="{{ footer_image.title }}" title="{{ footer_image.title }}" class="lazy">
									{{ footer_image.link ? '</a>' : '' }}
								{% endfor %}
							</div>
                        {% endif %}

						{% if store.is_ssl %}
							<div class="text-center" style="margin-bottom:30px;"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ assets_url('templates/assets/common/icons/secure-site-ssl.png') }}" alt="Site Seguro" title="Site Seguro" style="height: 35px;" class="lazy"></div>
						{% endif %}

						<p class="copyright">&copy; {{ store.name }} {{ "now"|date("Y") }}. {{ 'lang.storefront.layout.footer.copyright'|t }}.</p>

						{% if store.footer_info %}
							<p class="footer-info">{{ store.footer_info|nl2br }}</p>
						{% endif %}

						<div class="social-networks">
							{% if store.facebook %}
								<a href="{{ store.facebook }}" target="_blank" title="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f', 'fa-2x') }}</a>
							{% endif %}

							{% if store.twitter %}
								<a href="{{ store.twitter }}" target="_blank" title="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter', 'fa-2x') }}</a>
							{% endif %}

							{% if store.instagram %}
								<a href="{{ store.instagram }}" target="_blank" title="{{ 'lang.storefront.layout.social.instagram'|t }}">{{ icons('instagram', 'fa-2x') }}</a>
							{% endif %}

							{% if store.pinterest %}
								<a href="{{ store.pinterest }}" target="_blank" title="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest', 'fa-2x') }}</a>
							{% endif %}

							{% if store.youtube %}
								<a href="{{ store.youtube }}" target="_blank" title="{{ 'lang.storefront.layout.social.youtube'|t }}">{{ icons('youtube', 'fa-2x') }}</a>
							{% endif %}

							{% if store.linkedin %}
								<a href="{{ store.linkedin }}" target="_blank" title="{{ 'lang.storefront.layout.social.linkedin'|t }}">{{ icons('linkedin-square', 'fa-2x') }}</a>
							{% endif %}

							{% if store.tiktok %}
								<a href="{{ store.tiktok }}" target="_blank" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok', 'fa-2x') }}</a>
							{% endif %}

							<a href="{{ site_url('rss') }}" target="_blank" title="{{ 'lang.storefront.layout.social.rss'|t }}">{{ icons('rss', 'fa-2x') }}</a>
						</div>

					</div>

					{% if store.show_branding %}
						<div class="powered-by margin-top-lg">
                            {% set shopkit_logo = store.dark_mode ? 'white.png' : 'black.png' %}
                            {{ 'lang.storefront.layout.footer.poweredby'|t }}<br><a href="https://shopk.it/?utm_source={{ store.username }}&amp;utm_medium=referral&amp;utm_campaign=Shopkit-Stores-Branding" title="Powered by Shopkit e-commerce" target="_blank" rel="nofollow"><img src="{{ assets_url('assets/frontend/img/logo-shopkit-' ~ shopkit_logo) }}" alt="Powered by Shopkit e-commerce" title="Powered by Shopkit e-commerce" style="height:25px;" height="25" width="105"></a>
                        </div>
					{% endif %}
				</footer>
			</div>

		</div>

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
							<div class="banner-wrapper {{ popup.type == 'banner' ? 'size-' ~ popup.style : '' }}"  style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}">
								<button type="button" class="close" data-index="{{ popup.id }}" data-unique_id="{{ popup.unique_id }}" aria-label="Close" style="background-color:{{ popup.background_color }};color:{{ popup.text_color }}"><span aria-hidden="true">&times;</span></button>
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
			<div class="modal fade" id="wishlist-modal" tabindex="-1" role="dialog" aria-labelledby="wishlist-modalLabel" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog" role="document">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.layout.wishlist.title'|t }}</h4>
						</div>
						<div class="modal-body">
							{% if events.wishlist.added %}
								<h5>{{ 'lang.storefront.layout.events.wishlist.added'|t }}</h5>
							{% elseif events.wishlist.removed %}
								<h5>{{ 'lang.storefront.layout.events.wishlist.removed'|t }}</h5>
							{% endif %}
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

		{% if events.cart.added or events.cart.updated or events.cart.deleted or events.cart.session_updated %}

			{% if events.cart.added %}
				<div class="notification">
					{{ 'lang.storefront.layout.events.cart.added'|t }}.
				</div>
			{% endif %}

			{% if events.cart.updated or events.cart.session_updated %}
				<div class="notification">
					{{ 'lang.storefront.layout.events.cart.updated'|t }}
				</div>
			{% endif %}

			{% if events.cart.deleted %}
				<div class="notification">
					{{ 'lang.storefront.layout.events.cart.deleted'|t }}.
				</div>
			{% endif %}

			<script>
				$(function() {
					toggle_side_cart();
				});
			</script>

		{% endif %}

		{% if events.cart.error %}
			<div class="notification">
				{{ 'lang.storefront.layout.events.cart.error'|t }}.
			</div>
		{% endif %}

		{% if events.cart.stock_qty or events.cart.stock_sold_single or events.cart.no_stock or events.cart.min_quantity or events.cart.max_quantity or events.cart.session_updated_items or events.cart.session_not_updated_items %}
			<div class="modal fade" id="cart-modal" tabindex="-1" role="dialog" aria-labelledby="cart-modal" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							{% if events.cart.session_updated_items or events.cart.session_not_updated_items %}
								<h4 class="modal-title">{{ 'lang.storefront.cart.title'|t }} actualizado</h4>
							{% else %}
								<h4 class="modal-title">{{ 'lang.storefront.cart.title'|t }}</h4>
							{% endif %}
						</div>
						<div class="modal-body">
							{% if events.cart.stock_qty %}
								<h5>{{ 'lang.storefront.layout.events.cart.not_enough_stock'|t }}</h5>
							{% endif %}

							{% if events.cart.stock_sold_single %}
								<h5>{{ 'lang.storefront.layout.events.cart.stock_sold_single'|t }} <strong>{{ events.cart.stock_sold_single }}</strong></h5>
							{% endif %}

							{% if events.cart.no_stock %}
								<h5>{{ 'lang.storefront.layout.events.cart.products_without_stock'|t }}</h5>
							{% endif %}

							{% if events.cart.min_quantity %}
								<h5><strong>{{ events.cart.min_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.min_quantity'|t|format(events.cart.min_quantity_value) }}</h5>
							{% endif %}

							{% if events.cart.max_quantity %}
								<h5><strong>{{ events.cart.max_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.max_quantity'|t|format(events.cart.max_quantity_value) }}</h5>
							{% endif %}

							{% if events.cart.session_updated_items %}
								<h4>{{ 'lang.storefront.layout.events.cart.updated_items'|t }}</h4>
								<ul>
									{% for product in events.cart.session_updated_items %}
										<li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
									{% endfor %}
								</ul>
							{% endif %}

							{% if events.cart.session_not_updated_items %}
								<h4>{{ 'lang.storefront.layout.events.cart.not_updated_items'|t }}</h4>
								<ul>
									{% for product in events.cart.session_not_updated_items %}
										<li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
									{% endfor %}
								</ul>
							{% endif %}
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>

			<script>
				$(function() {
					$('#cart-modal').modal('show');
				});
			</script>
		{% endif %}

		{% if events.unsubscribe %}
			<div class="modal fade" id="unsubscribe-modal" tabindex="-1" role="dialog" aria-labelledby="unsubscribe-modalLabel" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.layout.events.unsubscribe_title'|t }}</h4>
						</div>
						<div class="modal-body">
							<div class="text-center">
								{{ icons('envelope', 'fa-3x') }}

								<h5>{{ 'lang.storefront.layout.events.unsubscribe_text'|t }}</h5>
							</div>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>
			<script>
				$(function() {
					$('#unsubscribe-modal').modal('show');
				});
			</script>
		{% endif %}

		{% if events.payment_status %}
			<div class="modal fade" id="payment-modal" tabindex="-1" role="dialog" aria-labelledby="payment-modal" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.order.payment.title'|t }}</h4>
						</div>
						<div class="modal-body">
							<div class="text-center">
								{% if events.payment_status.success is same as (true) %}
									{{ icons('check', 'fa-3x text-success') }}
								{% elseif events.payment_status.success is same as (false) %}
									{{ icons('times', 'fa-3x') }}
								{% else %}
									{{ icons('check', 'fa-3x') }}
								{% endif %}

								<h5>{{ events.payment_status.message }}</h5>
							</div>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>

			<script>
				$(function() {
					$('#payment-modal').modal('show');
				});
			</script>
		{% endif %}

		{% if events.contact_form_success or events.contact_form_errors %}
			<div class="modal fade" id="contact-form-modal" tabindex="-1" role="dialog" aria-labelledby="contact-form-modal" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.contact.contact_form.title'|t }}</h4>
						</div>
						<div class="modal-body">
							{% if events.contact_form_success %}
								<h5>{{ 'lang.storefront.layout.events.contact_form_success.title'|t }} {{ 'lang.storefront.layout.events.contact_form_success.text'|t }}</h5>
							{% endif %}

							{% if events.contact_form_errors %}
								<h5>{{ 'lang.storefront.layout.events.contact_form_error'|t }}</h5>
								<p>{{ events.contact_form_errors }}</p>
							{% endif %}
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>

			<script>
				$(function() {
					$('#contact-form-modal').modal('show');
				});
			</script>
		{% endif %}

		{% if events.return_form_success %}
			<div class="modal fade" id="return-events-modal" tabindex="-1" role="dialog" aria-labelledby="return-events-modal" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.account.orders.order_detail.return.title'|t }}</h4>
						</div>
						<div class="modal-body">
							{% if events.return_form_success %}
								<h5>{{ 'lang.storefront.layout.events.return_form_success.title'|t }}</h5>
								<p>{{ 'lang.storefront.layout.events.return_form_success.text'|t }}</p>
							{% endif %}
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>

			<script>
				$(function() {
					$('#return-events-modal').modal('show');
				});
			</script>
		{% endif %}

		{% if events.return_cancel_success or events.return_cancel_errors %}
			<div class="modal fade" id="return-form-errors-modal" tabindex="-1" role="dialog" aria-labelledby="return-form-errors-modal" aria-hidden="true" aria-modal="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
							<h4 class="modal-title">{{ 'lang.storefront.account.orders.order_detail.return.title'|t }}</h4>
						</div>
						<div class="modal-body">
							{% if events.return_cancel_success  %}
								<h5>{{ 'lang.storefront.layout.events.return_cancel_success'|t }}</h5>
							{% endif %}

							{% if events.return_cancel_errors %}
								<h5>{{ 'lang.storefront.layout.events.return_cancel_errors'|t }}</h5>
							{% endif %}
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
						</div>
					</div>
				</div>
			</div>

			<script>
				$(function() {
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
							<h3 class="modal-title user-geolocation-modal-choose-country-region h4">{{ 'lang.storefront.layout.modals.geolocation.choose_country'|t }}</h3>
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
							<button type="submit" class="btn btn-gray user-geolocation-modal-change-country-region">{{ 'lang.storefront.layout.modals.geolocation.button.change_country'|t }}</button>
						</div>
					{{ form_close() }}
				</div>
			</div>
		</div>

		{# //End Events #}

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

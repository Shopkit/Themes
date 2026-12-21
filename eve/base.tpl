{#
Template Name: Eve
Author: Shopkit
Version: 4.0
#}

{% import 'macros.tpl' as generic_macros %}

{# Vars #}
{% set products_per_page_home = store.products_per_page_home ?: 3 %}
{% set products_per_page_catalog = store.products_per_page_catalog ?: 12 %}
{% set categories_per_page = store.categories_per_page ?: 12 %}
{% set categories_per_row = store.theme_options.categories_per_row ?: 4 %}
{% set mobile_categories_per_row = store.theme_options.mobile_categories_per_row ?: 1 %}
{% set brands_per_page = store.brands_per_page ?: 24 %}
{% set brands_per_row = store.theme_options.brands_per_row ?: 6 %}
{% set mobile_brands_per_row = store.theme_options.mobile_brands_per_row ?: 2 %}
{% set store_name = store.name|e_attr  %}
{% set layout_container = store.theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container' %}
{% set mobile_products_per_row = store.theme_options.mobile_products_per_row == '2' ? '6' : '12' %}
{% set products_per_row = current_page == 'home' ? (store.theme_options.home_products_per_row is not null ? store.theme_options.home_products_per_row : '4') : (store.theme_options.products_per_row is not null ? store.theme_options.products_per_row : '4') %}
{% set posts_per_page = store.theme_options.posts_per_page ?: 3 %}
{% set posts_per_row = store.theme_options.posts_per_row ?: 1 %}
{% set show_search_suggestions = store.theme_options.show_search_suggestions == 'block' ? '' : 'remove-typeahead' %}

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
        <meta name="theme-color" content="{{ store.basecolor }}">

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

    <body class="{{ css_class }} {{ store.logo ? 'has-img-logo' : 'no-img-logo' }} {{ store.theme_options.modal_mask_blur != '0' ? 'modal-backdrop-blur' }} {{ store.theme_options.icon_library }}">

        {% if store.theme_options.show_search %}
            <div class="search-box">
                <div class="table">
                    <div class="inner {{ show_search_suggestions }}">
                        {{ form_open(site_url('search'), { 'method' : 'get', 'role' : 'search' }) }}
                            <input type="search" name="q" id=""search value="{{ search ? search.query }}" class="form-control input-sm" placeholder="{{ 'lang.storefront.layout.header.search'|t }}">
                            <div class="search-btn search-close">
                                <span></span>
                                <span></span>
                            </div>
                        {{ form_close() }}
                    </div>
                </div>
            </div>
        {% endif %}

        <div class="collapse navbar-collapse cbp-spmenu cbp-spmenu-vertical cbp-spmenu-right well-featured {{ store.theme_options.well_featured_shadow }}" id="cart">

            <h4 class="title">
                {{ 'lang.storefront.cart.title'|t }}
                <a href="#" class="btn-close-cart-nav toggle-menu">{{ icons('times-circle') }}</a>
            </h4>

            {% if cart.items %}
                <table class="cart-table">
                    <tbody>
                        {% for item in cart.items %}
                            <tr data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                <td><a href="{{ item.product_url }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy"></a></td>
                                <td>
                                    <h5 class="product-name"><a href="{{ item.product_url }}">{{ item.title }}</a></h5>
                                    <span class="product-price"><strong>{{ item.qty }}</strong>x <span class="price">{{ item.price | money_with_sign }}</span></span>

                                    {% if item.extras %}
                                        <div class="items-extra-wrapper">
                                            {% set item_extra_tip = '' %}
                                            {% for key, extra in item.extras %}
                                                {% set item_extra_tip = item_extra_tip ~ extra.title ~': '~ extra.value ~ (loop.last ? '' : '</br>') %}
                                            {% endfor %}
                                            <span href="#item-extra-{{ item.item_id }}" class="margin-top-xxs inline-block small" data-toggle="tooltip" title="{{ item_extra_tip }}" data-html="true">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span></span>
                                        </div>
                                    {% endif %}
                                </td>
                                <td><a href="{{ item.remove_link }}">{{ icons('trash') }}</a></td>
                            </tr>
                        {% endfor %}
                    </tbody>
                    <tr>
                        <td colspan="3" class="cart-total">
                            <p class="h3 bold">{{ 'lang.storefront.layout.subtotal.title'|t }}</p>
                            <p class="price h3">{{ cart.subtotal | money_with_sign }}</p>
                            <div class="cart-buttons">
                                <a href="{{ site_url('cart') }}" class="cart-btn button btn-primary {{ store.theme_options.button_primary_shadow }} margin-bottom-sm">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
                                <a href="{{ site_url('cart/data') }}" class="cart-btn button btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }}</a>
                            </div>
                        </td>
                    </tr>
                </table>
            {% else %}
                <div class="no-products text-muted text-center">{{ 'lang.storefront.cart.no_products'|t }}</div>
            {% endif %}

            <div class="payment-logos">
                {% for payment in store.payments %}
                    {% if payment.active and payment.image %}
                        <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ payment.image }}" alt="{{ payment.title }}" title="{{ payment.title }}" class="lazy">
                    {% endif %}
                {% endfor %}
            </div>
        </div>

        <div class="navigation">
            <div class="table">
                <div class="inner">
                    <nav>
                        <ul role="menu">
                            {% for primary_navigation in store.navigation.primary %}
                                <li class="menu-{{ primary_navigation.menu_text|slug }}"><a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }}>{{ primary_navigation.menu_text|e('html') }}</a></li>
                            {% endfor %}
                        </ul>
                    </nav>
                </div>
            </div>
        </div>

        <header class="{{ store.theme_options.header_position }} {{ current_page == 'home' and (store.theme_options.header_position == 'fixed-header') and ('all' not in store.theme_options.gallery_location and 'home' not in store.theme_options.gallery_location) ? 'show-me' : '' }}">

            <div class="logo-wrapper">
                {% if store.logo %}
                    <a href="{{ site_url() }}">
                        <img src="{{ store.logo }}" alt="{{ store.name|e_attr }}" title="{{ store.name|e_attr }}" height="60" class="logo">
                    </a>
                {% else %}
                    <h1 class="logo">
                        <a href="{{ site_url() }}">{{ store.name }}</a>
                    </h1>
                {% endif %}
            </div>

            <div class="hamburger-menu">
                <span></span>
                <span></span>
                <span></span>
                <span></span>
            </div>

            <ul class="right-navigation">
                {% if apps.google_translate %}
                    {{ generic_macros.google_translate(apps.google_translate) }}
                {% endif %}
                {% if store.theme_options.show_search %}
                    <li><span class="search-btn">{{ icons('search') }}</span></li>
                {% endif %}
                {% if store.settings.cart.users_registration != 'disabled' %}
                    <li>
                    {% if user.is_logged_in %}
                        <a href="{{ site_url('account') }}" class="link-account text-truncate">{{ icons('user') }}<span class="visible-lg-inline"> {{ 'lang.storefront.layout.greetings'|t }} {{ user.name|first_word }}</span></a>
                    {% else %}
                        <a href="{{ site_url('signin') }}" class="link-signin">{{ icons('sign-in') }}<span class="visible-lg-inline"> {{ 'lang.storefront.login.signin.title'|t }}</span></a>
                    {% endif %}

                    </li>
                {% endif %}
                <li>
                    <button type="button" class="navbar-toggle toggle-menu menu-right push-body" data-toggle="collapse" data-target="#cart">
                        <span class="cart-icon">
                            {{ icons('shopping-bag') }}
                            {% if cart.item_count > 0 %}
                                <span class="cart-num-products">{{ cart.item_count > 9 ? '9+' : cart.item_count }}</span>
                            {% endif %}
                        </span>
                        {% if cart.items %}<span class="hidden-xs margin-left-xs">{{ cart.subtotal | money_with_sign }}</span>{% endif %}
                    </button>
                </li>
            </ul>
        </header>

        {% if current_page != 'home' %}
            {{ generic_macros.gallery() }}
        {% endif %}

        {# This is where content of each page will appear #}
        {% block content %}{% endblock %}

        {% set reviews = reviews("order:random product:#{product.id} limit:6") %}

        {% if current_page != 'home' and apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
            {{ generic_macros.reviews_block(reviews) }}
        {% endif %}

        {% if store.is_ssl %}
            <div class="secure-site row">
                <div class="col-xs-12">
                    <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ assets_url('templates/assets/common/icons/secure-site-ssl.png') }}" alt="Site Seguro" title="Site Seguro" style="height: 35px;" class="lazy">
                </div>
            </div>
        {% endif %}

        <footer>
            <div class="footer-inner">
                <div class="footer-bar">
                    <ul class="social-media">
                        {% if store.facebook %}
                            <li><a href="{{ store.facebook }}" target="_blank">{{ 'lang.storefront.layout.social.facebook'|t }}</a></li>
                        {% endif %}
                        {% if store.twitter %}
                            <li><a href="{{ store.twitter }}" target="_blank">{{ 'lang.storefront.layout.social.twitter'|t }}</a></li>
                        {% endif %}
                        {% if store.pinterest %}
                            <li><a href="{{ store.pinterest }}" target="_blank">{{ 'lang.storefront.layout.social.pinterest'|t }}</a></li>
                        {% endif %}
                        {% if store.instagram %}
                            <li><a href="{{ store.instagram }}" target="_blank">{{ 'lang.storefront.layout.social.instagram'|t }}</a></li>
                        {% endif %}
                        {% if store.youtube %}
                            <li><a href="{{ store.youtube }}" target="_blank">{{ 'lang.storefront.layout.social.youtube'|t }}</a></li>
                        {% endif %}
                        {% if store.linkedin %}
                            <li><a href="{{ store.linkedin }}" target="_blank">{{ 'lang.storefront.layout.social.linkedin'|t }}</a></li>
                        {% endif %}
                        {% if store.tiktok %}
                            <li><a href="{{ store.tiktok }}" target="_blank">{{ 'lang.storefront.layout.social.tiktok'|t }}</a></li>
                        {% endif %}
                        <li class="link-social-rss"><a href="{{ site_url('rss') }}" target="_blank">{{ 'lang.storefront.layout.social.rss'|t }}</a></li>
                    </ul>
                    <span class="toggle-btn text-uppercase hidden-xs">{{ icons('caret-up') }} {{ 'lang.storefront.layout.footer.expand'|t }}</span>
                </div>

                {% set total_catalogs_menus = store.navigation.catalogs_menus|length %}
                {% set total_categories = categories|length %}
                {% set total_items = total_catalogs_menus + total_categories %}
                {% set total_per_col = (total_items / 3) | round(0, 'ceil') %}
                {% set column1 = total_per_col - 1 %}
                {% set column2 = (total_per_col * 2) - 1 %}
                {% set last_index = total_items - 1 %}

                <div class="footer-content">
                    <div class="row">
                        <div class="col-sm-9 col-xs-6">
                            <div class="row row-spacing">
                                <div class="col-sm-4 col-xs-12">
                                    <dl>
                                        <dt>{{ 'lang.storefront.layout.categories.title'|t }}</dt>
                                        {% for i in 0..column1 %}
                                            {% if i < total_catalogs_menus %}
                                                {% set catalog_menu = store.navigation.catalogs_menus[i] %}
                                                <dd class="menu-{{ catalog_menu.menu_item }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}"><a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a></dd>
                                            {% else %}
                                                {% set cat_index = i - total_catalogs_menus %}
                                                {% if cat_index >= 0 and cat_index < total_categories %}
                                                    <dd class="menu-{{ categories[cat_index].title|slug }}"><a href="{{ categories[cat_index].url }}">{{ categories[cat_index].title }}</a></dd>
                                                {% endif %}
                                            {% endif %}
                                        {% endfor %}
                                    </dl>
                                </div>
                                <div class="col-sm-4 col-xs-12">
                                    <dl>
                                        <dt class="hidden-xs">&nbsp;</dt>
                                        {% for i in total_per_col..column2 %}
                                            {% set cat_index = i - total_catalogs_menus %}
                                            {% if cat_index >= 0 and cat_index < total_categories %}
                                                <dd class="menu-{{ categories[cat_index].title|slug }}"><a href="{{ categories[cat_index].url }}">{{ categories[cat_index].title }}</a></dd>
                                            {% endif %}
                                        {% endfor %}
                                    </dl>
                                </div>
                                <div class="col-sm-4 col-xs-12">
                                    <dl>
                                        <dt class="hidden-xs">&nbsp;</dt>
                                        {% for i in (total_per_col * 2)..last_index %}
                                            {% set cat_index = i - total_catalogs_menus %}
                                            {% if cat_index >= 0 and cat_index < total_categories %}
                                                <dd class="menu-{{ categories[cat_index].title|slug }}"><a href="{{ categories[cat_index].url }}">{{ categories[cat_index].title }}</a></dd>
                                            {% endif %}
                                        {% endfor %}
                                    </dl>
                                </div>
                            </div>
                        </div>

                        {% if store.navigation.secondary %}
                            <div class="col-sm-3 col-xs-6">
                                <dl>
                                    <dt>{{ 'lang.storefront.layout.footer.pages.title'|t }}</dt>
                                    {% for secondary_navigation in store.navigation.secondary %}
                                        <dd class="menu-{{ secondary_navigation.menu_text|slug }}"><a href="{{ secondary_navigation.menu_url }}" {{ secondary_navigation.target_blank ? 'target="_blank"' }}>{{ secondary_navigation.menu_text|e('html') }}</a></dd>
                                    {% endfor %}
                                </dl>
                            </div>
                        {% endif %}
                    </div>

                    {% if store.theme_options.footer_images %}
                        <div class="row">
                            <div class="footer-images margin-top">
                                {% for footer_image in store.theme_options.footer_images %}
                                    {{ footer_image.link ? '<a href="' ~ footer_image.link ~ '" target="_blank">' : '' }}
                                    <img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ footer_image.image.full }}" alt="{{ footer_image.title }}" title="{{ footer_image.title }}">
                                    {{ footer_image.link ? '</a>' : '' }}
                                {% endfor %}
                            </div>
                        </div>
                    {% endif %}

                    <div class="copyright">&copy; {{ store.name }} {{ "now"|date("Y") }}. {{ store.footer_info }}</div>

                    {% if store.show_branding %}
                        <div class="sub-footer">
                            <div class="powered-by text-center">
                                {{ 'lang.storefront.layout.footer.poweredby'|t }}<br><a href="https://shopk.it/?utm_source={{ store.username }}&amp;utm_medium=referral&amp;utm_campaign=Shopkit-Stores-Branding" title="Powered by Shopkit e-commerce" target="_blank" rel="nofollow"><img src="{{ assets_url('assets/frontend/img/logo-shopkit-black.png') }}" alt="Powered by Shopkit e-commerce" title="Powered by Shopkit e-commerce" style="height:25px;" height="25" width="105"></a>
                            </div>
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
                                <p>{{ 'lang.storefront.layout.events.wishlist.added'|t }}</p>
                            {% elseif events.wishlist.removed %}
                                <p>{{ 'lang.storefront.layout.events.wishlist.removed'|t }}</p>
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

        {% if events.cart %}
            <div class="modal fade" id="cart-modal" tabindex="-1" role="dialog" aria-labelledby="cart-modalLabel" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <div class="modal-content">

                        <div class="modal-header text-center">

                            {% if events.cart.stock_qty or events.cart.stock_sold_single or events.cart.no_stock or events.cart.min_quantity or events.cart.max_quantity %}

                                {% if events.cart.stock_qty %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.not_enough_stock'|t }}</h4>
                                {% endif %}
                                {% if events.cart.stock_sold_single %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.stock_sold_single'|t }} <strong>{{ events.cart.stock_sold_single }}</strong></h4>
                                {% endif %}
                                {% if events.cart.no_stock %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.products_without_stock'|t }}</h4>
                                {% endif %}
                                {% if events.cart.min_quantity %}
                                    <h4 class="modal-title"><strong>{{ events.cart.min_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.min_quantity'|t|format(events.cart.min_quantity_value) }}</h4>
                                {% endif %}
                                {% if events.cart.max_quantity %}
                                    <h4 class="modal-title"><strong>{{ events.cart.max_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.max_quantity'|t|format(events.cart.max_quantity_value) }}</h4>
                                {% endif %}

                            {% else %}

                                {% if events.cart.added %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.added'|t }}</h4>
                                {% elseif events.cart.error %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.error'|t }}</h4>
                                {% elseif events.cart.updated %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.updated'|t }}</h4>
                                {% elseif events.cart.session_updated_items or events.cart.session_not_updated_items or events.cart.session_updated %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.updated'|t }}</h4>
                                    {% if events.cart.session_updated_items %}
                                        <h5 class="margin-top">{{ 'lang.storefront.layout.events.cart.updated_items'|t }}</h5>
                                        <ul>
                                            {% for product in events.cart.session_updated_items %}
                                                <li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
                                            {% endfor %}
                                        </ul>
                                    {% endif %}
                                    {% if events.cart.session_not_updated_items %}
                                        <h5 class="margin-top">{{ 'lang.storefront.layout.events.cart.not_updated_items'|t }}</h5>
                                        <ul>
                                            {% for product in events.cart.session_not_updated_items %}
                                                <li><strong>{{ product.qty }}x</strong> - {{ product.title }}</li>
                                            {% endfor %}
                                        </ul>
                                    {% endif %}
                                {% elseif events.cart.deleted %}
                                    <h4 class="modal-title">{{ 'lang.storefront.layout.events.cart.deleted'|t }}.</h4>
                                {% endif %}

                            {% endif %}

                        </div>

                    </div>
                </div>
            </div>

            <script>
                $(function() {
                    $(document).ready(function(){
                        toggle_side_cart();
                        $('#cart-modal').modal('show');
                    });
                });
            </script>
        {% endif %}

        {% if events.unsubscribe %}
            <div class="modal fade" id="unsubscribe-modal" tabindex="-1" role="dialog" aria-labelledby="unsubscribe-modalLabel" aria-modal="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
                            {{ icons('envelope', 'fa-3x text-light-gray') }}
                            <h4 class="modal-title">{{ 'lang.storefront.layout.events.unsubscribe_title'|t }}</h4>
                        </div>
                        <div class="modal-body">
                            <div class="text-center">
                                <h5>{{ 'lang.storefront.layout.events.unsubscribe_text'|t }}</h5>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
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
            <div class="modal fade" id="payment-modal" tabindex="-1" role="dialog" aria-labelledby="payment-modal" aria-hidden="true" aria-modal="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
                            {% if events.payment_status.success is same as (true) %}
                                {{ icons('check', 'fa-3x text-success') }}
                            {% elseif events.payment_status.success is same as (false) %}
                                {{ icons('times', 'fa-3x text-light-gray') }}
                            {% else %}
                                {{ icons('check', 'fa-3x text-light-gray') }}
                            {% endif %}
                            <h4 class="modal-title">{{ 'lang.storefront.order.payment.title'|t }}</h4>
                        </div>
                        <div class="modal-body">
                            <div class="text-center">
                                <h5>{{ events.payment_status.message }}</h5>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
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
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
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
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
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
                            {% if events.return_cancel_success %}
                                <h5>{{ 'lang.storefront.layout.events.return_cancel_success'|t }}</h5>
                            {% endif %}

                            {% if events.return_cancel_errors %}
                                <h5>{{ 'lang.storefront.layout.events.return_cancel_errors'|t }}</h5>
                            {% endif %}
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.close'|t }}</button>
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
                            <h2 class="modal-title user-geolocation-modal-choose-country-region h4">{{ 'lang.storefront.layout.modals.geolocation.choose_country'|t }}</h2>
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
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }} user-geolocation-modal-cancel" data-dismiss="modal">{{ 'lang.storefront.layout.button.cancel'|t }}</button>
                            <button type="submit" class="button btn-primary {{ store.theme_options.button_primary_shadow }} user-geolocation-modal-change-country-region">{{ 'lang.storefront.layout.modals.geolocation.button.change_country'|t }}</button>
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

{#
Template Name: Learts
Author: Shopkit
Version: 1.0
#}

{% import 'macros.tpl' as generic_macros %}

{# Vars #}
{% set products_per_page_catalog = store.products_per_page_catalog ?: 16 %}
{% set categories_per_page = store.categories_per_page ?: 16 %}
{% set categories_per_row = store.theme_options.categories_per_row ?: 4 %}
{% set mobile_categories_per_row = store.theme_options.mobile_categories_per_row ?: 1 %}
{% set brands_per_page = store.brands_per_page ?: 30 %}
{% set brands_per_row = store.theme_options.brands_per_row ?: 5 %}
{% set mobile_brands_per_row = store.theme_options.mobile_brands_per_row ?: 1 %}
{% set store_name  = store.name|e_attr  %}
{% set layout_container = store.theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container' %}
{% set mobile_products_per_row = store.theme_options.mobile_products_per_row %}
{% set products_per_row = store.theme_options.products_per_row is not null ? store.theme_options.products_per_row : '4' %}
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

        <link href="{{ site_url('rss') }}" rel="alternate" type="application/rss+xml" title="{{ store_name }}">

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

    <body class="{{ css_class }} {{ store.theme_options.header_position }} {{ store.theme_options.modal_mask_blur != '0' ? 'modal-backdrop-blur' }} {{ store.theme_options.icon_library }}">

        {% if store.notice %}
            <div class="topbar-section section">
                <div class="{{ layout_container }}">
                    <div class="store-notice">{{ store.notice }}</div>

                    <ul class="social-header">
                        {% if store.facebook %}
                            <li class="link-social-facebook"><a href="{{ store.facebook }}" target="_blank" title="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook') }}</a></li>
                        {% endif %}

                        {% if store.twitter %}
                            <li class="link-social-twitter"><a href="{{ store.twitter }}" target="_blank" title="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a></li>
                        {% endif %}

                        {% if store.instagram %}
                            <li class="link-social-instagram"><a href="{{ store.instagram }}" target="_blank" title="{{ 'lang.storefront.layout.social.instagram'|t }}">{{ icons('instagram') }}</a></li>
                        {% endif %}

                        {% if store.pinterest %}
                            <li class="link-social-pinterest"><a href="{{ store.pinterest }}" target="_blank" title="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a></li>
                        {% endif %}

                        {% if store.youtube %}
                            <li class="link-social-youtube"><a href="{{ store.youtube }}" target="_blank" title="{{ 'lang.storefront.layout.social.youtube'|t }}">{{ icons('youtube') }}</a></li>
                        {% endif %}

                        {% if store.linkedin %}
                            <li class="link-social-linkedin"><a href="{{ store.linkedin }}" target="_blank" title="{{ 'lang.storefront.layout.social.linkedin'|t }}">{{ icons('linkedin') }}</a></li>
                        {% endif %}

                        {% if store.tiktok %}
                            <li class="link-social-tiktok"><a href="{{ store.tiktok }}" target="_blank" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok') }}</a></li>
                        {% endif %}

                        <li class="link-social-rss"><a href="{{ site_url('rss') }}" target="_blank" title="{{ 'lang.storefront.layout.social.rss'|t }}">{{ icons('rss') }}</a></li>
                    </ul>
                </div>
            </div>
        {% endif %}

        <div class="header-section header-menu-center section d-none d-xl-block">
            <div class="{{ layout_container }}">
                <div class="row align-items-center">

                    <div class="col">
                        <div class="header-tools">
                            <div class="mobile-menu-toggle">
                                <a href="#overlay-menu" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">
                                    <div class="hamburger"></div>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="header-logo d-flex justify-content-center">
                            {% if store.logo %}
                                <a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store_name }}" title="{{ store_name }}"></a>
                            {% else %}
                                <a href="{{ site_url() }}" class="logo">{{ store_name }}</a>
                            {% endif %}
                        </div>
                    </div>

                    <div class="col">
                        <div class="header-tools justify-content-end">
                            {% if apps.google_translate %}
                                {{ generic_macros.google_translate(apps.google_translate) }}
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' %}
                                <div class="header-login">
                                    {% if user.is_logged_in %}
                                        <a href="{{ site_url('account') }}">{{ icons('user', 'fill') }}</a>
                                    {% else %}
                                        <a href="{{ site_url('signin') }}">{{ icons('user') }}</a>
                                    {% endif %}
                                </div>
                            {% endif %}
                            {% if store.theme_options.show_search %}
                                <div class="header-search d-none d-sm-block">
                                    <a href="#offcanvas-search" class="offcanvas-toggle">{{ icons('search') }}</a>
                                </div>
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' and user.wishlist %}
                                <div class="header-wishlist">
                                    <a href="{{ site_url('account/wishlist') }}">{{ icons('heart') }}</a>
                                </div>
                            {% endif %}
                            <div class="header-cart">
                                <a href="#offcanvas-cart" class="offcanvas-toggle"><span class="cart-count">{{ cart.item_count }}</span>{{ icons('shopping-basket') }}</a>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            {% if store.theme_options.show_categories_navigation == 'show' %}
                <div class="site-menu-section section">
                    <div class="{{ layout_container }}">
                        <nav class="site-main-menu justify-content-center">
                            <ul>
                                {% for products_category in categories %}
                                    {% set products_category_id = products_category.id %}
                                    <li class="{% if products_category.children %} has-children {% endif %}{% if (category.id == products_category_id or category.parent == products_category_id) %} active {% endif %} menu-{{ products_category.handle }}">
                                        {% if products_category.children %}
                                            <a href="{{ products_category.url }}" data-href="#">
                                                <span class="menu-text">{{ products_category.title|e }}
                                                    {{ icons('angle-down') }}
                                                </span>
                                            </a>
                                            <ul class="sub-menu mega-menu">
                                                {% set max_columns = 4 %}
                                                {% set total_sub_categories = products_category.children|length %}
                                                {% set total_brands = 0 %}
                                                {% set total_images = products_category.image.video_url or products_category.image.full != assets_url('assets/store/img/no-img.png') ? 1 : 0 %}
                                                {% set custom_active_filters = "filter_price:[#{get.filter_price_min},#{get.filter_price_max}] filter_tag:#{get.filter_tags} filter_brand:#{get.filter_brands} filter_category:#{products_category_id} filter_stock:#{get.filter_stock} filter_promo:#{get.filter_promo} new:#{get.filter_new} filter_new:#{get.filter_new} filter_rating:#{get.filter_rating} #{custom_fields_param}" %}
                                                {% set custom_filters_list = filters("category:#{products_category_id} tag:#{tag.handle} brand:#{brand.id} #{custom_active_filters}") %}
                                                {% for custom_filter_type in custom_filters_list %}
                                                    {% if custom_filter_type.alias == 'brands' and custom_filter_type.filters %}
                                                        {% set total_brands = 1 %}
                                                        <li class="menu-category-brands">
                                                            <a href="#" class="mega-menu-title">
                                                                <span class="menu-text">{{ custom_filter_type.title|e }}</span>
                                                            </a>
                                                            <ul>
                                                                {% for custom_filter in custom_filter_type.filters %}
                                                                    <li>
                                                                        <a href="{{ products_category.url }}?filter_brands={{ custom_filter.id }}">
                                                                            <span class="menu-text">{{ custom_filter.title|e }}</span>
                                                                        </a>
                                                                    </li>
                                                                {% endfor %}
                                                            </ul>
                                                        </li>
                                                    {% endif %}
                                                {% endfor %}
                                                {% set categories_columns = max_columns - (total_brands + total_images) %}
                                                <div class="row row-cols-lg-{{ total_sub_categories > categories_columns ? categories_columns : total_sub_categories }}  sub-menu-categories" data-columns="{{ total_sub_categories > categories_columns ? categories_columns : total_sub_categories }}">
                                                    {% for sub_category in products_category.children %}
                                                        <li class="{% if sub_category.children %} has-children {% endif %}{{ (category.id == sub_category.id) ? 'active' }} menu-{{ sub_category.handle }}">
                                                            {% if sub_category.children %}
                                                                <a href="{{ sub_category.url }}" data-href="#" class="mega-menu-title">
                                                                    <span class="menu-text">{{ sub_category.title|e }}</span>
                                                                </a>
                                                                <ul>
                                                                    {% for children in sub_category.children %}
                                                                        <li class="{{ (category.id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
                                                                            <a href="{{ children.url }}">
                                                                                <span class="menu-text">{{ children.title|e }}</span>
                                                                            </a>
                                                                        </li>
                                                                    {% endfor %}
                                                                </ul>
                                                            {% else %}
                                                                <a href="{{ sub_category.url }}" class="mega-menu-title">
                                                                    <span class="menu-text">{{ sub_category.title|e }}</span>
                                                                </a>
                                                            {% endif %}
                                                        </li>
                                                    {% endfor %}
                                                </div>
                                                {% if products_category.image.video_url or products_category.image.full != assets_url('assets/store/img/no-img.png') %}
                                                    <div class="menu-image category {{ products_category.image.video_url ? 'has-video' : '' }}">
                                                        <a href="{{ products_category.url }}" class="menu-banner" {% if not products_category.image.video_url %}style="background-image:url({{ products_category.image.full }})"{% endif %}>
                                                            {{ generic_macros.media_image(products_category.image, products_category.image.full, products_category.title, '', 'src', '', '', false, false) }}
                                                        </a>
                                                    </div>
                                                {% endif %}
                                            </ul>
                                        {% else %}
                                            <a href="{{ products_category.url }}">
                                                <span class="menu-text">{{ products_category.title|e }}</span>
                                            </a>
                                        {% endif %}
                                    </li>
                                {% endfor %}
                            </ul>
                        </nav>
                    </div>
                </div>
            {% endif %}

        </div>

        <div class="sticky-header header-menu-center section d-none d-xl-block">
            <div class="{{ layout_container }}">
                <div class="row align-items-center">

                    <div class="col">
                        <div class="header-tools">
                            <div class="mobile-menu-toggle">
                                <a href="#overlay-menu" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">
                                    <div class="hamburger"></div>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="header-logo d-flex justify-content-center">
                            {% if store.logo %}
                                <a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store_name }}" title="{{ store_name }}"></a>
                            {% else %}
                                <a href="{{ site_url() }}" class="logo">{{ store_name }}</a>
                            {% endif %}
                        </div>
                    </div>

                    <div class="col">
                        <div class="header-tools justify-content-end">
                            {% if apps.google_translate %}
                                {{ generic_macros.google_translate(apps.google_translate) }}
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' %}
                                <div class="header-login">
                                    {% if user.is_logged_in %}
                                        <a href="{{ site_url('account') }}">{{ icons('user', 'fill') }}</a>
                                    {% else %}
                                        <a href="{{ site_url('signin') }}">{{ icons('user') }}</a>
                                    {% endif %}
                                </div>
                            {% endif %}
                            {% if store.theme_options.show_search %}
                                <div class="header-search d-none d-sm-block">
                                    <a href="#offcanvas-search" class="offcanvas-toggle">{{ icons('search') }}</a>
                                </div>
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' and user.wishlist %}
                                <div class="header-wishlist">
                                    <a href="{{ site_url('account/wishlist') }}">{{ icons('heart') }}</a>
                                </div>
                            {% endif %}
                            <div class="header-cart">
                                <a href="#offcanvas-cart" class="offcanvas-toggle"><span class="cart-count">{{ cart.item_count }}</span>{{ icons('shopping-basket') }}</a>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

        </div>

        <div id="overlay-menu" class="offcanvas offcanvas-overlay-menu">
            <div class="inner">
                <button class="offcanvas-close">×</button>
                <div class="overlay-menu">
                    <ul>
                        {% for catalog_menu in store.navigation.catalogs_menus %}
                            <li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
                                <a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
                            </li>
                        {% endfor %}

                        {% for primary_navigation in store.navigation.primary %}
                             <li class="menu-{{ primary_navigation.menu_text|slug }} {{ current_page == primary_navigation.menu_item ? 'active' }}">
                                <a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }} class="menu-text">{{ primary_navigation.menu_text|e('html') }}</a>
                            </li>
                        {% endfor %}

                        {% if categories %}
                            <li>
                                <a href="{{ site_url('categories') }}" data-href="#"><span class="menu-text">{{ 'lang.storefront.layout.categories.title'|t }} {{ icons('angle-right') }}</span></a>
                                <ul class="sub-menu">

                                    {% for products_category in categories %}
                                        {% set products_category_id = products_category.id %}

                                        <li class="{% if (category.id == products_category_id or category.parent == products_category_id) %} active {% endif %} menu-{{ products_category.handle }}">

                                            {% if products_category.children %}
                                                <a href="{{ products_category.url }}" data-href="#"><span class="menu-text">{{ products_category.title }} {{ icons('angle-right') }}</span></a>
                                                <ul class="sub-menu">

                                                    {% for sub_category in products_category.children %}
                                                        <li class="{{ (category.id == sub_category.id) ? 'active' }} menu-{{ sub_category.handle }}">

                                                            {% if sub_category.children %}
                                                                <a href="{{ sub_category.url }}" data-href="#"><span class="menu-text">{{ sub_category.title }} {{ icons('angle-right') }}</span></a>
                                                                <ul class="sub-menu">

                                                                    {% for children in sub_category.children %}
                                                                        <li class="{{ (category.id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
                                                                            <a href="{{ children.url }}"><span class="menu-text">{{ children.title }}</span></a>
                                                                        </li>
                                                                    {% endfor %}

                                                                </ul>
                                                            {% else %}
                                                                <a href="{{ sub_category.url }}"><span class="menu-text">{{ sub_category.title }}</span></a>
                                                            {% endif %}

                                                        </li>
                                                    {% endfor %}

                                                </ul>
                                            {% else %}
                                                <a href="{{ products_category.url }}"><span class="menu-text">{{ products_category.title }}</span></a>
                                            {% endif %}

                                        </li>
                                    {% endfor %}

                                </ul>
                            </li>
                        {% endif %}
                    </ul>
                </div>

            </div>
        </div>

        <div class="mobile-header section d-xl-none">
            <div class="{{ layout_container }}">
                <div class="row align-items-center">

                    <div class="col">
                        <div class="header-logo">
                            {% if store.logo %}
                                <a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store_name }}" title="{{ store_name }}"></a>
                            {% else %}
                                <a href="{{ site_url() }}" class="logo">{{ store_name }}</a>
                            {% endif %}
                        </div>
                    </div>

                    <div class="col-auto">
                        <div class="header-tools justify-content-end align-items-center">
                            {% if store.settings.cart.users_registration != 'disabled' %}
                                <div class="header-login">
                                   {% if user.is_logged_in %}
                                        <a href="{{ site_url('account') }}">{{ icons('user', 'fill') }}</a>
                                    {% else %}
                                        <a href="{{ site_url('signin') }}">{{ icons('user') }}</a>
                                    {% endif %}
                                </div>
                            {% endif %}
                            {% if store.theme_options.show_search %}
                                <div class="header-search d-none d-sm-block">
                                    <a href="#offcanvas-search" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">{{ icons('search') }}</a>
                                </div>
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' and user.wishlist %}
                                <div class="header-wishlist d-none d-sm-block">
                                    <a href="{{ site_url('account/wishlist') }}">{{ icons('heart') }}</a>
                                </div>
                            {% endif %}
                            <div class="header-cart">
                                <a href="#offcanvas-cart" class="offcanvas-toggle"><span class="cart-count">{{ cart.item_count }}</span>{{ icons('shopping-basket') }}</a>
                            </div>
                            <div class="mobile-menu-toggle">
                                <a href="#offcanvas-mobile-menu" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">
                                    <div class="hamburger"></div>
                                </a>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <div class="mobile-header sticky-header section d-xl-none">
            <div class="{{ layout_container }}">
                <div class="row align-items-center">

                    <div class="col">
                        <div class="header-logo">
                            {% if store.logo %}
                                <a href="{{ site_url() }}" class="logo"><img src="{{ store.logo }}" alt="{{ store_name }}" title="{{ store_name }}"></a>
                            {% else %}
                                <a href="{{ site_url() }}" class="logo">{{ store_name }}</a>
                            {% endif %}
                        </div>
                    </div>

                    <div class="col-auto">
                        <div class="header-tools justify-content-end align-items-center">
                            {% if store.settings.cart.users_registration != 'disabled' %}
                                <div class="header-login d-none d-sm-block">
                                    {% if user.is_logged_in %}
                                        <a href="{{ site_url('account') }}">{{ icons('user', 'fill') }}</a>
                                    {% else %}
                                        <a href="{{ site_url('signin') }}">{{ icons('user') }}</a>
                                    {% endif %}
                                </div>
                            {% endif %}
                            {% if store.theme_options.show_search %}
                                <div class="header-search d-none d-sm-block">
                                    <a href="#offcanvas-search" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">{{ icons('search') }}</a>
                                </div>
                            {% endif %}
                            {% if store.settings.cart.users_registration != 'disabled' and user.wishlist %}
                                <div class="header-wishlist d-none d-sm-block">
                                    <a href="{{ site_url('account/wishlist') }}">{{ icons('heart') }}</a>
                                </div>
                            {% endif %}
                            <div class="header-cart">
                                <a href="#offcanvas-cart" class="offcanvas-toggle"><span class="cart-count">{{ cart.item_count }}</span>{{ icons('shopping-basket') }}</a>
                            </div>
                            <div class="mobile-menu-toggle">
                                <a href="#offcanvas-mobile-menu" class="offcanvas-toggle" aria-label="{{ 'lang.storefront.layout.header.nav.toggle'|t }}">
                                    <div class="hamburger"></div>
                                </a>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        {% if store.theme_options.show_search %}
            <div id="offcanvas-search" class="offcanvas offcanvas-search">
                <div class="inner">
                    <div class="offcanvas-search-form">
                        <button class="offcanvas-close">×</button>
                        {{ form_open(site_url('search'), { 'method' : 'get', 'role' : 'search' }) }}
                            <div class="row mb-n3">
                                <div class="col-lg-8 col-12 mb-3 search-bar {{ show_search_suggestions }}">
                                    <input type="search" name="q" value="{{ search ? search.query }}" placeholder="{{ 'lang.storefront.layout.header.search'|t }}" class="hide-clear" required="">
                                    <a role="button" class="sr-only">{{ 'lang.storefront.layout.header.search'|t }}</a>
                                </div>
                            </div>
                        {{ form_close() }}
                    </div>
                </div>
            </div>
        {% endif %}

        <div id="offcanvas-cart" class="offcanvas offcanvas-cart">
            <div class="inner">
                <div class="head">
                    <span class="title">{{ 'lang.storefront.cart.title'|t }}</span>
                    <button class="offcanvas-close">×</button>
                </div>
                <div class="content-wrapper customScroll">
                    {% if cart.items %}
                        <div class="callout callout-success {{ store.theme_options.well_success_shadow }} margin-bottom callout-cart-added text-success hidden">
                            <p>{{ icons('check-circle') }} {{ 'lang.storefront.layout.events.cart.added'|t }}</p>
                        </div>
                        <div class="callout callout-warning {{ store.theme_options.well_warning_shadow }} margin-bottom callout-cart-deleted text-warning hidden">
                            <p>{{ icons('trash') }} {{ 'lang.storefront.layout.events.cart.deleted'|t }}</p>
                        </div>
                        <div class="body">
                            <ul class="minicart-product-list">
                                {% for item in cart.items %}
                                    <li data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                        <a href="{{ item.product_url }}" class="image"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy"></a>
                                        <div class="content">
                                            <a href="{{ item.product_url }}" class="title">{{ item.title }}</a>

                                            {% if item.extras %}
                                                <div class="items-extra-wrapper">
                                                    {% set item_extra_tip = '' %}
                                                    {% for key, extra in item.extras %}
                                                        {% set item_extra_tip = item_extra_tip ~ extra.title ~': '~ extra.value ~ (loop.last ? '' : '</br>') %}
                                                    {% endfor %}
                                                    <span href="#item-extra-{{ item.item_id }}" class="margin-top-xxs inline-block small text-default" data-toggle="tooltip" title="{{ item_extra_tip }}" data-html="true">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span></span>
                                                </div>
                                            {% endif %}

                                            <span class="quantity-price">{{ item.qty }} x <span class="amount">{{ item.price | money_with_sign }}</span></span>

                                            <a href="{{ item.remove_link }}" class="remove">×</a>
                                        </div>
                                    </li>
                                {% endfor %}
                            </ul>
                        </div>
                        <div class="foot">
                            <div class="sub-total">
                                <span>{{ 'lang.storefront.layout.subtotal.title'|t }}</span>
                                <span class="amount">{{ cart.subtotal | money_with_sign }}</span>
                            </div>
                            <div class="buttons">
                                <a href="{{ site_url('cart') }}" class="btn _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.layout.button.see_cart'|t }}</a>
                                <a href="{{ site_url('cart/data') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }}</a>
                            </div>
                        </div>
                    {% else %}
                        <div class="cart-no-products">
                            {{ 'lang.storefront.cart.no_products'|t }}.
                        </div>
                    {% endif %}
                    <div class="payment-logos text-center">
                        {% for payment in store.payments %}
                            {% if payment.active and payment.image %}
                                <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ payment.image }}" alt="{{ payment.title }}" title="{{ payment.title }}" class="lazy">
                            {% endif %}
                        {% endfor %}
                    </div>
                </div>
            </div>
        </div>

        <div id="offcanvas-mobile-menu" class="offcanvas offcanvas-mobile-menu">
            <div class="inner customScroll">
                <div class="offcanvas-buttons">
                    <div class="header-tools">
                        {% if store.settings.cart.users_registration != 'disabled' %}
                            <div class="header-login">
                                {% if user.is_logged_in %}
                                    <a href="{{ site_url('account') }}">{{ icons('user', 'fill') }}</a>
                                {% else %}
                                    <a href="{{ site_url('signin') }}">{{ icons('user') }}</a>
                                {% endif %}
                            </div>
                            {% if user.wishlist %}
                                <div class="header-wishlist">
                                    <a href="{{ site_url('account/wishlist') }}">{{ icons('heart') }}</a>
                                </div>
                            {% endif %}
                        {% endif %}
                        <div class="header-cart">
                            <a href="#offcanvas-cart" class="offcanvas-toggle"><span class="cart-count">{{ cart.item_count }}</span>{{ icons('shopping-basket') }}</a>
                        </div>
                        {% if apps.google_translate %}
                            {{ generic_macros.google_translate(apps.google_translate) }}
                        {% endif %}
                    </div>
                </div>
                {% if store.theme_options.show_search %}
                    <div class="offcanvas-menu-search-form">
                        {{ form_open(site_url('search'), { 'method' : 'get', 'role' : 'search' }) }}
                            <input type="search" name="q" value="{{ search ? search.query }}" placeholder="{{ 'lang.storefront.layout.header.search'|t }}" class="hide-clear">
                            <button>{{ icons('search') }}</button>
                        {{ form_close() }}
                    </div>
                {% endif %}
                <div class="offcanvas-menu">
                    <ul>
                        {% for catalog_menu in store.navigation.catalogs_menus %}
                            <li class="menu-{{ catalog_menu.menu_item }} {{ current_page == catalog_menu.menu_item ? 'active' }} {{ store.theme_options['show_menu_' ~ catalog_menu.menu_item] ? '' : 'hidden' }}">
                                <a href="{{ catalog_menu.menu_url }}">{{ ('lang.storefront.' ~ catalog_menu.menu_item ~ '.title')|t }}</a>
                            </li>
                        {% endfor %}

                        {% for primary_navigation in store.navigation.primary %}
                             <li class="menu-{{ primary_navigation.menu_text|slug }} {{ current_page == primary_navigation.menu_item ? 'active' }}">
                                <a href="{{ primary_navigation.menu_url }}" {{ primary_navigation.target_blank ? 'target="_blank"' }} class="menu-text">{{ primary_navigation.menu_text|e('html') }}</a>
                            </li>
                        {% endfor %}

                        {% if categories %}
                            <li>
                                <a href="#" data-href="#"><span class="menu-text">{{ 'lang.storefront.layout.categories.title'|t }}</span></a>
                                <ul class="sub-menu">

                                    {% for products_category in categories %}
                                        {% set products_category_id = products_category.id %}

                                        <li class="{% if (category.id == products_category_id or category.parent == products_category_id) %} active {% endif %} menu-{{ products_category.handle }}">

                                            {% if products_category.children %}
                                                <a href="{{ products_category.url }}"><span class="menu-text">{{ products_category.title }}</span></a>
                                                <ul class="sub-menu">

                                                    {% for sub_category in products_category.children %}
                                                        <li class="{{ (category.id == sub_category.id) ? 'active' }} menu-{{ sub_category.handle }}">

                                                            {% if sub_category.children %}
                                                                <a href="{{ sub_category.url }}"><span class="menu-text">{{ sub_category.title }}</span></a>
                                                                <ul class="sub-menu">

                                                                    {% for children in sub_category.children %}
                                                                        <li class="{{ (category.id == children.id) ? 'active' }} {{ 'menu-' ~ children.handle }}">
                                                                            <a href="{{ children.url }}"><span class="menu-text">{{ children.title }}</span></a>
                                                                        </li>
                                                                    {% endfor %}

                                                                </ul>
                                                            {% else %}
                                                                <a href="{{ sub_category.url }}"><span class="menu-text">{{ sub_category.title }}</span></a>
                                                            {% endif %}

                                                        </li>
                                                    {% endfor %}

                                                </ul>
                                            {% else %}
                                                <a href="{{ products_category.url }}"><span class="menu-text">{{ products_category.title }}</span></a>
                                            {% endif %}

                                        </li>
                                    {% endfor %}

                                </ul>
                            </li>
                        {% endif %}
                    </ul>
                </div>
                <div class="offcanvas-social">
                    {% if store.facebook %}
                        <a href="{{ store.facebook }}" target="_blank" title="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a>
                    {% endif %}

                    {% if store.twitter %}
                        <a href="{{ store.twitter }}" target="_blank" title="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a>
                    {% endif %}

                    {% if store.instagram %}
                        <a href="{{ store.instagram }}" target="_blank" title="{{ 'lang.storefront.layout.social.instagram'|t }}">{{ icons('instagram') }}</a>
                    {% endif %}

                    {% if store.pinterest %}
                        <a href="{{ store.pinterest }}" target="_blank" title="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a>
                    {% endif %}

                    {% if store.youtube %}
                        <a href="{{ store.youtube }}" target="_blank" title="{{ 'lang.storefront.layout.social.youtube'|t }}">{{ icons('youtube') }}</a>
                    {% endif %}

                    {% if store.linkedin %}
                        <a href="{{ store.linkedin }}" target="_blank" title="{{ 'lang.storefront.layout.social.linkedin'|t }}">{{ icons('linkedin') }}</a>
                    {% endif %}

                    {% if store.tiktok %}
                        <a href="{{ store.tiktok }}" target="_blank" title="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok') }}</a>
                    {% endif %}

                    <a href="{{ site_url('rss') }}" target="_blank" title="{{ 'lang.storefront.layout.social.rss'|t }}">{{ icons('rss') }}</a>
                </div>
            </div>
        </div>

        <div class="offcanvas-overlay"></div>

        {{ generic_macros.gallery() }}

        {# This is where content of each page will appear #}
        {% block content %}{% endblock %}

        {% set reviews = reviews("order:random product:#{product.id} limit:6") %}

        {% if apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
            {{ generic_macros.reviews_block(reviews) }}
        {% endif %}

        <div class="footer1-section section section-padding">
            <div class="{{ layout_container }}">
                <div class="row text-center row-cols-1">

                    <div class="footer1-logo col text-center">
                        {% if store.logo %}
                            <img src="{{ store.logo }}" alt="{{ store_name }}" title="{{ store_name }}">
                        {% else %}
                            {{ store_name }}
                        {% endif %}
                    </div>

                    {% if store.navigation.secondary %}
                        <div class="footer1-menu col">
                            <ul class="widget-menu justify-content-center mx-0">
                                {% for secondary_navigation in store.navigation.secondary %}
                                    <li><a href="{{ secondary_navigation.menu_url }}" class="menu-{{ secondary_navigation.menu_text|slug }}" {{ secondary_navigation.target_blank ? 'target="_blank"' }}>{{ secondary_navigation.menu_text|e('html') }}</a></li>
                                {% endfor %}
                            </ul>
                        </div>
                    {% endif %}

                    {% if apps.newsletter %}
                        <div class="footer1-subscribe d-flex flex-column col">
                            <div class="widget-subscibe newsletter">
                                <input type="email" id="email_newsletter" name="email_newsletter" autocomplete="off" placeholder="{{ 'lang.storefront.home.block.newsletter.title'|t }}" required>
                                <button type="button" class="btn btn-primary submit-newsletter">{{ 'lang.storefront.home.block.newsletter.subscribe'|t }}</button>
                            </div>
                        </div>
                    {% endif %}

                    <div class="footer1-social col">
                        <ul class="widget-social justify-content-center">
                            {% if store.facebook %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.facebook'|t }}"> <a href="{{ store.facebook }}" target="_blank">{{ icons('facebook-f') }}</a></li>
                            {% endif %}
                            {% if store.twitter %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.twitter'|t }}"> <a href="{{ store.twitter }}" target="_blank">{{ icons('twitter') }}</a></li>
                            {% endif %}
                            {% if store.instagram %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.instagram'|t }}"> <a href="{{ store.instagram }}" target="_blank">{{ icons('instagram') }}</a></li>
                            {% endif %}
                            {% if store.pinterest %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.pinterest'|t }}"> <a href="{{ store.pinterest }}" target="_blank">{{ icons('pinterest') }}</a></li>
                            {% endif %}
                            {% if store.youtube %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.youtube'|t }}"> <a href="{{ store.youtube }}" target="_blank">{{ icons('youtube') }}</a></li>
                            {% endif %}
                            {% if store.linkedin %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.linkedin'|t }}"> <a href="{{ store.linkedin }}" target="_blank">{{ icons('linkedin') }}</a></li>
                            {% endif %}
                            {% if store.tiktok %}
                                <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.tiktok'|t }}"> <a href="{{ store.tiktok }}" target="_blank" aria-label="{{ 'lang.storefront.layout.social.tiktok'|t }}">{{ icons('tiktok') }}</a></li>
                            {% endif %}
                            <li class="hintT-top" data-hint="{{ 'lang.storefront.layout.social.rss'|t }}"><a href="{{ site_url('rss') }}" target="_blank">{{ icons('rss') }}</a></li>
                        </ul>
                    </div>
                    <div class="footer1-copyright col">
                        <p class="copyright">&copy; {{ store_name }} {{ "now"|date("Y") }}. {{ 'lang.storefront.layout.footer.copyright'|t }}.</p>
                        <p>{{ store.footer_info|nl2br }}</p>
                    </div>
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
                    {% if store.is_ssl %}
                        <div class="secure-site col">
                            <img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ assets_url('templates/assets/common/icons/secure-site-ssl.png') }}" alt="Site Seguro" title="Site Seguro">
                        </div>
                    {% endif %}
                    {% if store.show_branding %}
                        <div class="powered-by">
                            {% set shopkit_logo = store.dark_mode ? 'white.png' : 'black.png' %}
                            {{ 'lang.storefront.layout.footer.poweredby'|t }}<br><a href="https://shopk.it/?utm_source={{ store.username }}&amp;utm_medium=referral&amp;utm_campaign=Shopkit-Stores-Branding" title="Powered by Shopkit e-commerce" target="_blank" rel="nofollow"><img src="{{ assets_url('assets/frontend/img/logo-shopkit-' ~ shopkit_logo) }}" alt="Powered by Shopkit e-commerce" title="Powered by Shopkit e-commerce" style="height:25px;" height="25" width="105"></a>
                        </div>
                    {% endif %}

                </div>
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
            <div class="modal fade" id="wishlist-modal" tabindex="-1" role="dialog" aria-labelledby="wishlist-modalLabel" aria-modal="true">
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="text-center">
                                {% if events.wishlist.added %}
                                    {{ icons('heart', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.wishlist.added'|t }}</h3>
                                {% elseif events.wishlist.removed %}
                                    {{ icons('heart', 'fa-4x fill') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.wishlist.removed'|t }}</h3>
                                {% endif %}
                            </div>
                        </div>
                        <div class="modal-footer justify-content-center">
                            <button type="button" class="btn _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.keep_buying'|t }}</button>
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
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">

                                {% if events.cart.stock_qty or events.cart.stock_sold_single or events.cart.no_stock or events.cart.min_quantity or events.cart.max_quantity %}

                                    {% if events.cart.stock_qty %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h3 class="margin-top">{{ 'lang.storefront.layout.events.cart.not_enough_stock'|t }}</h3>
                                    {% endif %}
                                    {% if events.cart.stock_sold_single %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="margin-top">{{ 'lang.storefront.layout.events.cart.stock_sold_single'|t }} <strong>{{ events.cart.stock_sold_single }}</strong></h4>
                                    {% endif %}
                                    {% if events.cart.no_stock %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h3 class="margin-top">{{ 'lang.storefront.layout.events.cart.products_without_stock'|t }}</h3>
                                    {% endif %}
                                    {% if events.cart.min_quantity %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="margin-top"><strong>{{ events.cart.min_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.min_quantity'|t|format(events.cart.min_quantity_value) }}</h4>
                                    {% endif %}
                                    {% if events.cart.max_quantity %}
                                        {{ icons('ban', 'fa-4x') }}
                                        <h4 class="margin-top"><strong>{{ events.cart.max_quantity }}</strong>: {{ 'lang.storefront.layout.events.cart.max_quantity'|t|format(events.cart.max_quantity_value) }}</h4>
                                    {% endif %}

                                {% else %}

                                    {% if events.cart.error %}
                                        {{ icons('times', 'fa-4x') }}
                                        <h3 class="margin-top">{{ 'lang.storefront.layout.events.cart.error'|t }}</h3>
                                    {% elseif events.cart.updated %}
                                        {{ icons('sync', 'fa-4x') }}
                                        <h3 class="margin-top">{{ 'lang.storefront.layout.events.cart.updated'|t }}</h3>
                                    {% elseif events.cart.session_updated_items or events.cart.session_not_updated_items or events.cart.session_updated %}
                                        {{ icons('sync', 'fa-4x') }}
                                        <h3 class="margin-top">{{ 'lang.storefront.layout.events.cart.updated'|t }}</h3>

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
                                    {% endif %}

                                {% endif %}

                            </div>
                        </div>

                        <div class="modal-footer justify-content-center">
                            {% if events.cart.added or events.cart.session_updated_items or events.cart.session_not_updated_items %}
                                <button type="button" class="btn _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }}" data-dismiss="modal">{{ 'lang.storefront.layout.button.keep_buying'|t }}</button>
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
                    console.log('{{ events.cart.added  }}');
                    console.log('{{ not (events.cart.added or events.cart.deleted) }}');
                    {% if not (events.cart.added or events.cart.deleted) %}
                        $('#cart-modal').modal('show');
                    {% else %}
                        setTimeout(function() {
                            var event = "{{ events.cart.added ? 'cart-added' : 'cart-deleted' }}";
                            $('[href*="offcanvas-cart"]').first().trigger('click');

                            $('.callout-'+ event).removeClass('hidden');

                            setTimeout(function() {
                                $('#offcanvas-cart .offcanvas-close').trigger('click');
                                $('.callout-'+ event).addClass('hidden');
                            }, 10000);
                        }, 5);
                    {% endif %}
                });
            </script>
        {% endif %}

        {% if events.unsubscribe %}
            <div class="modal fade" id="unsubscribe-modal" tabindex="-1" role="dialog" aria-labelledby="unsubscribe-modalLabel" aria-modal="true">
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">
                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="text-center">
                                {{ icons('envelope', 'fa-4x') }}

                                <h3 class="margin-top">{{ 'lang.storefront.layout.events.unsubscribe_title'|t }}</h3>
                                <p>{{ 'lang.storefront.layout.events.unsubscribe_text'|t }}</p>
                            </div>
                        </div>
                        <div class="modal-footer justify-content-center">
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
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.payment_status.success is same as (true) %}
                                    {{ icons('check', 'fa-4x text-success') }}
                                {% elseif events.payment_status.success is same as (false) %}
                                    {{ icons('times', 'fa-4x') }}
                                {% else %}
                                    {{ icons('check', 'fa-4x') }}
                                {% endif %}

                                <h3 class="margin-top">{{ events.payment_status.message }}</h3>
                            </div>
                        </div>

                        <div class="modal-footer justify-content-center">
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
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.contact_form_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.contact_form_success.title'|t }}</h3>
                                    <p>{{ 'lang.storefront.layout.events.contact_form_success.text'|t }}</p>
                                {% endif %}

                                {% if events.contact_form_errors %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.contact_form_error'|t }}</h3>
                                    <p>{{ events.contact_form_errors }}</p>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer justify-content-center">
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
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.return_form_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.return_form_success.title'|t }}</h3>
                                    <p>{{ 'lang.storefront.layout.events.return_form_success.text'|t }}</p>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer justify-content-center">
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
            <div class="modal fade" id="contact-modal" tabindex="-1" role="dialog" aria-labelledby="contact-modalLabel" aria-modal="true">
                <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                    <div class="modal-content">

                        <div class="modal-body">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                            <div class="text-center">
                                {% if events.return_cancel_success %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.return_cancel_success'|t }}</h3>
                                {% elseif events.return_cancel_errors %}
                                    {{ icons('envelope', 'fa-4x') }}
                                    <h3 class="margin-top">{{ 'lang.storefront.layout.events.return_cancel_errors'|t }}</h3>
                                {% endif %}
                            </div>
                        </div>

                        <div class="modal-footer justify-content-center">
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

        <div class="modal fade" id="user-geolocation-modal" role="dialog" aria-labelledby="user-geolocation-modalLabel" aria-modal="true">
            <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
                <div class="modal-content">
                    {{ form_open(site_url('user_location'), { 'method' : 'post' }) }}
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
                            <h3 class="user-geolocation-modal-choose-country-region">{{ 'lang.storefront.layout.modals.geolocation.choose_country'|t }}</h3>
                        </div>
                        <div class="modal-body">
                            <p><span class="flag-icon user-geolocation-modal-flag"></span> <span class="user-geolocation-modal-flag-ask-country">{{ 'lang.storefront.layout.modals.geolocation.ask_country'|t }}</span></p>
                            <div class="has-float-label">
                                <select name="user-geolocation-modal-select-country" id="user-geolocation-modal-select-country" class="select2-noSearch form-control">
                                    {% for key, country in countries %}
                                        <option value="{{ key }}">{{ country }}</option>
                                    {% endfor %}
                                </select>
                            </div>
                        </div>
                        <div class="modal-footer justify-content-center">
                            <button type="button" class="btn _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }} user-geolocation-modal-cancel" data-dismiss="modal">{{ 'lang.storefront.layout.button.cancel'|t }}</button>
                            <button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} user-geolocation-modal-change-country-region">{{ 'lang.storefront.layout.modals.geolocation.button.change_country'|t }}</button>
                        </div>
                    {{ form_close() }}
                </div>
            </div>
        </div>

        {% if current_page != 'product' %}
        <div class="quickViewModal modal fade" id="quickViewModal">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <button class="close" data-dismiss="modal">&times;</button>
                    <div class="row">

                        <div class="col-lg-6 col-12 margin-bottom-visible-xs">
                            <div class="product-images">
                                <div class="product-gallery-slider-quickview" data-product-images>
                                    <div class="product-zoom" data-image="">
                                        <img src="" alt="">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-6 col-12">
                            <div class="product-summery product-summery-quickview">
                                <h3 class="product-title" data-product-title>{{ 'lang.storefront.account.orders.order.product.title'|t }}</h3>
                                <div class="product-price price" data-product-price>
                                    <span class="data-product-price price"></span> &nbsp; <del class="product-price-promo promo-price"></del>
                                </div>
                                {{ form_open_cart('', { 'class' : 'add-cart margin-top' }) }}
                                    <div data-product-campaign></div>
                                    <div class="product-variations" data-product-options>
                                        <table>
                                            <thead class="sr-only"><tr><th>{{ 'lang.storefront.layout.product.quantity'|t }}</th></tr></thead>
                                            <tbody>
                                                <tr class="quantity">
                                                    <td class="label"><span>{{ 'lang.storefront.layout.product.quantity'|t }}</span></td>
                                                    <td class="value">
                                                        <div class="product-quantity {{ product.stock.stock_sold_single ? 'hintT-bottom' }}" {% if product.stock.stock_sold_single %} data-hint="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
                                                            <span class="qty-btn minus">{{ icons('minus') }}</span>
                                                            <input type="text" name="qtd" class="input-qty" value="1">
                                                            <span class="qty-btn plus">{{ icons('plus') }}</span>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                            <caption class="sr-only">{{ 'lang.storefront.layout.product.quantity'|t }}</caption>
                                        </table>
                                    </div>
                                    <div class="product-buttons">
                                        <a href="#" class="btn btn-icon btn-wishlist" data-product-button-wishlist>{{ icons('heart') }}</a>
                                        <a href="#" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}" data-product-button-cart>{{ icons('cart-plus') }} Adicionar<span class="d-none d-sm-inline"> ao carrinho</span></a>
                                    </div>
                                {{ form_close() }}
                                <div class="product-description margin-bottom" data-product-description>
                                    <p></p>
                                </div>
                                <div class="product-meta mb-0" data-product-meta>
                                    <h3 class="product-meta-title">{{ 'lang.storefront.layout.product.characteristics'|t }}</h3>
                                    <table>
                                        <thead class="sr-only"><tr><th>{{ 'lang.storefront.layout.product.characteristics'|t }}</th></tr></thead>
                                        <tbody><tr><td></td></tr></tbody>
                                        <caption class="sr-only">{{ 'lang.storefront.layout.product.characteristics'|t }}</caption>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
        {% endif %}

        {# End Events #}

        <div id="fb-root"></div>

        <script>
            {% if store.custom_js %}
                //Custom JS
                {{ store.custom_js }}
            {% endif %}
        </script>

        <script>
            var store_currency = '{{ store.currency }}';
            var current_page = '{{ current_page }}';
        </script>

        <script src="{{ store.assets.plugins }}"></script>
        <script src="{{ store.assets.scripts }}"></script>

        {{ footer_content }}

        <div id="google_translate_element"></div>

    </body>
</html>

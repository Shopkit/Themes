{#
Description: Search Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set show_search_filters = store.theme_options.show_search_filters == 'show' ? '' : 'hidden' %}

    {#  Setup order #}
    {% set order_options = { 'relevance' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}
    {% set query_order = get.order_by %}

    {% if not get.order_by in order_options|keys %}
        {% if not get %}
            {% set get = [] %}
        {% endif %}
        {% set get = get|merge({'order_by': store.theme_options.search_default_order}) %}
    {% endif %}

    {% set custom_fields_param = '' %}

    {% if get.filter_custom_fields %}
        {% set custom_fields_param = 'custom_fields:' ~ get.filter_custom_fields|split('|')|join(' custom_fields:') %}
    {% endif %}

    {% set search = products("search order:#{get.order_by} limit:#{products_per_page_catalog} price:[#{get.filter_price_min},#{get.filter_price_max}] tag:#{get.filter_tags} brand:#{get.filter_brands} category:#{get.filter_categories} stock:#{get.filter_stock} promo:#{get.filter_promo} new:#{get.filter_new} rating:#{get.filter_rating} #{custom_fields_param}") %}
    {% set search_default = products("search order:#{get.order_by} limit:#{products_per_page_catalog}") %}

    {% set total_products = search_default.total_results %}
    {% set cur_page = (pagination_segment / products_per_page_catalog) + 1 %}
    {% set cur_page_from = pagination_segment + 1 %}
    {% set cur_page_to = (cur_page * products_per_page_catalog) < search_default.total_results ? cur_page * products_per_page_catalog : search_default.total_results %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.search.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.search.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding pt-0">

        <div class="shop-toolbar border-bottom">
            <div class="{{ layout_container }}">
                <div class="row">

                    <div class="shop-toolbar-search d-flex flex-wrap justify-content-between col-12">
                        <div class="search-message">
                            {% if search_default.results %}
                                {{ 'lang.storefront.search.results'|t([cur_page_from, cur_page_to, total_products, search.query]) }}
                            {% else %}
                                {{ 'lang.storefront.search.results.variant'|t([search.total_results, search.query]) }}
                            {% endif %}
                        </div>

                        {% if search_default.results %}
                            <ul class="shop-toolbar-controls">
                                <li>
                                    <div class="product-sorting">
                                        <select class="select2-noSearch">
                                            {% for order_option, order_title in order_options %}
                                                <option value="{{ order_option }}" {{ order_option == get.order_by ? 'selected' }}>{{ order_title }}</option>
                                            {% endfor %}
                                        </select>
                                        <div>
                                            {{ icons('caret-down') }}
                                        </div>
                                    </div>
                                </li>
                                <li>
                                    <div class="product-column-toggle d-none d-lg-flex">
                                        <button class="toggle hintT-top d-none d-xl-block" data-hint="{{ 'lang.storefront.macros.filters.columns'|t(['5']) }}" data-column="5">{{ icons('grid') }}</button>
                                        <button class="toggle active hintT-top" data-hint="{{ 'lang.storefront.macros.filters.columns'|t(['4']) }}" data-column="4">{{ icons('table') }}</button>
                                        <button class="toggle hintT-top" data-hint="{{ 'lang.storefront.macros.filters.columns'|t(['3']) }}" data-column="3">{{ icons('grid-large') }}</button>
                                    </div>
                                </li>
                                <li class="{{ show_search_filters }}">
                                    <a class="product-filter-toggle" href="#product-filter">{{ icons('sliders') }} {{ 'lang.storefront.macros.filters.title'|t }}&nbsp;<span class="count small text-muted">{{ active_filters_count }}</span></a>
                                </li>
                            </ul>
                        {% endif %}
                    </div>

                </div>
            </div>
        </div>

        <div class="section section-products-container">
            <div class="{{ layout_container }}">
                {% if search_default.results %}
                    <div class="section-products">
                        <div class="row">

                            <div id="product-filter" class="offcanvas-mobile offcanvas-filters-mobile product-filter col-lg-3 col-12 {{ show_search_filters }}">
                                <div class="inner">
                                    {{ generic_macros.filters_list(null, null, null, null, get) }}
                                </div>
                            </div>

                    {% if search.results %}

                            <div class="col-12">
                                <div id="shop-products" class="products row row-cols-{{ mobile_products_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ products_per_row }}">
                                    {% for product in search.results %}
                                        <div class="col">
                                            {{ generic_macros.product_list(store, product) }}
                                        </div>
                                    {% endfor %}
                                </div>

                                {% if pagination_segment %}
                                    <div class="margin-top-lg justify-content-center">
                                        {{ pagination("search limit:#{products_per_page_catalog} price:[#{get.filter_price_min},#{get.filter_price_max}] tag:#{get.filter_tags} brand:#{get.filter_brands} category:#{get.filter_categories} stock:#{get.filter_stock} promo:#{get.filter_promo} new:#{get.filter_new} rating:#{get.filter_rating} #{custom_fields_param}") }}
                                    </div>
                                {% else %}
                                    <div class="row no-gutters justify-content-center margin-top-lg">
                                        <a href="#" class="home-load-more hidden btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".section" data-order="{{ get.order_by|e }}" data-pool="search_db" data-q="{{ get.q|e }}" data-price_filter="{{ (get.filter_price_min ~ '|' ~ get.filter_price_max)|e }}" data-tag="{{ get.filter_tags|e }}" data-brand="{{ get.filter_brands|e }}" data-category="{{ get.filter_categories|e }}" data-stock="{{ get.filter_stock|e }}" data-promo="{{ get.filter_promo|e }}" data-rating="{{ get.filter_rating|e }}" data-custom_fields="{{ get.filter_custom_fields|e }}" data-limit="{{ products_per_page_catalog }}" data-products_per_row="{{ products_per_row }}" data-page="2" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
                                    </div>
                                {% endif %}
                            </div>
                        </div>
                    </div>

                    {% else %}
                            <div id="shop-products" class="products no-products">
                                <p>{{ 'lang.storefront.macros.filters.no_filter'|t }}</p>
                            </div>
                        </div>
                    </div>
                    {% endif %}
                {% else %}
                    <div id="shop-products" class="products no-products">
                        <p>{{ 'lang.storefront.product_list.no_products'|t }}</p>
                    </div>
                {% endif %}
            </div>
        </div>

    </div>

{% endblock %}

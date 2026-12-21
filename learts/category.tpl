{#
Description: Product category page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {#  Parent category #}
    {% if category.is_parent %}
        {% set parent_category = category %}
        {% set is_parent = true %}

        {% if category.parent %}
            {% set main_parent = category(category.parent) %}
        {% else %}
            {% set main_parent = category %}
        {% endif %}
    {% else %}
        {% set parent_category = category(category.parent) %}
        {% set main_parent = category(parent_category.parent) ?: parent_category %}
    {% endif %}

    {#  Setup order #}
    {% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}
    {% set query_order = get.order_by %}

    {% if not get.order_by in order_options|keys %}
        {% if not get %}
            {% set get = [] %}
        {% endif %}
        {% set get = get|merge({'order_by': store.category_default_order|default('position')}) %}
    {% endif %}

    {% set category_param = category.id %}

    {% if get.filter_categories %}
        {% set category_param = get.filter_categories %}
    {% endif %}

    {% set custom_fields_param = '' %}

    {% if get.filter_custom_fields %}
        {% set custom_fields_param = 'custom_fields:' ~ get.filter_custom_fields|split('|')|join(' custom_fields:') %}
    {% endif %}

    {% set products = products("order:#{get.order_by} category:[#{category_param}] limit:#{products_per_page_catalog} price:[#{get.filter_price_min},#{get.filter_price_max}] tag:#{get.filter_tags} brand:#{get.filter_brands} stock:#{get.filter_stock} promo:#{get.filter_promo} new:#{get.filter_new} rating:#{get.filter_rating} #{custom_fields_param}") %}
    {% set products_default = products("order:#{get.order_by} category:#{category.id} limit:#{products_per_page_catalog}") %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ category.title }}</h1>
                        <h2 class="sr-only">{{ category.title }}</h2>
                        {% if category.description %}
                            <div>{{ category.description }}</div>
                        {% endif %}
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            {% if main_parent and main_parent.id != category.id %}
                                <li class="breadcrumb-item"><a href="{{ main_parent.url }}">{{ main_parent.title }}</a></li>
                            {% endif %}
                            {% if category.id != parent_category.id and parent_category.is_parent and parent_category.is_child %}
                                <li class="breadcrumb-item"><a href="{{ parent_category.url }}">{{ parent_category.title }}</a></li>
                            {% endif %}
                            <li class="breadcrumb-item active">{{ category.title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding pt-0">

        {% if products_default %}
            <div class="shop-toolbar border-bottom">
                <div class="{{ layout_container }}">
                    <div class="row">
                        <div class="col-12 shop-toolbar-inner">
                            {{ generic_macros.filters_control(get, order_options) }}
                        </div>
                    </div>
                </div>
            </div>
        {% endif %}

        <div class="section section-products-container">
            <div class="{{ layout_container }}">
                {% if products_default %}
                    <div class="section-products">
                        <div class="row">

                            <div id="product-filter" class="offcanvas-mobile offcanvas-filters-mobile product-filter col-lg-3 col-12">
                                <div class="inner">
                                    {{ generic_macros.filters_list(category, null, null, null, get) }}
                                </div>
                            </div>

                    {% if products %}

                            <div class="col-12">
                                <div id="shop-products" class="products row row-cols-{{ mobile_products_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ products_per_row }}">
                                    {% for product in products %}
                                        <div class="col">
                                            {{ generic_macros.product_list(store, product) }}
                                        </div>
                                    {% endfor %}
                                </div>

                                {% if pagination_segment %}
                                    <div class="margin-top-lg justify-content-center">
                                        {{ pagination("category:#{category.id} limit:#{products_per_page_catalog} price:[#{get.filter_price_min},#{get.filter_price_max}] tag:#{get.filter_tags} brand:#{get.filter_brands} stock:#{get.filter_stock} promo:#{get.filter_promo} new:#{get.filter_new} rating:#{get.filter_rating} #{custom_fields_param}") }}
                                    </div>
                                {% else %}
                                    <div class="row no-gutters justify-content-center margin-top-lg">
                                        <a href="#" class="home-load-more hidden btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".section" data-order="{{ get.order_by|e }}" data-price_filter="{{ (get.filter_price_min ~ '|' ~ get.filter_price_max)|e }}" data-tag="{{ get.filter_tags|e }}" data-brand="{{ get.filter_brands|e }}" data-category="{{ category.id }}" data-stock="{{ get.filter_stock|e }}" data-promo="{{ get.filter_promo|e }}" data-rating="{{ get.filter_rating|e }}" data-custom_fields="{{ get.filter_custom_fields|e }}" data-limit="{{ products_per_page_catalog }}" data-products_per_row="{{ products_per_row }}" data-page="2" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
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

                {% elseif is_parent and parent_category.children %}

                    {% set sub_categories = categories("parent:#{parent_category.id} limit:#{categories_per_page}") %}

                    <div id="shop-categories" class="categories row row-cols-{{ mobile_categories_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ categories_per_row }}">
                        {% for category in sub_categories %}
                            <div class="col">
                                {{ generic_macros.category_list(category) }}
                            </div>
                        {% endfor %}
                    </div>

                    <div class="margin-top-lg justify-content-center">
                        {{ pagination("categories parent:#{parent_category.id} limit:#{categories_per_page}") }}
                    </div>

                {% else %}

                    <div id="shop-products" class="products no-products">
                        <p>{{ 'lang.storefront.category.no_products'|t }}.</p>
                    </div>

                {% endif %}

            </div>
        </div>

    </div>

{% endblock %}

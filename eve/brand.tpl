{#
Description: Product brand page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h1>{{ brand.title }}</h1>
        <ol class="breadcrumb">
            <li>
                <a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a>
            </li>
            <li>
                <a href="{{ site_url('brands') }}"><span>{{ 'lang.storefront.brand.title'|t }}</span></a>
            </li>
            <li class="active">
                <a href="{{ brand.url }}"><span>{{ brand.title }}</span></a>
            </li>
        </ol>
    </section>

    {#  Setup order #}
    {% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

    {% if not get.order_by in order_options|keys %}
        {% set get = {'order_by': store.category_default_order|default('position')} %}
    {% endif %}

    {% set products = products("order:#{get.order_by} brand:#{brand.id} limit:#{products_per_page_catalog}") %}

    {% if products %}
        <section class="filter-bar">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-md-6">
                    </div>
                    <div class="col-md-6">
                        {{ generic_macros.order_by(get, order_options, brand.url ~ '?') }}
                    </div>
                </div>
            </div>
        </section>
    {% endif %}

    <main class="content">
        <section class="product-list-container">
            <div class="{{ layout_container }}">

                <div class="row row-spacing">
                    <div class="col-sm-9">

                        {% if brand.description %}
                            <h2 class="margin-top-0">{{ brand.title }}</h2>
                            <p class="margin-top-sm">{{ brand.description|nl2br }}</p>

                            {% if brand.brand_url %}
                                <div class="margin-top-sm"><a href="{{ brand.brand_url }}" target="_blank">{{ brand.brand_url }}</a></div>
                            {% endif %}
                        {% endif %}

                        {% if brand.manufacturer or brand.responsible or brand.importer %}
                            <div class="gpsr-brand-content well well-default {{ store.theme_options.well_default_shadow }} margin-top">
                                <div class="margin-bottom">{{ 'lang.storefront.product.tab.gpsr.title'|t }}</div>

                                {% if brand.manufacturer %}
                                    <div>{{ brand.manufacturer|nl2br }}</div>
                                {% endif %}

                                {% if brand.responsible %}
                                    <hr>
                                    <div>{{ brand.responsible|nl2br }}</div>
                                {% endif %}

                                {% if brand.importer %}
                                    <hr>
                                    <div>{{ brand.importer|nl2br }}</div>
                                {% endif %}
                            </div>
                        {% endif %}
                    </div>
                </div>

                <div class="row row-spacing">

                    <div class="col-xs-12 col-spacing">
                        <div class="row row-spacing">

                            {% if products %}
                                {% for product in products %}
                                    <div class="col-xs-{{ mobile_products_per_row }} col-sm-6 col-md-4 col-lg-6 col-md-4 col-lg-{{ 12 / products_per_row }} col-spacing">
                                        {{ generic_macros.product_list(product) }}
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

                                <div class="col-xs-12">
                                    <nav class="text-center">
                                        {{ pagination("brand:#{brand.id} limit:#{products_per_page_catalog}") }}
                                    </nav>
                                </div>

                            {% else %}

                                <div class="col-xs-12">
                                    <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.brand.no_products'|t }}</h3>
                                </div>

                            {% endif %}

                        </div>
                    </div>

                </div>
            </div>
        </section>
    </main>

{% endblock %}

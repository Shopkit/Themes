{#
Description: Product tag page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h1>{{ tag.title }}</h1>
        <h2 class="sr-only">{{ tag.title }}</h2>
        <ol class="breadcrumb">
            <li>
                <a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a>
            </li>
            <li class="active">
                <a href="{{ tag.url }}"><span>{{ tag.title }}</span></a>
            </li>
        </ol>
    </section>

    {#  Setup order #}
    {% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

    {% if not get.order_by in order_options|keys %}
        {% set get = {'order_by': store.category_default_order|default('position')} %}
    {% endif %}

    {% set products = products("order:#{get.order_by} tag:#{tag.handle} limit:#{products_per_page_catalog}") %}

    {% if products %}
        <section class="filter-bar">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-md-6">
                    </div>
                    <div class="col-md-6">
                        {{ generic_macros.order_by(get, order_options, tag.url ~ '?') }}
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

                        {% if tag.description %}
                            <h2 class="margin-top-0">{{ tag.title }}</h2>
                            <p class="margin-bottom">{{ tag.description }}</p>
                        {% endif %}
                    </div>
                </div>

                <div class="row row-spacing">

                    <div class="col-xs-12">
                        <div class="row row-spacing">

                            {% if products %}
                                {% for product in products %}
                                    <div class="col-xs-{{ mobile_products_per_row }} col-sm-6 col-md-4 col-lg-{{ 12 / products_per_row }} col-spacing">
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
                                        {{ pagination("tag:#{tag.handle} limit:#{products_per_page_catalog}") }}
                                    </nav>
                                </div>

                            {% else %}

                                <div class="col-xs-12">
                                    <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.tag.no_products'|t }}</h3>
                                </div>

                            {% endif %}

                        </div>
                    </div>

                </div>
            </div>
        </section>
    </main>

{% endblock %}

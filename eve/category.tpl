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

    {% set category_total_products = (category.id == parent_category.id) ? parent_category.total_products : category.total_products %}

    {% set total_products = category_total_products %}
    {% set cur_page = (pagination_segment / products_per_page_catalog) + 1 %}
    {% set cur_page_from = pagination_segment + 1 %}
    {% set cur_page_to = (cur_page * products_per_page_catalog) < category_total_products ? cur_page * products_per_page_catalog : category_total_products %}

    <section class="int-header">
        <h1>{{ category.title }}</h1>
        <ol class="breadcrumb">
            <li>
                <a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a>
            </li>
            {% if main_parent and main_parent.id != category.id %}
                <li>
                    <a href="{{ main_parent.url }}"><span>{{ main_parent.title }}</span></a>
                </li>
            {% endif %}
            {% if category.id != parent_category.id and parent_category.is_parent and parent_category.is_child %}
                <li>
                    <a href="{{ parent_category.url }}"><span>{{ parent_category.title }}</span></a>
                </li>
            {% endif %}
            <li class="active">
                <a href="{{ category.url }}"><span>{{ category.title }}</span></a>
            </li>
        </ol>
    </section>

    {#  Setup order #}
    {% set order_options = { 'position' : 'lang.storefront.layout.order_options.position'|t, 'title' : 'lang.storefront.layout.order_options.title'|t, 'newest' : 'lang.storefront.layout.order_options.newest'|t, 'sales' : 'lang.storefront.layout.order_options.sales'|t, 'price_asc' : 'lang.storefront.layout.order_options.price_asc'|t, 'price_desc' : 'lang.storefront.layout.order_options.price_desc'|t, 'stock_desc' : 'lang.storefront.layout.order_options.stock_desc'|t, 'stock_asc' : 'lang.storefront.layout.order_options.stock_asc'|t, 'rating' : 'lang.storefront.layout.order_options.rating'|t } %}

    {% if not get.order_by in order_options|keys %}
        {% set get = {'order_by': store.category_default_order|default('position')} %}
    {% endif %}

    {% set products = products("order:#{get.order_by} category:#{category.id} limit:#{products_per_page_catalog}") %}

    {% if products %}
        <section class="filter-bar">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="filter-bar-inner">
                        <div class="col-md-8">
                            <span class="display-result">{{ 'lang.storefront.category.results'|t([cur_page_from, cur_page_to, total_products]) }}</span>
                        </div>
                        <div class="col-md-4">
                            {{ generic_macros.order_by(get, order_options, category.url ~ '?') }}
                        </div>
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

                        {% if category.description %}
                            <h2 class="margin-top-0">{{ category.title }}</h2>
                            <p class="margin-bottom">{{ category.description }}</p>
                        {% endif %}
                    </div>
                </div>

                <div class="row row-spacing">
                    <div class="col-md-3 col-sm-12 col-spacing">
                        <nav>
                            <div class="categories">
                                <div class="panel-group well-featured {{ store.theme_options.well_featured_shadow }}" id="accordion">

                                    {% for products_category in categories %}
                                        <div class="panel panel-default">
                                            <div class="panel-heading" id="category_{{ products_category.handle }}">
                                                {% if products_category.children %}
                                                    <h3 class="panel-title">
                                                        <a class="collapsed text-uppercase" role="button" data-parent="#accordion" data-toggle="collapse" href="#category_{{ products_category.id }}"  data-href="{{ products_category.url }}" aria-expanded="false" aria-controls="category_{{ products_category.id }}">{{ products_category.title }}</a>
                                                    </h3>
                                                {% else %}
                                                    <h3 class="panel-title">
                                                        <a class="text-uppercase" role="button" data-parent="#accordion" href="{{ products_category.url }}">{{ products_category.title }}</a>
                                                    </h3>
                                                {% endif %}
                                            </div>
                                            {% if products_category.children %}
                                                <div id="category_{{ products_category.id }}" class="panel-collapse collapse {{ (category.parent == products_category.id or category.id == products_category.id) ? 'in' }}" role="tabpanel" aria-labelledby="category_{{ products_category.handle }}">
                                                    <div class="panel-body">
                                                        <ul>
                                                        {% for sub_category in products_category.children %}
                                                            <li class="{{ (category.id == sub_category.id) ? 'active' }} {{ 'menu-' ~ sub_category.handle }}">

                                                                {% if sub_category.children %}
                                                                    <a data-toggle="collapse" target="{{ '#sub_category_' ~ sub_category.id }}" href="{{ '#sub_category_' ~ sub_category.id }}" data-href="{{ sub_category.url }}" aria-expanded="{{ (category.parent == sub_category.id or category.id == sub_category.id) ? 'true': 'false' }}">{{ sub_category.title }}</a>

                                                                    <ul id="sub_category_{{ sub_category.id }}" class="nav-sub-subcategories collapse {{ (category.parent == sub_category.id or category.id == sub_category.id) ? 'in' }}">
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
                                                    </div>
                                                </div>
                                            {% endif %}
                                        </div>
                                    {% endfor %}

                                </div>
                            </div>
                        </nav>
                    </div>

                    <div class="col-xs-12 col-md-9 col-spacing">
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
                                        {{ pagination("category:#{category.id} limit:#{products_per_page_catalog}") }}
                                    </nav>
                                </div>
                            {% elseif is_parent and parent_category.children %}

                                {% for category in parent_category.children %}
                                    <div class="col-xs-{{ 12 / mobile_categories_per_row }} col-sm-3 col-md-{{ 12 / categories_per_row }} col-spacing">
                                        {{ generic_macros.category_list(category) }}
                                    </div>

                                    {% if loop.index0 % categories_per_row == (categories_per_row - 1) %}
                                        <div class="clearfix hidden-xs"></div>
                                    {% endif %}

                                    {% if mobile_categories_per_row == 2 and (loop.index % 2 == 0) %}
                                        <div class="clearfix visible-xs"></div>
                                    {% endif %}
                                {% endfor %}

                            {% else %}

                                <div class="col-xs-12">
                                    <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.category.no_products'|t }}</h3>
                                </div>

                            {% endif %}

                        </div>
                    </div>

                </div>
            </div>
        </section>
    </main>

{% endblock %}

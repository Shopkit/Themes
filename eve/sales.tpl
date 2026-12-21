{#
Description: Promotions Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h1>{{ store.page.sales.title }}</h1>
        <h2 class="sr-only">{{ store.page.sales.title }}</h2>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ store.page.sales.title }}</li>
        </ol>
    </section>

    <main class="content">
        <section class="product-list-container">
            <div class="{{ layout_container }}">

                {% if store.page.sales.content %}
                    <div class="row row-spacing">
                        <div class="col-sm-12">
                            <div class="pages-content margin-bottom-lg">
                                {{ store.page.sales.content }}
                            </div>
                        </div>
                    </div>
                {% endif %}

                <div class="row row-spacing">
                    {% for product in products("on_sale limit:#{products_per_page_catalog}") %}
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

                    {% else %}
                        <div class="col-xs-12">
                            <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.product_list.no_products'|t }}</h3>
                        </div>
                    {% endfor %}

                </div>

                <div class="row row-spacing">
                    <div class="col-sm-12">
                        <nav class="text-center">
                            {{ pagination("on_sale limit:#{products_per_page_catalog}") }}
                        </nav>
                    </div>
                </div>

            </div>
        </section>
    </main>

{% endblock %}

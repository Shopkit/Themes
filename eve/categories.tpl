{#
Description: Categories list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set categories = categories("limit:#{categories_per_page}") %}

    <section class="int-header">
        <h1>{{ 'lang.storefront.categories.title'|t }}</h1>
        <h2 class="sr-only">{{ 'lang.storefront.categories.title'|t }}</h2>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ 'lang.storefront.categories.title'|t }}</li>
        </ol>
    </section>

    <main class="content">
        <section class="category-list-container">
            <div class="{{ layout_container }}">

                <div class="row row-spacing">

                    {% for category in categories %}
                        <div class="col-xs-{{ 12 / mobile_categories_per_row }} col-sm-3 col-md-{{ 12 / categories_per_row }} col-spacing">
                            {{ generic_macros.category_list(category, false) }}
                        </div>

                        {% if loop.index0 % categories_per_row == (categories_per_row - 1) %}
							<div class="clearfix hidden-xs"></div>
						{% endif %}

                        {% if mobile_categories_per_row == 2 and (loop.index % 2 == 0) %}
                            <div class="clearfix visible-xs"></div>
                        {% endif %}

                    {% else %}
                        <div class="col-xs-12">
                            <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.categories.no_categories'|t }}</h3>
                        </div>
                    {% endfor %}

                </div>

                <div class="row row-spacing">
                    <div class="col-sm-12">
                        <nav class="text-center">
                            {{ pagination("categories limit:#{categories_per_page}") }}
                        </nav>
                    </div>
                </div>

            </div>
        </section>
    </main>

{% endblock %}

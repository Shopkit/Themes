{#
Description: Categories list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set categories = categories("limit:#{categories_per_page}") %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.categories.title'|t }}</h1>
                        <h2 class="sr-only">{{ 'lang.storefront.categories.title'|t }}</h2>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.categories.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">

            <div id="shop-categories" class="categories row row-cols-{{ mobile_categories_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ categories_per_row }}">
                {% for category in categories %}
                    <div class="col">
                        {{ generic_macros.category_list(category, false) }}
                    </div>
                {% endfor %}
            </div>

            <div class="margin-top-lg justify-content-center">
                {{ pagination("categories limit:#{categories_per_page}") }}
            </div>

        </div>
    </div>

{% endblock %}
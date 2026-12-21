{#
Description: Brands list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set brands = brands("order:#{store.brands_sorting} limit:#{brands_per_page}") %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.brands.title'|t }}</h1>
                        <h2 class="sr-only">{{ 'lang.storefront.brands.title'|t }}</h2>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.brands.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">

            <div class="brands row row-cols-lg-{{ brands_per_row }} row-cols-md-3 row-cols-sm-2 row-cols-{{ mobile_brands_per_row }}">
                {% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}
                {% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}
                {% for brand in brands %}
                    <div class="col">
                        <div class="brand {{ card_hover_effect }} {{ brand.image.video_url ? 'has-video' : '' }}">
                            <div class="{{ store.theme_options.card_shadow }}">
                                <div class="brand-thumb">
                                    <a href="{{ brand.url }}" class="image">{{ generic_macros.media_image(brand.image, brand.image[card_thumbnail_type], brand.title, 'lazy', 'data-src') }}</a>
                                </div>
                                <div class="brand-info">
                                    <h3 class="title"><a href="{{ brand.url }}">{{ brand.title }}</a></h3>
                                    <div class="brand-buttons">
                                        <a href="{{ brand.url }}" class="brand-button">{{ icons('plus') }}&nbsp;{{ 'lang.storefront.macros.button.explore'|t }}</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                {% else %}
                    <div class="col">
                        {{ 'lang.storefront.brands.no_brands'|t }}
                    </div>
                {% endfor %}
            </div>

            <div class="margin-top justify-content-center">
                {{ pagination("brands limit:#{brands_per_page}") }}
            </div>

        </div>
    </div>

{% endblock %}
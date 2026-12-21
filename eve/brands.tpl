{#
Description: Brands list page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set brands = brands("order:#{store.brands_sorting} limit:#{brands_per_page}") %}

    <section class="int-header">
        <h1>{{ 'lang.storefront.brands.title'|t }}</h1>
        <h2 class="sr-only">{{ 'lang.storefront.brands.title'|t }}</h2>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ 'lang.storefront.brands.title'|t }}</li>
        </ol>
    </section>

    <main class="content">
        <section class="brands-list-container brands">
            <div class="{{ layout_container }}">

                <div class="row row-spacing">

                    {% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}
                    {% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}
                    {% for brand in brands %}
                        <div class="col-xs-{{ 12 / mobile_brands_per_row }} col-sm-3 col-md-{{ 12 / brands_per_row }} col-spacing">
                            <article class="brand-box brand-id-{{ brand.id }} {{ card_hover_effect }} {{ brand.image.video_url ? 'has-video' : '' }}">

                                <div class="{{ store.theme_options.card_shadow }}">
                                    <figure>
                                        <a href="{{ brand.url }}">{{ generic_macros.media_image(brand.image, brand.image[card_thumbnail_type], brand.title, 'img-responsive lazy', 'data-src', 400, 400) }}</a>
                                    </figure>
                                    <h3 class="brand-name">
                                        <span></span>
                                        <a href="{{ brand.url }}">{{ brand.title }}</a>
                                    </h3>
                                </div>

                            </article>
                        </div>

                        {% if loop.index0 % brands_per_row == (brands_per_row - 1) %}
							<div class="clearfix hidden-xs"></div>
						{% endif %}

                        {% if mobile_brands_per_row == 2 and (loop.index % 2 == 0) %}
                            <div class="clearfix visible-xs"></div>
                        {% endif %}

                    {% else %}
                        <div class="col-xs-12">
                            <h3 class="margin-top-0 text-gray light">{{ 'lang.storefront.brands.no_brands'|t }}</h3>
                        </div>
                    {% endfor %}

                </div>

                <div class="row row-spacing">
                    <div class="col-sm-12">
                        <nav class="text-center">
                            {{ pagination("brands limit:#{brands_per_page}") }}
                        </nav>
                    </div>
                </div>

            </div>
        </section>
    </main>

{% endblock %}

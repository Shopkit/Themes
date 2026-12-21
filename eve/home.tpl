{#
Description: Home Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <h1 class="sr-only">{{ store_name }}</h1>

    <div {{ ('all' not in store.theme_options.gallery_location and 'home' not in store.theme_options.gallery_location) ? 'class="no-slide modify"' : 'id="intro" class="intro-effect-push"' }}>

        {{ generic_macros.gallery() }}

        <main class="content">
            <div class="content-inner">

                {% if categories and store.theme_options.home_num_categories > 0 %}
                    <section class="home-grids home-categories">
                        <div class="{{ layout_container }}">
                            <div class="row row-spacing">
                                <ul>
                                    {% for products_category in categories %}
                                        {% if loop.index0 < (store.theme_options.home_num_categories ? store.theme_options.home_num_categories : categories|length) %}
                                            <li class="{{ 'col-sm-' ~ (12 / store.theme_options.home_categories_per_row) }} col-spacing margin-bottom">
                                                <div class="category category-id-{{ products_category.id }} {{ products_category.image.video_url ? 'has-video' : '' }}">
                                                    <div class="description">
                                                        <h2>{{ products_category.title }}</h2>
                                                        <p><a href="{{ products_category.url }}" class="button {{ store.theme_options.home_categories_per_row > 3 ? 'btn-sm' : '' }} btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.home.category.button'|t }}</a></p>
                                                    </div>

                                                    <div class="extra-description">
                                                        {{ products_category.description }}
                                                    </div>

                                                    <div class="image">
                                                        {{ generic_macros.media_image(products_category.image, products_category.image.square, products_category.title|e_attr, 'lazy', 'data-src') }}
                                                    </div>
                                                </div>
                                            </li>
                                        {% endif %}
                                    {% endfor %}
                                </ul>
                            </div>
                        </div>
                    </section>
                {% endif %}

                {% if products("new") and store.products_per_page_home %}
                    <section class="home-products home-recent-products">
                        <div class="{{ layout_container }}">
                            <div class="row row-spacing">

                                    <div class="col-xs-12 col-spacing">
                                        <div class="title-box">
                                            <h2>{{ 'lang.storefront.home.new'|t }}</h2>
                                        </div>
                                    </div>

                                    {% for product in products("new limit:#{products_per_page_home}") %}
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
                            </div>
                        </div>
                    </section>
                {% endif %}

                {% if store.notice %}
                    <section class="home-lookbook home-store-notice small" {% if store.image_header_1 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_1 }});" {% endif %}>
                       <div>
                           <span class="h1 light">{{ store.notice }}</span>
                       </div>
                    </section>
                {% endif %}

                {% if products("featured") and store.products_per_page_home %}
                    <section class="home-products home-featured-products">
                        <div class="{{ layout_container }}">
                            <div class="row row-spacing">

                                    <div class="col-xs-12 col-spacing">
                                        <div class="title-box">
                                            <h2>{{ 'lang.storefront.home.featured'|t }}</h2>
                                        </div>
                                    </div>
                                    {% for product in products("featured limit:#{products_per_page_home}") %}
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
                            </div>
                        </div>
                    </section>
                {% endif %}

                <section class="home-lookbook home-catalog" {% if store.image_header_2 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_2 }});" {% endif %}>
                    <div>
                        <h4 class="text-uppercase">{{ 'lang.storefront.home.catalog.title'|t }}</h4>
                        <a href="{{ site_url('catalog') }}">{{ 'lang.storefront.home.catalog.button'|t }}</a>
                    </div>
                </section>

                {% if products("on_sale") and store.products_per_page_home %}
                    <section class="home-products home-onsale-products">
                        <div class="{{ layout_container }}">
                            <div class="row row-spacing">

                                    <div class="col-xs-12 col-spacing">
                                        <div class="title-box">
                                            <h2>{{ 'lang.storefront.home.sales'|t }}</h2>
                                        </div>
                                    </div>

                                    {% for product in products("on_sale limit:#{products_per_page_home}") %}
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
                            </div>
                        </div>
                    </section>
                {% endif %}

                {% if store.featured_blocks %}
                    <section class="featured-blocks">
                        <div class="{{ layout_container }}">
                            <div class="row">
                                {% for featured_block in store.featured_blocks %}
                                    <div class="{{ loop.first ? 'col-sm-offset-' ~ (12 - 4 * store.featured_blocks|length) / 2 }} col-sm-4 col-featured-block">
                                        <div class="featured-block">
                                            <div style="-webkit-mask-image: url('{{ featured_block.icon }}');mask-image: url('{{ featured_block.icon }}');"></div>
                                            <h4 class="bold">{{ featured_block.title }}</h4>
                                            <p>{{ featured_block.description }}</p>
                                        </div>
                                    </div>
                                {% endfor %}
                            </div>
                        </div>
                    </section>
                {% endif %}

                {% if apps.newsletter %}
                    <section class="home-lookbook newsletter" {% if store.image_header_3 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_3 }});" {% endif %}>
                        <div>
                            <h2 class="text-uppercase">{{ 'lang.storefront.form.newsletter.label'|t }}</h2>
                            <h3>{{ 'lang.storefront.home.block.newsletter.title'|t }}</h3>

                            <div class="wrapper">
                                <input type="email" name="email_newsletter" id="email_newsletter" required placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}">
                                <button type="button" class="submit-newsletter">{{ 'lang.storefront.form.newsletter.button'|t }}</button>
                            </div>
                        </div>
                    </section>
                {% endif %}

                {% set brands = brands("order:#{store.theme_options.home_brands_sorting} limit:6") %}
                {% if brands %}
                    <section class="brands-block">
                        <div class="{{ layout_container }}">
                            <h3>{{ 'lang.storefront.home.block.brands.title'|t }}</h3>
                            <div class="row">
                                {% for brand in brands %}
                                    <div class="col-xs-2 brand {{ brand.image.video_url ? 'has-video' : '' }}">
                                        <a href="{{ brand.url }}" class="img-frame">{{ generic_macros.media_image(brand.image, brand.image.thumb, brand.title, '', 'src', '', '', true) }}</a>
                                    </div>
                                {% endfor %}
                            </div>
                            <p class="small margin-top"><a href="{{ site_url('brands') }}" class="text-dark text-underline">{{ 'lang.storefront.brands.title'|t }}</a></p>
                        </div>
                    </section>
                {% endif %}

                {% set reviews = reviews("order:random limit:6") %}
                {% if apps.product_reviews and apps.product_reviews.product_reviews_block and reviews.reviews %}
                    {{ generic_macros.reviews_block(reviews) }}
                {% endif %}

            </div>
        </main>

        {% if apps.newsletter %}
            <div class="modal fade newsletter" id="newsletter-popup-modal">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal"><span aria-hidden="true">&times;</span><span class="sr-only">{{ 'lang.storefront.layout.button.close'|t }}</span></button>
                            <h4 class="modal-title">{{ 'lang.storefront.home.block.newsletter.title'|t }}</h4>
                        </div>
                        <div class="modal-body">
                            {% if store.description %}
                                <p>{{ store.description }}</p>
                            {% endif %}

                            <input type="email" name="email_newsletter" id="newsletter_email_modal" required placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}">
                            <button type="button" class="button btn-default {{ store.theme_options.button_default_shadow }} submit-newsletter" data-dismiss="modal">{{ 'lang.storefront.form.newsletter.button'|t }}</button>
                        </div>
                    </div>
                </div>
            </div>
        {% endif %}

    </div>

{% endblock %}

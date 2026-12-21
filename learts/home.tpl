{#
Description: Home Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <h1 class="sr-only">{{ store_name }}</h1>

    {% set categories = categories('limit:#{store.theme_options.home_num_categories}') %}

    {% if store.description %}
        <div class="section section-padding pt-0">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col">
                        <div class="margin-top d-block d-sm-none"></div>
                        <div class="about-us2">
                            <div class="inner">
                                <div class="col-lg-10 col-12 mx-auto">
                                    <h2 class="title title-decor">{{ 'lang.storefront.home.store_welcome'|t([store_name]) }}</h2>
                                </div>
                                <div class="col-xl-7 col-lg-8 col-12 mx-auto">
                                    <div class="desc">
                                        <p>{{ store.description }}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    {% endif %}

    {% if categories and store.theme_options.home_num_categories > 0 %}
        <div class="section section-padding pt-0">
            <div class="{{ layout_container }}">
                <div class="row row-cols-md-{{ store.theme_options.home_categories_per_row }} row-cols-sm-2 row-cols-2 justify-content-center">

                    {% for products_category in categories %}
                        {% if loop.index0 < (store.theme_options.home_num_categories ? store.theme_options.home_num_categories : 4) %}
                            <div class="col {{ not loop.last ? 'margin-bottom' }}">
                                <div class="category-banner4 category category-id-{{ products_category.id }} {{ products_category.image.video_url ? 'has-video' : '' }}">
                                    <a href="{{ products_category.url }}" class="inner">
                                        <div class="image">
                                            {{ generic_macros.media_image(products_category.image, products_category.image.square, products_category.title, 'lazy', 'data-src') }}
                                        </div>
                                        <div class="content">
                                            <h2 class="title">{{ products_category.title }}</h2>
                                        </div>
                                    </a>
                                </div>
                            </div>
                        {% endif %}
                    {% endfor %}

                </div>
            </div>
        </div>
    {% endif %}

    {% set random_product = random(products("featured order:random limit:10")|default(0)) %}

    {% if random_product %}
        <div class="section section-padding section-featured-product pt-0">

            <div class="{{ layout_container }}">
                <div class="row">

                    <div class="col-md-6 col-12 margin-bottom-visible-xs">
                        <div class="about-us-image text-center">
                            <a href="{{ random_product.url }}">
                                <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ random_product.image.full }}" alt="{{ random_product.title|e_attr }}" title="{{ random_product.title|e_attr }}" class="lazy">
                            </a>
                        </div>
                    </div>

                    <div class="col-md-6 col-12 align-self-center">
                        <div class="row justify-content-center">
                            <div class="col-lg-10 col-12">
                                <div class="about-us">
                                    <div class="inner">
                                        <span class="special-title"><a href="{{ random_product.categories[0].url }}" class="link-inherit">{{ random_product.categories[0].title }}</a></span>
                                        <a href="{{ random_product.url }}" class="product-title">
                                            <h2 class="title no-shape margin-bottom-md">{{ random_product.title }}</h2>
                                        </a>
                                        <div class="special-shape-wrapper margin-bottom">
                                            <div class="special-shape well-featured {{ store.theme_options.well_default_shadow }}">
                                                {% if random_product.price_on_request == true %}
                                                    {{ 'lang.storefront.macros.product.price_on_request'|t }}
                                                {% elseif random_product.price_range %}
                                                    {{ random_product.price_min|money_with_sign }} — {{ random_product.price_max|money_with_sign }}
                                                {% else %}
                                                    {{ random_product.price_promo == true ? random_product.price_promo|money_with_sign : random_product.price|money_with_sign }}
                                                {% endif %}
                                            </div>
                                        </div>
                                        {% if random_product.excerpt %}
                                            <p>{{ random_product.excerpt }}</p>
                                        {% endif %}
                                        {% if random_product.status == 1 and random_product.price_on_request == false and not random_product.option_groups %}
                                            <a href="{{ random_product.add_cart_url }}" rel="nofollow" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('cart-plus', 'fa-lg') }} {{ 'lang.storefront.layout.button.buy'|t }}</a>
                                        {% elseif random_product.option_groups %}
                                            <a href="{{ random_product.url }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">+ {{ 'lang.storefront.macros.product.options'|t }}</a>
                                        {% else %}
                                            <a href="{{ random_product.url }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">+ {{ 'lang.storefront.macros.product.info'|t }}</a>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <script>
            var featured_product = {{ random_product|json_encode() }};
        </script>
    {% endif %}

    {% if store.products_per_page_home %}
        {% set products_per_page_home = store.products_per_page_home %}
        {% set products_per_row_home = store.theme_options.home_products_per_row %}
        {% set products_featured = products("featured order:featured limit:#{products_per_page_home}") %}
        {% set products_new = products("new order:newest limit:#{products_per_page_home}") %}
        {% set products_on_sale = products("on_sale limit:#{products_per_page_home}") %}
        {% set products_sales = products("sales order:sales limit:#{products_per_page_home}") %}
        {% set show_section_tabs = store.theme_options.show_section_products_featured != 'none' or store.theme_options.show_section_products_new  != 'none' or store.theme_options.show_section_products_promo  != 'none' or store.theme_options.show_section_products_sales  != 'none' ? '' : 'd-none' %}

        {% if products_featured or products_new or products_on_sale or products_sales %}
            <div class="section section-padding home-products pt-0 {{ show_section_tabs }}">
                <div class="{{ layout_container }}">
                    <div class="row">
                        <div class="col-12">
                            <ul class="product-tab-list nav">
                                <li {% if not products_featured %}class="hidden"{% endif %} data-title="home-featured-products"><a data-toggle="tab" href="#tab-featured-products">{{ 'lang.storefront.home.featured'|t }}</a></li>
                                <li {% if not products_new %}class="hidden"{% endif %} data-title="home-new-products"><a data-toggle="tab" href="#tab-new-products">{{ 'lang.storefront.home.new'|t }}</a></li>
                                <li {% if not products_on_sale %}class="hidden"{% endif %} data-title="home-sales-products"><a data-toggle="tab" href="#tab-sales-products">{{ 'lang.storefront.home.sales'|t }}</a></li>
                                <li {% if not products_sales %}class="hidden"{% endif %} data-title="home-popular-products"><a data-toggle="tab" href="#tab-popular-products">{{ 'lang.storefront.layout.order_options.sales'|t }}</a></li>
                            </ul>
                            <div class="prodyct-tab-content1 tab-content">
                                {% if products_featured %}
                                    <div class="tab-pane fade" id="tab-featured-products">
                                        <div class="products row row-cols-lg-{{ products_per_row_home }} row-cols-md-3 row-cols-sm-{{ mobile_products_per_row }} row-cols-{{ mobile_products_per_row }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="featured" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}" data-page="1"></div>

                                        <div class="row no-gutters justify-content-center margin-top-lg">
                                            <a href="#" class="home-load-more ignore-on-load btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="featured" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}" data-page="1" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
                                        </div>
                                    </div>
                                {% endif %}
                                {% if products_new %}
                                    <div class="tab-pane fade" id="tab-new-products">
                                        <div class="products row row-cols-lg-{{ products_per_row_home }} row-cols-md-3 row-cols-sm-{{ mobile_products_per_row }} row-cols-{{ mobile_products_per_row }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="new" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}"  data-page="1"></div>

                                        <div class="row no-gutters justify-content-center margin-top-lg">
                                            <a href="#" class="home-load-more ignore-on-load btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="new" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}" data-page="1" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
                                        </div>
                                    </div>
                                {% endif %}
                                {% if products_on_sale %}
                                    <div class="tab-pane fade" id="tab-sales-products">
                                        <div class="products row row-cols-lg-{{ products_per_row_home }} row-cols-md-3 row-cols-sm-{{ mobile_products_per_row }} row-cols-{{ mobile_products_per_row }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="on_sale" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}"  data-page="1"></div>

                                        <div class="row no-gutters justify-content-center margin-top-lg">
                                            <a href="#" class="home-load-more ignore-on-load btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="on_sale" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}" data-page="1" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
                                        </div>
                                    </div>
                                {% endif %}
                                {% if products_sales %}
                                    <div class="tab-pane fade" id="tab-popular-products">
                                        <div class="products row row-cols-lg-{{ products_per_row_home }} row-cols-md-3 row-cols-sm-{{ mobile_products_per_row }} row-cols-{{ mobile_products_per_row }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="sales" data-order="sales" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}"  data-page="1"></div>

                                        <div class="row no-gutters justify-content-center margin-top-lg">
                                            <a href="#" class="home-load-more ignore-on-load btn btn-default {{ store.theme_options.button_default_shadow }}" data-href="{{ site_url('list-products') }}" data-parent=".tab-pane" data-pool="sales" data-order="sales" data-limit="{{ products_per_page_home }}" data-products_per_row="{{ products_per_row_home }}" data-page="1" class="btn p-0">{{ icons('plus') }} {{ 'lang.storefront.home.random_product.load_more.button'|t }}</a>
                                        </div>
                                    </div>
                                {% endif %}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        {% endif %}
    {% endif %}

    {% set last_blog_posts = blog_posts("limit:5") %}

    {% if last_blog_posts %}
        <div class="section section-padding pt-0">
            <div class="{{ layout_container }}">

                <div class="section-title2 text-center">
                    <h3 class="title title-decor">{{ 'lang.storefront.blog.title'|t }}</h3>
                </div>

                <div class="blog-carousel">

                    {% for post in last_blog_posts %}
                        <div class="col">
                            <div class="blog">
                                <div class="image">
                                    <a href="{{ post.url }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-lazy="{{ post.image.square }}" alt="{{ post.image.alt ? post.image.alt : post.title|e_attr }}" title="{{ post.title|e_attr }}"></a>
                                </div>
                                <div class="content">
                                    {% if post.author.name or post.date or post.tags %}
                                        <ul class="meta margin-bottom">
                                            {% if post.author.name %}
                                                <li>{{ 'lang.storefront.blog.post_author'|t([icons('user', 'margin-right-xxs'), site_url('blog?id_author=' ~ post.author.id), post.author.name]) }}</li>
                                            {% endif %}
                                            {% if post.date %}
                                                <li>{{ icons('calendar', 'margin-right-xxs') }}{{ 'lang.storefront.blog.post_date_simple'|t([post.date|format_datetime('long','none')]) }}</li>
                                            {% endif %}
                                            {% if post.tags %}
                                                <li>
                                                    {{ icons('tags', 'margin-right-xxs') }}
                                                    {% for tag in post.tags %}
                                                        <a href="{{ site_url('blog?tag=' ~ tag.handle) }}" class="link-inherit" rel="tag">{{ tag.title }}</a>{% if not loop.last %}, {% endif %}
                                                    {% endfor %}
                                                </li>
                                            {% endif %}
                                        </ul>
                                    {% endif %}
                                    <h4 class="title"><a href="{{ post.url }}">{{ post.title }}</a></h4>

                                    <div class="desc">
                                        <p>{{ word_limiter(post.text|striptags, 50) }}</p>
                                    </div>
                                    <a href="{{ post.url }}" class="link">{{ 'lang.storefront.blog.read_more'|t }}</a>
                                </div>
                            </div>
                        </div>
                    {% endfor %}

                </div>

            </div>
        </div>
    {% endif %}

    {% set brands = brands("order:#{store.theme_options.home_brands_sorting} limit:12") %}

    {% if brands %}
        <div class="section section-padding section-home-brands pt-0">
            <div class="{{ layout_container }}">

                <div class="section-title2 text-center">
                    <h2 class="title title-decor">{{ 'lang.storefront.home.block.brands.title'|t }}</h2>
                </div>

                <div class="brand-carousel">
                    {% for brand in brands %}
                        <div class="col">
                            <div class="brand-item brand {{ brand.image.video_url ? 'has-video' : '' }}">
                                <a href="{{ brand.url }}">{{ generic_macros.media_image(brand.image, brand.image.thumb, brand.title, '', 'data-lazy', '', '', true) }}</a>
                            </div>
                        </div>
                    {% endfor %}
                </div>

            </div>
        </div>
    {% endif %}

    {% if apps.instagram_feed %}

        <script>
            var instagram_url = '{{ store.username }}';
        </script>

        <div class="section section-padding pt-0">
            <div class="{{ layout_container }}">

                <div class="section-title2 text-center">
                    <h2 class="title title-decor">{{ 'lang.storefront.home.block.social.instagram.follow_text'|t }}</h2>
                </div>

                <div id="instagram-feed221" class="instagram-carousel instagram-carousel1 instagram-feed instagram-block"></div>

            </div>
        </div>
    {% endif %}

    {% if store.featured_blocks %}
        <div class="section section-padding section-featured_blocks">
            <div class="{{ layout_container }}">
                <div class="row row-cols-lg-3 row-cols-1 justify-content-center">

                    {% for featured_block in store.featured_blocks %}
                        <div class="col padding-right-visible-md {{ not loop.last ? 'margin-bottom-visible-md' }}">
                            <div class="icon-box2">
                                <div class="inner">
                                    <div class="icon" style="mask-image:url({{ featured_block.icon }});-webkit-mask-image:url({{ featured_block.icon }})"></div>
                                    <div class="content">
                                        <h3 class="title">{{ featured_block.title }}</h3>
                                        <p>{{ featured_block.description }}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endfor %}

                </div>
            </div>
        </div>
    {% endif %}

{% endblock %}

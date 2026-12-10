{# Macros #}

{% macro media_image(image, image_src, image_title, image_class = '', image_src_attr = 'src', width = '', height = '', tooltip = false, render_image = true) %}
    {% set image_alt = image.alt ? image.alt : image_title %}
    {% set resolved_image_class = image.video_url ? (image_class ? image_class ~ ' product-thumb' : 'product-thumb') : image_class %}
    {% if image.video_url or render_image %}
    {% if image.video_url %}
        <div class="product-media-wrapper">
    {% endif %}
    <img {% if image_src_attr == 'data-src' %}src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ image_src }}"{% elseif image_src_attr == 'data-lazy' %}src="{{ assets_url('assets/store/img/no-img.png') }}" data-lazy="{{ image_src }}"{% else %}src="{{ image_src }}"{% endif %} alt="{{ image_alt }}" title="{{ image_title }}"{% if resolved_image_class %} class="{{ resolved_image_class }}"{% endif %}{% if width %} width="{{ width }}"{% endif %}{% if height %} height="{{ height }}"{% endif %}{% if tooltip %} data-toggle="tooltip" data-placement="top"{% endif %}>
    {% if image.video_url %}
            <video class="product-hover-video" muted loop playsinline preload="none" src="{{ image.video_url }}" aria-label="{{ image_alt }}" webkit-playsinline>
                <source src="{{ image.video_url }}" type="video/mp4">
                {{ image_alt }}
            </video>
        </div>
    {% endif %}
    {% endif %}
{% endmacro %}

{% macro product_list(product) %}
    {% import _self as generic_macros %}

    {% set product_title = product.title|e_attr %}
    {% set product_url = product.url %}
    {% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}
    {% set second_image = product.images[0][card_thumbnail_type] %}
    {% set show_product_second_image = store.theme_options.show_product_second_image == 'show' and second_image ? 'has-second-image' : '' %}
    {% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}

    <article class="product product-id-{{ product.id }} {{ product.status_alias }} {{ card_hover_effect }} {{ show_product_second_image }} {{ product.image.video_url ? 'has-video' : '' }}" data-id="{{ product.id }}">

        <div class="product-wrapper {{ store.theme_options.card_shadow }}">
            <a href="{{ product_url }}">
                <span class="product-badges" data-position="{{ store.theme_options.badges_position }}">
                    {% if product.status_alias == 'out_of_stock' %}
                        <span class="badge out_of_stock">{{ 'lang.storefront.macros.product.badge.out_of_stock'|t }}</span>
                    {% elseif product.status_alias == 'soon' %}
                        <span class="badge soon">{{ 'lang.storefront.macros.product.badge.soon'|t }}</span>
                    {% elseif product.promo == true %}
                        <span class="badge promo">{{ 'lang.storefront.macros.product.badge.promo'|t }}</span>
                        {% if product.price_promo_percentage == true %}
                            <span class="badge product-promo-percent promo-percentage">-<span>{{ product.price_promo_percentage }}</span>%</span>
                        {% endif %}
                    {% elseif product.new == true %}
                        <span class="badge new">{{ 'lang.storefront.macros.product.badge.new'|t }}</span>
                    {% endif %}
                </span>
                {% if product.image.video_url %}
                    {{ generic_macros.media_image(product.image, product.image[card_thumbnail_type], product_title, 'lazy primary-img', 'data-src', 400, 400) }}
                {% else %}
                    <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image[card_thumbnail_type] }}" class="img-responsive lazy primary-img" alt="{{ product.image.alt ? product.image.alt : product_title }}" title="{{ product_title }}" width="400" height="400">
                {% endif %}
                {% if show_product_second_image %}
                    <span class="secondary-img">
                        <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ second_image }}" alt="{{ product.images[0].alt ? product.images[0].alt : product_title }}" title="{{ product_title }}" class="lazy">
                    </span>
                {% endif %}
            </a>

            <div class="product-info">
                <a class="product-details" href="{{ product_url }}">
                    <div>
                        <h2>
                            {% if product.eprel.icons and product.eprel.sheet_url %}
                                <span class="energy-label-link energy-label-link-card">
                                    {% for icon in product.eprel.icons %}
                                        <img src="{{ icon }}" alt="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" title="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" width="45">
                                    {% endfor %}
                                </span>
                            {% endif %}
                            {{ product_title }}
                        </h2>

                        <span class="price">
                            {% if product.price_range %}
                                {{ product.price_min|money_with_sign }} — {{ product.price_max|money_with_sign }}
                            {% elseif product.price_on_request == true %}
                                {{ 'lang.storefront.macros.product.price_on_request'|t }}
                            {% else %}
                                {% if product.promo == true %}
                                    {{ product.price_promo | money_with_sign }} <del>{{ product.price | money_with_sign }}</del>
                                {% else %}
                                    {{ product.price | money_with_sign }}
                                {% endif %}
                            {% endif %}
                        </span>
                    </div>
                </a>
            </div>
        </div>

    </article>

{% endmacro %}

{% macro category_list(category, show_number_products = true) %}
    {% import _self as generic_macros %}

    {% set category_title = category.title|e_attr %}
    {% set category_url = category.url %}
    {% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}
    {% set card_thumbnail_type = store.theme_options.catalog_thumbail_type == 'square' ? 'square' : 'thumb' %}

    <article class="category category-id-{{ category.id }} {{ card_hover_effect }} {{ category.image.video_url ? 'has-video' : '' }}">

        <div class="{{ store.theme_options.card_shadow }}">
            <a href="{{ category_url }}">
                {{ generic_macros.media_image(category.image, category.image[card_thumbnail_type], category_title, 'img-responsive lazy', 'data-src', 400, 400) }}
            </a>

            <div class="category-info">
                <a class="category-details" href="{{ category_url }}">
                    <div>
                        <h2>{{ category_title }}</h2>
                        {% if not category.parent == 0 and category.children and show_number_products %}
                            <p>{{ category.children|length }} {{ 'lang.storefront.layout.categories.title'|t }}</p>
                        {% elseif show_number_products %}
                            <p class="total-products">{{ category.total_products }} {{ 'lang.storefront.macros.products.title'|t }}</p>
                        {% endif %}
                    </div>
                </a>
            </div>
        </div>

    </article>
{% endmacro %}

{% macro order_by(get, order_options, url) %}
    <div class="order-options">
        <small>{{ 'lang.storefront.layout.order_options.label'|t }}</small> &nbsp;
        <div class="btn-group">

            <button type="button" class="btn btn-default {{ store.theme_options.button_default_shadow }} btn-sm dropdown-toggle" data-toggle="dropdown">
                {% if get.order_by and order_options[get.order_by] %}
                    {{ order_options[get.order_by] }}
                {% else %}
                    {{ order_options['position'] }}
                {% endif %}
                <span class="caret"></span>
            </button>

            <ul class="dropdown-menu well-featured {{ store.theme_options.well_featured_shadow }}" role="menu">
                {% for order_option, order_title in order_options %}
                    {% if order_option != get.order_by and (order_option != 'rating' or (order_option == 'rating' and apps.product_reviews)) %}
                        <li><a href="{{ url ~ 'order_by=' ~ order_option }}">{{ order_title }}</a></li>
                    {% endif %}
                {% endfor %}
            </ul>
        </div>
    </div>
{% endmacro %}

{% macro google_translate(apps_google_translate) %}
    {% set default_lang = apps_google_translate.default_language %}

	<div class="languages-dropdown btn-group pull-right hidden">
		<button type="button" class="btn btn-sm btn-default dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" aria-label="{{ 'lang.storefront.form.country.select.default'|t }}">
			<span class="current-language"><span class="flag-icon"></span></span> &nbsp;
			<span class="caret"></span>
		</button>
		<ul class="dropdown-menu well-featured {{ store.theme_options.well_featured_shadow }}">
		    <li class="googtrans-{{ default_lang }}"><a href="{{ current_url() }}" lang="{{ default_lang }}"><span class="flag-icon flag-icon-{{ apps_google_translate.flags[default_lang] }}"></span></a></li>
			{% for lang in apps_google_translate.languages|split(',') %}
				{% if lang != default_lang %}
					<li class="googtrans-{{ lang }}"><a href="#googtrans({{ lang }})" lang="{{ lang }}"><span class="flag-icon flag-icon-{{ apps_google_translate.flags[lang] }}"></span></a></li>
				{% endif %}
			{% endfor %}
		</ul>
	</div>
{% endmacro %}

{% macro gallery() %}
    {% if (store.gallery or store.theme_options.mobile_gallery) and (current_page in store.theme_options.gallery_location or 'all' in store.theme_options.gallery_location) %}
        <section class="slideshow {{ current_page != 'home' ? 'margin-bottom' : '' }} {{ store.theme_options.slideshow_full_height }} {{ store.theme_options.slideshow_mobile_full_height }}">
            <div class="loader">{{ icons('sync', 'fa-spin') }}</div>
            <div class="flexslider">
                <ul class="slides"></ul>
            </div>
        </section>
    {% endif %}
{% endmacro %}

{% macro cart_notice() %}
    {% if store.theme_options.cart_notice and current_page in store.theme_options.cart_notice_location %}
        <div class="callout callout-info {{ store.theme_options.well_info_shadow }}">
            {{ store.theme_options.cart_notice }}
        </div>
    {% endif %}
{% endmacro %}

{% macro popup_interactions(popup) %}
    {% if popup.interaction == 'newsletter' and apps.newsletter %}
        <div class="popup-newsletter newsletter form-inline text-center">
            <input type="email" id="email_newsletter" name="email_newsletter" class="form-control input-lg" placeholder="{{ popup.interaction_newsletter_input_placeholder|e('html_attr') }}" required style="background-color:{{ popup.background_color }};color:{{ popup.text_color }};border-color:{{ popup.text_color }}">
            <button type="button" class="btn btn-no-shadow btn-lg submit-newsletter" data-dismiss="modal" data-unique_id="{{ popup.unique_id }}" style="background-color:{{ popup.text_color }};color:{{ popup.background_color }};border-color:{{ popup.text_color }}">{{ popup.interaction_newsletter_button_text }}</button>
        </div>
    {% endif %}
    {% if popup.interaction == 'button' %}
        <div class="popup-button text-center">
            <a href="{{ popup.interaction_button_button_link }}" class="btn btn-lg" data-unique_id="{{ popup.unique_id }}" {{ popup.interaction_button_button_target_blank ? 'target="_blank"' }} style="background-color:{{ popup.text_color }};color:{{ popup.background_color }};">{{ popup.interaction_button_button_text }}</a>
        </div>
    {% endif %}
{% endmacro %}

{% macro reviews_block(reviews) %}
    {% set layout_container = store.theme_options.layout_container == 'fluid' ? 'container-fluid' : 'container' %}
    {% if current_page in apps.product_reviews.product_reviews_block or 'all' in apps.product_reviews.product_reviews_block %}
        <section class="reviews-block block margin-bottom">
            <div class="{{ layout_container }}">
                <h3 class="text-center margin-bottom-xxs">{{ 'lang.storefront.about.reviews.title'|t }}</h3>

                <div class="row">
                    <div class="testimonial-carousel">
                        {% for review in reviews.reviews %}
                            <div class="col">
                                <a class="testimonial" href="{{ site_url('product') ~ '/' ~ review.product_handle }}">
                                    <div class="well well-default {{ store.theme_options.well_default_shadow }} margin-bottom-0">
                                        <h5 class="name">{{ review.name }}</h5>
                                        <div class="flex margin-bottom-xs">
                                            <span class="review-rating review-rating-stars" data-initial-rating="{{ review.rating }}" data-active-color="orange" data-star-size="15"></span>
                                            <small class="review-date margin-left-xxs">• {{ review.created_at|date("d/m/Y") }}</small>
                                        </div>
                                        <span class="text-muted small">{{ review.product_title }}</span>
                                        <p class="small">{{ review.body }}</p>
                                    </div>
                                </a>
                            </div>
                        {% endfor %}
                    </div>
                </div>
            </div>
        </section>
    {% endif %}
{% endmacro %}

{% macro product_campaign_block(campaign, price_vendible) %}
    {% if campaign.campaign_layout == 'callout_layout' or campaign.campaign_layout == 'show_countdown' %}
        {% set price_original = price_vendible / (1 - (campaign.value / 100)) %}
        {% set discount_value = price_original - price_vendible %}
        {% set campaign_start_date = campaign.start_date|format_datetime('long','none') ~ 'lang.storefront.helper.date_separation'|t ~ campaign.start_date|date("H:i") %}
        {% set campaign_end_date = campaign.end_date|format_datetime('long','none') ~ 'lang.storefront.helper.date_separation'|t ~ campaign.end_date|date("H:i") %}

        <div class="callout callout-warning callout-campaign {{ store.theme_options.well_warning_shadow }}">
            <h4>{{ icons('bullhorn') }} {{ campaign.title }}</h4>
            <p>{{ 'lang.storefront.product.campaign.full_description'|t([discount_value|money_with_sign, (campaign.value ~ '%'), campaign_start_date, campaign_end_date]) }}</p>

            {% if campaign.campaign_layout == 'show_countdown' %}
                <div class="campaign-countdown simply-countdown hidden {{ store.theme_options.well_default_shadow }}" data-start-date="{{ campaign.start_date }}" data-end-date="{{ campaign.end_date }}"></div>
            {% endif %}
        </div>
    {% endif %}
{% endmacro %}

{% macro product_campaign_simple(campaign) %}
    {% set campaign_start_date = campaign.start_date|format_datetime('long','none') ~ 'lang.storefront.helper.date_separation'|t ~ campaign.start_date|date("H:i") %}
    {% set campaign_end_date = campaign.end_date|format_datetime('long','none') ~ 'lang.storefront.helper.date_separation'|t ~ campaign.end_date|date("H:i") %}
    <p>{{ campaign.title }}. {{ 'lang.storefront.product.campaign.description'|t([campaign_start_date, campaign_end_date]) }}.</p><hr>
{% endmacro %}

{% macro guarantee_commercial(guarantee, muted_class = 'text-muted') %}
    {% if guarantee.terms_url %}
        <a href="{{ guarantee.terms_url|e_attr }}" target="_blank" rel="noopener" class="{{ muted_class }} text-underline">{{ 'lang.storefront.guarantee.commercial'|t([guarantee.commercial_duration])|e }}</a><span class="{{ muted_class }}">{{ (guarantee.type == 'producer' ? 'lang.storefront.guarantee.by_producer' : 'lang.storefront.guarantee.by_store')|t|e }}</span>
    {% else %}
        <span class="{{ muted_class }}">{{ 'lang.storefront.guarantee.commercial'|t([guarantee.commercial_duration])|e }}{{ (guarantee.type == 'producer' ? 'lang.storefront.guarantee.by_producer' : 'lang.storefront.guarantee.by_store')|t|e }}</span>
    {% endif %}
{% endmacro %}

{% macro guarantee_label(guarantee, modal_id, checkout = false) %}
    <a href="#{{ modal_id|e_attr }}" data-toggle="modal" class="guarantee-label{{ checkout ? ' guarantee-label-checkout' : '' }}"><img src="{{ guarantee.nested_url|e_attr }}" alt="{{ 'lang.storefront.guarantee.title'|t|e_attr }}" title="{{ 'lang.storefront.guarantee.title'|t|e_attr }}" width="{{ checkout ? 156 : 195 }}" height="{{ checkout ? 24 : 30 }}"></a>
{% endmacro %}

{% macro guarantee_modal(modal_id, image_url, digital = false) %}
    <div id="{{ modal_id|e_attr }}" class="modal fade" tabindex="-1" role="dialog" aria-modal="true" aria-labelledby="{{ modal_id|e_attr }}-title">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="{{ 'lang.storefront.layout.button.close'|t|e_attr }}">&times;</button>
                    <h4 class="modal-title" id="{{ modal_id|e_attr }}-title">{{ 'lang.storefront.guarantee.title'|t }}</h4>
                </div>
                <div class="modal-body">
                    {% if digital %}<p>{{ 'lang.storefront.guarantee.digital'|t }}</p>{% endif %}
                    {% if image_url %}<img class="img-responsive center-block" src="{{ image_url|e_attr }}" width="420" alt="{{ 'lang.storefront.guarantee.title'|t|e_attr }}" title="{{ 'lang.storefront.guarantee.title'|t|e_attr }}">{% endif %}
                </div>
            </div>
        </div>
    </div>
{% endmacro %}

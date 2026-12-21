{#
Description: Product Page
#}

{% macro wishlist_block(product, store) %}
    {% if store.settings.cart.users_registration != 'disabled' %}
        {% if not product.wishlist.status %}
            <a href="{{ product.wishlist.add_url }}" class="btn btn-icon btn-wishlist hintT-top" data-hint="{{ 'lang.storefront.product.wishlist.add'|t }}">{{ icons('heart', 'fa-lg') }}</a>
        {% else %}
            <a href="{{ product.wishlist.remove_url }}" class="btn btn-icon btn-wishlist hintT-top" data-hint="{{ 'lang.storefront.product.wishlist.remove'|t }}">{{ icons('heart', 'fa-lg fill') }}</a>
        {% endif %}
    {% endif %}
{% endmacro %}

{% import _self as product_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set active_categories = product.categories ? product.categories|filter((c) => c.active) : null %}
    {% set product_is_vendible = product.status == 1 or (product.status == 3 and product.stock.stock_backorder) %}
    {% set product_title = product.title|e_attr %}
    {% set product_url = product.url %}

    <div class="section page-title-section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ product_title }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            {% if product.categories|first.active %}
                                <li class="breadcrumb-item"><a href="{{ product.categories|first.url }}">{{ product.categories|first.title }}</a></li>
                            {% endif %}
                            <li class="breadcrumb-item active">{{ product_title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile product-detail border-bottom">
        <div class="{{ layout_container }}">
            <div class="sticky-sidebar-container row">

                <div class="col-lg-6 col-12 margin-bottom">
                    <div class="product-images">
                        <span class="product-gallery-images hidden" style="display:none;" data-images='[
                            {"type": "{{ product.image.video_url ? 'video' : 'image' }}", "src": "{{ product.image.video_url ? product.image.video_url : product.image.full }}", "w":0, "h":0}
                            {%- for image in product.images -%}
                                {{ loop.first ? ',' }}{"type": "{{ image.video_url ? 'video' : 'image' }}", "src": "{{ image.video_url ? image.video_url : image.full }}", "w":0, "h":0}{{ not loop.last ? ',' }}
                            {%- endfor -%}
                        ]'></span>
                        {% if product.video_url %}
                            <a href="{{ product.video_url }}" class="product-video-popup video-popup hintT-left d-none d-md-flex" data-hint="{{ 'lang.storefront.product.video.button'|t }}">{{ icons('play') }}</a>
                        {% endif %}
                        <div class="product-gallery-images-container">
                            <div class="product-zoom" data-index="0" data-image="{{ product.image.full }}" {% if product.image.video_url %}data-video-url="{{ product.image.video_url }}" data-video-alt="{{ product.image.alt ? product.image.alt : product_title }}"{% endif %}>
                                {% if product.image.video_url %}
                                    {# Display video with controls #}
                                    <video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ product.image.full }}" class="img-responsive" width="600" aria-label="{{ product.image.alt ? product.image.alt : product_title }}">
                                        <source src="{{ product.image.video_url }}" type="video/mp4">
                                        {{ product.image.alt ? product.image.alt : product_title }}
                                    </video>
                                {% else %}
                                    <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.full }}" alt="{{ product.image.alt ? product.image.alt : product_title }}" title="{{ product_title }}" class="lazy">
                                {% endif %}
                                <a href="#" class="product-gallery-popup-container"><button class="product-gallery-popup hintT-left" data-hint="{{ 'lang.storefront.product.image.zoom.text'|t }}">{{ icons('expand') }}</button></a>
                            </div>
                            {% for image in product.images %}
                                <div class="product-zoom" data-index="{{ loop.index }}" data-image="{{ image.full }}" {% if image.video_url %}data-video-url="{{ image.video_url }}" data-video-alt="{{ image.alt ? image.alt : product_title }}"{% endif %}>
                                    {% if image.video_url %}
                                        {# Display video with controls #}
                                        <video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ image.full }}" class="img-responsive" width="600" aria-label="{{ image.alt ? image.alt : product_title }}">
                                            <source src="{{ image.video_url }}" type="video/mp4">
                                            {{ image.alt ? image.alt : product_title }}
                                        </video>
                                    {% else %}
                                        <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ image.full }}" alt="{{ image.alt ? image.alt : product_title }}" title="{{ product_title }}" class="lazy">
                                    {% endif %}
                                    <a href="#" class="product-gallery-popup-container"><button class="product-gallery-popup hintT-left" data-hint="{{ 'lang.storefront.product.image.zoom.text'|t }}">{{ icons('expand') }}</button></a>
                                </div>
                            {% endfor %}
                        </div>
                    </div>
                </div>

                <div class="col-lg-6 col-12">
                    <div class="product-summery sticky-sidebar">
                        <div class="sticky-sidebar-inner">
                            <h2 class="product-title">{{ product_title }}</h2>

                            <div class="product-price price">
                                {% if product.price_on_request == true %}
                                    <span class="data-product-price price">{{ 'lang.storefront.macros.product.price_on_request'|t }}</span>
                                    <del class="product-price-promo promo-price"></del>
                                {% else %}
                                    {% if product.promo == true %}
                                        <span class="data-product-price price" data-price="{{ product.price_promo }}">{{ product.price_promo | money_with_sign }}</span>
                                        <del class="product-price-promo promo-price margin-right-sm">{{ product.price | money_with_sign }}</del>
                                    {% else %}
                                        <span class="data-product-price price" data-price="{{ product.price }}">{{ product.price | money_with_sign }}</span>
                                        <del class="product-price-promo promo-price"></del>
                                    {% endif %}
                                {% endif %}

                                <div class="data-product-info margin-top-xs text-muted">
                                    <div>
                                        {% if user.wholesale is same as(true) and product.wholesale == true and store.settings.wholesale.show_regular_price %}
                                            <div class="small">
                                                {{ 'lang.storefront.product.wholesale.regular_price'|t }} <span class="data-price-non-wholesale">{{ product.price_non_wholesale | money_with_sign }}</span>
                                            </div>
                                        {% endif %}

                                        {% if (product.wholesale != true or (product.wholesale == true and not user.wholesale)) and product.quantity_tiers|filter(t => t.wholesale == 0 and t.qty_from == 1) is not empty %}
                                            <div class="small">
                                                {{ 'lang.storefront.product.quantity_tiers.regular_price'|t }} {{ (product.tier.price_before_tier ?? product.price) | money_with_sign }}
                                            </div>
                                        {% endif %}

                                        {% if product.wholesale != true or (product.wholesale == true and not user.wholesale) %}
                                            <div class="small promo-percentage {% if product.price_promo_percentage == false %}hidden{% endif %}">
                                                {{ 'lang.storefront.product.discount_info'|t([ product.price_promo_percentage == true ? product.price_promo_percentage]) }}
                                            </div>
                                        {% endif %}

                                        {% if product.tax > 0 %}
                                            {% if store.taxes_included == false %}
                                                <div class="small">{{ 'lang.storefront.product.tax.percentage_info'|t([user.l10n.tax_name, product.tax]) }}</div>
                                            {% else %}
                                                <div class="small">{{ 'lang.storefront.product.tax_included_info'|t([user.l10n.tax_name]) }}</div>
                                            {% endif %}
                                        {% endif %}
                                    </div>
                                </div>

                                {% if product.guarantee.garan or (product.eprel.icons and product.eprel.sheet_url) %}
                                    <p class="margin-top-sm product-guarantee-labels">
                                        {% if product.guarantee.garan %}
                                            {{ generic_macros.guarantee_label(product.guarantee, 'product-guarantee-modal') }}
                                        {% endif %}
                                        {% if product.eprel.icons and product.eprel.sheet_url %}
                                        <a href="{{ product.eprel.sheet_url }}" target="_blank" rel="noopener" class="energy-label-link">
                                            {% for icon in product.eprel.icons %}
                                                <img src="{{ icon }}" alt="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" title="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" width="55">
                                            {% endfor %}
                                        </a>
                                        {% endif %}
                                    </p>
                                {% endif %}

                                {% if product.stock.stock_show %}
                                    <div class="data-product-stock-info text-muted">
                                        <small><span class="product-stock-qty">{{ 'lang.storefront.account.wishlist.stock_units'|t([product.stock.stock_qty]) }}</span></small>
                                    </div>
                                {% endif %}
                                {% if product.guarantee and not product.guarantee.garan %}
                                    <p class="margin-top-0 small">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-muted') }}</p>
                                {% endif %}
                            </div>

                            {% set wholesale_flag = (user.wholesale is same as(true) and product.wholesale == true) ? 1 : 0 %}
                            {% set effective_max_qty = wholesale_flag == 1
                                ? (product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity))
                                : product.stock.max_quantity %}
                            {% set active_tiers = [] %}
                            {% for t in product.quantity_tiers %}
                                {% if t.wholesale == wholesale_flag and (effective_max_qty is null or t.qty_from <= effective_max_qty) %}
                                    {% set active_tiers = active_tiers|merge([t]) %}
                                {% endif %}
                            {% endfor %}
                            {% if active_tiers is not empty and product_is_vendible %}
                                <div class="quantity-tiers-table {{ product.price_on_request ? 'hidden' }}" data-wholesale-flag="{{ wholesale_flag }}" data-quantity-tiers="{{ active_tiers|json_encode|e('html_attr') }}">
                                    <table class="table table-condensed">
                                        <thead>
                                            <tr>
                                                <th>{{ 'lang.storefront.product.quantity_tiers.qty'|t }}</th>
                                                <th class="text-right">{{ 'lang.storefront.product.quantity_tiers.discount'|t }}</th>
                                                <th class="text-right">{{ 'lang.storefront.product.quantity_tiers.price'|t }}</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                        {% for tier in active_tiers %}
                                            <tr class="quantity-tier-row" data-qty-from="{{ tier.qty_from }}" data-qty-to="{{ tier.qty_to }}" data-unit-price="{{ tier.unit_price }}">
                                                <td>
                                                    {% if not tier.qty_to %}
                                                        {{ tier.qty_from }}+
                                                    {% elseif tier.qty_to == tier.qty_from %}
                                                        {{ tier.qty_from }}
                                                    {% else %}
                                                        {{ tier.qty_from }} &ndash; {{ tier.qty_to }}
                                                    {% endif %}
                                                </td>
                                                <td class="text-right tier-discount-percent">{{ tier.discount_percent }}%</td>
                                                <td class="text-right tier-unit-price">{{ tier.unit_price|money_with_sign }}</td>
                                            </tr>
                                        {% endfor %}
                                        </tbody>
                                    </table>
                                </div>
                            {% endif %}

                            {{ form_open_cart(product.id, { 'class' : 'add-cart margin-top' }) }}

                                {% if product.campaign and product.campaign.campaign_layout != 'minimal_layout' %}
                                    {{ generic_macros.product_campaign_block(product.campaign, product.price_vendible) }}
                                {% endif %}

                                {% if store.settings.rewards.active and store.settings.rewards.message_product %}
                                    <div class="callout callout-info {{ product.rewards == 0 ? 'hidden' }}">
                                        <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                        {{ store.settings.rewards.message_product|rewards_message(product.rewards) }}
                                    </div>
                                {% endif %}

                                {% if product_is_vendible %}
                                    <div class="product-variations well well-featured {{ store.theme_options.well_featured_shadow }}">
                                        <table>
                                            <thead class="sr-only"><tr><th>{{ 'lang.storefront.layout.product.quantity'|t }}</th></tr></thead>
                                            <tbody>
                                                {% if product.option_groups %}
                                                    {% for option_groups in product.option_groups %}
                                                        <tr>
                                                            <td class="label {{ option_groups.title|slug }}">{{ option_groups.title }}</td>
                                                            <td class="value no-padding">
                                                                <div class="has-float-label">
                                                                    <select class="search-select select2-noSearch select-product-options" name="option[]" id="{{ option_groups.title|slug }}">
                                                                        {% for option in option_groups.options %}
                                                                            <option value="{{ option.id }}" data-title="{{ option.title }}">
                                                                                {{ option.title }}
                                                                            </option>
                                                                        {% endfor %}
                                                                    </select>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    {% endfor %}
                                                {% endif %}
                                                {% if user.wholesale is same as(true) %}
                                                    {% set effective_min_qty = product.stock.min_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.min_quantity) %}
                                                    {% set effective_max_qty = product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity) %}
                                                {% else %}
                                                    {% set effective_min_qty = product.stock.min_quantity %}
                                                    {% set effective_max_qty = product.stock.max_quantity %}
                                                {% endif %}
                                                {% set has_extra_options = product.extra_options is not empty %}

                                                <tr class="product-quantity-wrapper">
                                                    <td class="label"><span>{{ 'lang.storefront.layout.product.quantity'|t }}</span></td>
                                                    <td class="value">
                                                        <div class="product-quantity {{ product.stock.stock_sold_single ? 'hintT-bottom' }}" {% if product.stock.stock_sold_single %} data-hint="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
                                                            <span class="qty-btn minus">{{ icons('minus') }}</span>
                                                            <input type="text" name="qtd" class="input-qty" value="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" data-min="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} data-max="{{ effective_max_qty }}" {% endif %} aria-label="{{ 'lang.storefront.cart.product.qty'|t }}" {% if product.stock.stock_sold_single %} readonly {% endif %}>
                                                            <span class="qty-btn plus">{{ icons('plus') }}</span>
                                                        </div>
                                                        {% if effective_min_qty or effective_max_qty %}
                                                            {% set min_unit = effective_min_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
                                                            {% set max_unit = effective_max_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
                                                            <small class="text-muted help-block qty-limits">
                                                                {% if effective_min_qty and effective_max_qty %}
                                                                    {{ 'lang.storefront.product.qty_info_min_max'|t|format(effective_min_qty, min_unit, effective_max_qty, max_unit) }}
                                                                {% elseif effective_min_qty %}
                                                                    {{ 'lang.storefront.product.qty_info_min'|t|format(effective_min_qty, min_unit) }}
                                                                {% elseif effective_max_qty %}
                                                                    {{ 'lang.storefront.product.qty_info_max'|t|format(effective_max_qty, max_unit) }}
                                                                {% endif %}
                                                            </small>
                                                        {% endif %}
                                                    </td>
                                                </tr>
                                            </tbody>
                                            <caption class="sr-only">{{ 'lang.storefront.layout.product.quantity'|t }}</caption>
                                        </table>
                                    </div>

                                    {% if product.extra_options %}
                                        <div class="extra-options margin-bottom {{ product.option_groups or not product_is_vendible  ? 'hidden' : '' }}">
                                            {% for extra_option in product.extra_options %}
                                                {% set field_disabled = extra_option.required ? '' : 'disabled' %}
                                                {% set field_required = extra_option.required ? 'required' : '' %}
                                                {% set field_checked = extra_option.required ? 'checked' : '' %}
                                                {% set field_hidden = extra_option.required ? '' : 'hidden' %}
                                                {% set field_size = extra_option.size ? 'maxlength="'~ extra_option.size ~'"' : 'maxlength="'~ (extra_option.type == 'textarea' ? '512' : '255') ~'"' %}
                                                {% set field_tip_title = extra_option.description ~ (extra_option.description and extra_option.single_quantity and extra_option.price ? '. ' : '') ~ (extra_option.single_quantity and extra_option.price ? 'lang.storefront.product.extra_options.single_quantity_info'|t : '') %}
                                                {% set field_tip = field_tip_title ? '<span data-toggle="tooltip" data-placement="top" title="'~ field_tip_title ~'">' ~ icons('question-circle') ~ '</span>' : ''  %}
                                                {% set field_description = extra_option.description ? extra_option.description : 'lang.storefront.product.extra_options.type_value'|t %}

                                                <div class="extra-option margin-top-xs well well-default {{ store.theme_options.well_default_shadow }} well-sm" data-id="{{ extra_option.alias }}">
                                                    {% if extra_option.type == 'input' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <input type="text" class="margin-top-xs form-control {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                                    {% elseif extra_option.type == 'textarea' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <textarea class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}></textarea>

                                                    {% elseif extra_option.type == 'select' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <select class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" {{ field_required }} {{ field_disabled }}>
                                                            <option value="" selected disabled>{{ 'lang.storefront.product.extra_options.select_option'|t }}</option>
                                                            {% for option in extra_option.options %}
                                                                <option value="{{ option|e }}">{{ option }}</option>
                                                            {% endfor %}
                                                        </select>

                                                    {% elseif extra_option.type == 'checkbox' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" value="1" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>

                                                    {% elseif extra_option.type == 'date' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <input type="text" data-datepicker class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                                    {% elseif extra_option.type == 'color' %}
                                                        <div class="checkbox margin-0">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }} <span class="extra-option-option-label hidden">- <span></span></span>
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <div class="list-colors {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}">
                                                            {% for option in extra_option.options %}
                                                                {% set option_background = option.type == 'color' ? 'background:'~ option.color ~';' : 'background:url('~ option.file.images.square ~') center / contain no-repeat;' %}
                                                                <label for="{{ extra_option.alias ~ '_' ~ loop.index0 }}" class="relative badge badge-md extra-option-badge margin-bottom-xs margin-right-xxs" data-toggle="tooltip" title="{{ option.title }}">
                                                                    <div class="badge-color" style="{{ option_background }}"></div>
                                                                    <input type="radio" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ extra_option.alias ~ '_' ~ loop.index0 }}" value="{{ option.title }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>
                                                                </label>
                                                            {% endfor %}
                                                        </div>
                                                    {% endif %}
                                                </div>
                                            {% endfor %}
                                        </div>
                                    {% endif %}
                                {% endif %}

                                <div class="product-buttons">
                                    <div class="col-12 d-flex flex-row align-items-center {{ product_is_vendible ? '' : 'margin-top' }}">
                                        {% if product_is_vendible %}
                                            <div class="data-product-info">
                                                <button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('cart-plus', 'fa-lg') }} {{ 'lang.storefront.layout.button.buy'|t }}</button>
                                                {{ product_macros.wishlist_block(product, store) }}
                                            </div>
                                            <div class="data-product-on-request">
                                                <a href="{{ site_url("contact?p=") ~ 'lang.storefront.product.label'|t([product.title])|url_encode }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} price-on-request">{{ icons('envelope', 'fa-lg') }} {{ 'lang.storefront.product.contact.button'|t }}</a>
                                                {{ product_macros.wishlist_block(product, store) }}
                                            </div>
                                        {% elseif product.status == 3 %}
                                            <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                                {{ 'lang.storefront.product.status.out_of_stock'|t }}
                                            </div>
                                            {{ product_macros.wishlist_block(product, store) }}
                                        {% elseif product.status == 4 %}
                                            <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                                {{ 'lang.storefront.product.status.soon'|t }}
                                            </div>
                                            {{ product_macros.wishlist_block(product, store) }}
                                        {% endif %}
                                    </div>
                                </div>

                            {{ form_close() }}

                            <div id="payment-method-messaging-element" class="margin-bottom"></div>

                            {% if product.description or product.campaign %}
                                <div class="product-description margin-bottom">
                                    {% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                        {{ generic_macros.product_campaign_simple(product.campaign) }}
                                    {% endif %}
                                    {% if product.description %}
                                        <p>{{ product.description }}</p>
                                    {% endif %}
                                </div>
                            {% endif %}

                            <div class="product-meta">
                                <h2 class="product-meta-title h4">{{ 'lang.storefront.layout.product.characteristics'|t }}</h2>
                                <div class="table-responsive">
                                    <table>
                                        <thead class="sr-only"><tr><th>{{ 'lang.storefront.layout.product.characteristics'|t }}</th></tr></thead>
                                        <tbody>
                                            {% if product.brand %}
                                                <tr class="product-brand">
                                                    <td class="label"><span title="{{ 'lang.storefront.product.brand.label'|t }}">{{ 'lang.storefront.product.brand.label'|t }}</span></td>
                                                    <td class="value">
                                                        <ul class="brand">
                                                            <li><a href="{{ product.brand.url }}" rel="tag">{{ product.brand.title }}</a></li>
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                            {% if product.reference and store.theme_options.show_product_sku == 'show' %}
                                                <tr>
                                                    <td class="label"><span>{{ 'lang.storefront.product.sku.label'|t }}</span></td>
                                                    <td class="value"><span class="sku">{{ product.reference }}</span></td>
                                                </tr>
                                            {% endif %}
                                            {% if product.barcode and store.theme_options.show_product_barcode == 'show' %}
                                                <tr>
                                                    <td class="label"><span>{{ 'lang.storefront.product.ean.label'|t }}</span></td>
                                                    <td class="value"><span class="ean">{{ product.barcode }}</span></td>
                                                </tr>
                                            {% endif %}
                                            {% if active_categories %}
                                                <tr>
                                                    <td class="label"><span title="{{ 'lang.storefront.layout.categories.title'|t }}">{{ 'lang.storefront.layout.categories.title'|t }}</span></td>
                                                    <td class="value">
                                                        <ul class="product-category">
                                                            {% for category in active_categories %}
                                                                <li><a href="{{ category.url }}" rel="tag">{{ category.title }}</a></li>
                                                            {% endfor %}
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                            {% if product.tags %}
                                                <tr class="product-tags">
                                                    <td class="label"><span class="{{ 'lang.storefront.product.tags.label'|t }}">{{ 'lang.storefront.product.tags.label'|t }}</span></td>
                                                    <td class="value">
                                                        <ul class="product-tags">
                                                            {% for tag in product.tags %}
                                                                <li><a href="{{ tag.url }}" rel="tag">{{ tag.title }}</a></li>
                                                            {% endfor %}
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                            {% for custom_field in product.custom_fields %}
                                                <tr class="product-custom-fields" id="custom_field_{{ custom_field.alias }}">
                                                    <td class="label"><span title="{{ custom_field.title }}">{{ custom_field.title }}</span></td>
                                                    <td class="value">
                                                        <ul>
                                                        {% for custom_field_value in custom_field.values %}
                                                            {% if custom_field.type == 'select' and custom_field.filter is same as(true) %}
                                                                <li><a href="{{ site_url('catalog') ~ '?filter_custom_fields=' ~ custom_field.custom_field_id ~ '['|url_encode ~ custom_field_value.id_value ~ ']'|url_encode }}" rel="tag">{{ custom_field_value.value }}</a></li>
                                                            {% else %}
                                                                <li><span rel="tag">{{ custom_field_value.value }}</span></li>
                                                            {% endif %}
                                                        {% endfor %}
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endfor %}
                                            {% if product.file %}
                                                <tr class="download">
                                                    <td class="label"><span>{{ 'lang.storefront.product.download_file.label'|t }}</span></td>
                                                    <td class="value">
                                                        <ul class="product-file">
                                                            <li><a target="_blank" href="{{ product.file }}">{{ icons('download') }}{{ 'lang.storefront.product.download_file.button'|t }}</a></li>
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                            <tr>
                                                <td class="label"><span>{{ 'lang.storefront.product.share.label'|t }}</span></td>
                                                <td class="va">
                                                    <div class="product-share">
                                                        <a href="http://www.facebook.com/sharer.php?u={{ product_url }}" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a>
                                                        <a href="http://www.facebook.com/dialog/send?app_id=229578494202981&link={{ product_url }}&redirect_uri={{ product_url }}" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-messenger') }}</a>
                                                        <a href="https://wa.me/?text={{ "#{product.title}: #{product_url}"|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp') }}</a>
                                                        <a href="https://twitter.com/share?url={{ product_url }}&text={{ character_limiter(description, 100)|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a>
                                                        <a href="https://pinterest.com/pin/create/bookmarklet/?media={{ product.image.full }}&url={{ product_url }}&description={{ product.title|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a>
                                                    </div>
                                                </td>
                                            </tr>
                                        </tbody>
                                        <caption class="sr-only">{{ 'lang.storefront.layout.product.characteristics'|t }}</caption>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Root element of PhotoSwipe. -->
                <div class="pswp" tabindex="-1" role="dialog" aria-hidden="true"><div class="pswp__bg"></div><div class="pswp__scroll-wrap"><div class="pswp__container"><div class="pswp__item"></div><div class="pswp__item"></div><div class="pswp__item"></div></div><div class="pswp__ui pswp__ui--hidden"><div class="pswp__top-bar"><div class="pswp__counter"></div><button class="pswp__button pswp__button--close" title="Close (Esc)">{{ icons('times') }}</button><button class="pswp__button pswp__button--share" title="Share">{{ icons('share') }}</button><button class="pswp__button pswp__button--fs" title="Toggle fullscreen">{{ icons('expand') }}</button><button class="pswp__button pswp__button--zoom" title="Zoom in/out">{{ icons('search-plus') }}</button><div class="pswp__preloader"><div class="pswp__preloader__icn"><div class="pswp__preloader__cut"><div class="pswp__preloader__donut"></div></div></div></div></div><div class="pswp__share-modal pswp__share-modal--hidden pswp__single-tap"><div class="pswp__share-tooltip"></div></div><button class="pswp__button pswp__button--arrow--left" title="Previous (arrow left)">{{ icons('arrow-left') }}</button><button class="pswp__button pswp__button--arrow--right" title="Next (arrow right)">{{ icons('arrow-right') }}</button><div class="pswp__caption"><div class="pswp__caption__center"></div></div></div></div></div>

            </div>
        </div>

    </div>


    {% if product.tabs or product.video_embed_url %}
        <div class="section section-padding border-bottom">
            <div class="{{ layout_container }}">

                <ul class="nav product-info-tab-list">
                    {% if product.tabs %}
                        {% for tab in product.tabs %}
                            <li><a data-toggle="tab" href="#tab-{{ tab.slug }}">{{ tab.title }}</a></li>
                        {% endfor %}
                    {% endif %}
                    {% if product.video_embed_url %}
                        <li><a data-toggle="tab" href="#tab-video">{{ 'lang.storefront.product.video.label'|t }}</a></li>
                    {% endif %}
                </ul>
                <div class="tab-content product-infor-tab-content">
                    {% if product.description or product.campaign %}
                        <div class="tab-pane fade show active" id="tab-description">
                            <div class="row">
                                <div class="col-lg-10 col-12 mx-auto">
                                    {% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                        {{ generic_macros.product_campaign_simple(product.campaign) }}
                                    {% endif %}
                                    {{ product.description  }}
                                </div>
                            </div>
                        </div>
                    {% endif %}
                    {% if product.tabs %}
                        {% for tab in product.tabs %}
                            <div class="tab-pane fade" id="tab-{{ tab.slug }}">
                                <div class="row">
                                    <div class="col-lg-10 col-12 mx-auto">
                                        {{ tab.content }}
                                    </div>
                                </div>
                            </div>
                        {% endfor %}
                    {% endif %}
                    {% if product.video_embed_url %}
                        <div class="tab-pane fade" id="tab-video">
                            <div class="row">
                                <div class="col-lg-10 col-12 mx-auto">
                                    <div class="product-video embed-responsive embed-responsive-16by9" data-service="{{ product.video_embed_url matches '/youtube/' ? 'youtube' : 'vimeo' }}" data-id="{{ product.video_embed_url|split('/')|last }}" data-ratio="16:9" data-autoscale>
                                        {% if not apps.cookies or (apps.cookies and not apps.cookies.consent_mode) %}
                                            <iframe width="560" height="315" src="{{ product.video_embed_url }}" allow="autoplay; encrypted-media" allowfullscreen title="{{ product_title }}"></iframe>
                                        {% endif %}
                                    </div>
                                </div>
                            </div>
                        </div>
                    {% endif %}
                </div>

            </div>
        </div>
    {% endif %}

    <div class="related-products hidden" data-load="related-products" data-href="{{ site_url('related-products') }}" data-products="{{ product.id }}" data-num-products="4" data-products-per-row="4" data-css-class-wrapper="product-related-products">
        <div class="section section-padding">
            <div class="{{ layout_container }}">

                <div class="section-title2 text-center">
                    <h2 class="title title-decor">{{ product.related_products.title }}</h2>
                </div>

                <div class="related-products-placement">
                    <div class="products product-related-products row row-cols-{{ mobile_products_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ products_per_row }} justify-content-center"></div>
                </div>

            </div>
        </div>
    </div>

    {% if product.guarantee.garan %}
        {{ generic_macros.guarantee_modal('product-guarantee-modal', product.guarantee.label_url) }}
    {% endif %}

{% endblock %}

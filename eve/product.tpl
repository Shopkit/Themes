{#
Description: Product Page
#}

{% macro wishlist_block(product, user) %}
    {% if user.is_logged_in %}
        {% if not product.wishlist.status %}
            <div class="wishlist"><a href="{{ product.wishlist.add_url }}" class="btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('heart') }}</a></div>
        {% else %}
            <div class="wishlist added"><a href="{{ product.wishlist.remove_url }}" class="btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('heart') }}</a></div>
        {% endif %}
    {% endif %}
{% endmacro %}

{% import _self as product_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set product_is_vendible = product.status == 1 or (product.status == 3 and product.stock.stock_backorder) %}
    {% set product_title = product.title|e_attr %}

    <section class="int-header small-header">
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            {% if product.categories|first.active %}
                <li><a href="{{ product.categories|first.url }}">{{ product.categories|first.title }}</a></li>
            {% endif %}
            <li class="active">{{ product.title }}</li>
        </ol>
    </section>

    <main class="content">
        <div class="{{ layout_container }}">
            <article class="row product-detail">

                <div class="col-md-6">
                    <div class="product-detail-left">
                        <figure>
                            {% if product.image.video_url %}
                                {# Display video with controls #}
                                <video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ product.image.full }}" class="img-responsive" width="600" aria-label="{{ product.image.alt ? product.image.alt : product_title }}">
                                    <source src="{{ product.image.video_url }}" type="video/mp4">
                                    {{ product.image.alt ? product.image.alt : product_title }}
                                </video>
                            {% else %}
                                <a href="{{ product.image.full }}" class="swipebox" title="{{ product.title|e_attr }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.full }}" alt="{{ product.image.alt ? product.image.alt : product.title|e_attr }}" title="{{ product.title|e_attr }}" class="product-image lazy"></a>
                            {% endif %}
                        </figure>

                        <ul class="row product-thumbs">
                            {% if product.images %}
                                <li class="col-xs-3 col-sm-2 col-md-3">
                                    <a href="{{ product.image.full }}" class="swipebox" title="{{ product.title|e_attr }}" {% if product.image.video_url %}data-video-url="{{ product.image.video_url }}"{% endif %}>
                                        <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.square }}" alt="{{ product.image.alt ? product.image.alt : product.title|e_attr }}" class="img-responsive lazy">
                                        {% if product.image.video_url %}<span class="video-indicator-thumb">{{ icons('play-circle') }}</span>{% endif %}
                                    </a>
                                </li>
                                {% for image in product.images %}
                                    <li class="col-xs-3 col-sm-2 col-md-3">
                                        <a href="{{ image.full }}" class="swipebox" title="{{ product.title|e_attr }}" {% if image.video_url %}data-video-url="{{ image.video_url }}"{% endif %}>
                                            <img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ image.square }}" alt="{{ image.alt ? image.alt : product.title|e_attr }}" title="{{ product.title|e_attr }}" class="img-responsive lazy">
                                            {% if image.video_url %}<span class="video-indicator-thumb">{{ icons('play-circle') }}</span>{% endif %}
                                        </a>
                                    </li>
                                {% endfor %}
                            {% endif %}
                        </ul>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="product-detail-right">
                        <h1 class="product-name product-title">{{ product.title }}</h1>

                        <span class="product-price block-price">

                            <div>

                                {% if product.price_on_request == true %}
                                    <span class="data-product-price price margin-right-sm">{{ 'lang.storefront.macros.product.price_on_request'|t }}</span>
                                    <del class="promo-price"></del>
                                {% else %}

                                    {% if product.promo == true %}
                                        <span class="data-product-price price margin-right-sm" data-price="{{ product.price_promo }}">{{ product.price_promo | money_with_sign }}</span>
                                        <del class="promo-price margin-right-sm">{{ product.price | money_with_sign }}</del>
                                    {% else %}
                                        <span class="data-product-price price margin-right-sm" data-price="{{ product.price }}">{{ product.price | money_with_sign }}</span>
                                        <del class="promo-price"></del>
                                    {% endif %}
                                {% endif %}

                                <div class="data-product-info">
                                    {% if user.wholesale is same as(true) and product.wholesale == true and store.settings.wholesale.show_regular_price %}
                                        <small class="price-non-wholesale">{{ 'lang.storefront.product.wholesale.regular_price'|t }} <span class="data-price-non-wholesale">{{ product.price_non_wholesale | money_with_sign }}</small></span>
                                    {% endif %}

                                    {% if (product.wholesale != true or (product.wholesale == true and not user.wholesale)) and product.quantity_tiers|filter(t => t.wholesale == 0 and t.qty_from == 1) is not empty %}
                                        <small class="price-non-wholesale">{{ 'lang.storefront.product.quantity_tiers.regular_price'|t }} {{ (product.tier.price_before_tier ?? product.price) | money_with_sign }}</small>
                                    {% endif %}

                                    {% if product.wholesale != true or (product.wholesale == true and not user.wholesale) %}
                                        <small class="promo-percentage {% if product.price_promo_percentage == false %}hidden{% endif %}">
                                            {{ 'lang.storefront.product.discount_info'|t([ product.price_promo_percentage == true ? product.price_promo_percentage]) }}
                                        </small>
                                    {% endif %}

                                    {% if product.tax > 0 %}
                                        {% if store.taxes_included == false %}
                                            <span class="data-product-tax"><em>{{ 'lang.storefront.product.tax.percentage_info'|t([user.l10n.tax_name, product.tax]) }}</em></span>
                                        {% else %}
                                            <span class="data-product-tax"><em>{{ 'lang.storefront.product.tax_included_info'|t([user.l10n.tax_name]) }}</em></span>
                                        {% endif %}
                                    {% endif %}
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
                            </div>

                        </span>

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
                                            <th class="text-left">{{ 'lang.storefront.product.quantity_tiers.qty'|t }}</th>
                                            <th class="text-right">{{ 'lang.storefront.product.quantity_tiers.discount'|t }}</th>
                                            <th class="text-right">{{ 'lang.storefront.product.quantity_tiers.price'|t }}</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    {% for tier in active_tiers %}
                                        <tr class="quantity-tier-row" data-qty-from="{{ tier.qty_from }}" data-qty-to="{{ tier.qty_to }}" data-unit-price="{{ tier.unit_price }}">
                                            <td class="text-left">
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

                        <div class="product-description">
                            <p>{{ product.description_short }}</p>
                        </div>

                        <div class="form-group">

                            {% if product_is_vendible %}
                                {{ form_open_cart(product.id, { 'class' : 'add-cart' }) }}

                                    {% if product.option_groups %}
                                        {% for option_groups in product.option_groups %}
                                            <div class="row margin-bottom-xs">
                                                <div class="col-sm-6">

                                                    <label class="h5 text-uppercase" for="{{ option_groups.title|slug }}">{{ option_groups.title }}</label>
                                                    <select class="form-control select-product-options" name="option[]" id="{{ option_groups.title|slug }}">
                                                        {% for option in option_groups.options %}
                                                            <option value="{{ option.id }}" data-title="{{ option.title|e_attr }}">
                                                                {{ option.title }}
                                                            </option>
                                                        {% endfor %}
                                                    </select>
                                                </div>
                                            </div>
                                        {% endfor %}
                                    {% endif %}

                                    {% if product.extra_options %}
                                        <div class="extra-options margin-bottom margin-top {{ product.option_groups or not product_is_vendible  ? 'hidden' : '' }}">
                                            {% for extra_option in product.extra_options %}
                                                {% set field_disabled = extra_option.required ? '' : 'disabled' %}
                                                {% set field_required = extra_option.required ? 'required' : '' %}
                                                {% set field_checked = extra_option.required ? 'checked' : '' %}
                                                {% set field_hidden = extra_option.required ? '' : 'hidden' %}
                                                {% set field_size = extra_option.size ? 'maxlength="'~ extra_option.size ~'"' : 'maxlength="'~ (extra_option.type == 'textarea' ? '512' : '255') ~'"' %}
                                                {% set field_tip_title = extra_option.description ~ (extra_option.description and extra_option.single_quantity and extra_option.price ? '. ' : '') ~ (extra_option.single_quantity and extra_option.price ? 'lang.storefront.product.extra_options.single_quantity_info'|t : '') %}
                                                {% set field_tip = field_tip_title ? '<span data-toggle="tooltip" data-placement="top" title="'~ field_tip_title ~'">'~ icons('question-circle') ~'</span>' : ''  %}
                                                {% set field_description = extra_option.description ? extra_option.description : 'lang.storefront.product.extra_options.type_value'|t %}

                                                <div class="extra-option margin-bottom-0 margin-top-xs well well-default {{ store.theme_options.well_default_shadow }} well-sm" data-id="{{ extra_option.alias }}">
                                                    {% if extra_option.type == 'input' %}
                                                        <div class="checkbox no-margin">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <input type="text" class="margin-top-xs form-control {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                                    {% elseif extra_option.type == 'textarea' %}
                                                        <div class="checkbox no-margin">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <textarea class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}></textarea>

                                                    {% elseif extra_option.type == 'select' %}
                                                        <div class="checkbox no-margin">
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
                                                        <div class="checkbox no-margin">
                                                            <label>
                                                                <input type="checkbox" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" value="1" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>

                                                    {% elseif extra_option.type == 'date' %}
                                                        <div class="checkbox no-margin">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <input type="text" data-datepicker class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                                    {% elseif extra_option.type == 'color' %}
                                                        <div class="checkbox no-margin">
                                                            <label>
                                                                <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                                {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }} <span class="extra-option-option-label hidden">- <span></span></span>
                                                            </label> {{ field_tip }}
                                                        </div>
                                                        <div class="list-colors {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}">
                                                            {% for option in extra_option.options %}
                                                                {% set option_background = option.type == 'color' ? 'background:'~ option.color ~';' : 'background:url('~ option.file.images.square ~') center / contain no-repeat;' %}
                                                                <label for="{{ extra_option.alias ~ '_' ~ loop.index0 }}" class="relative badge badge-md extra-option-badge margin-top-xs margin-right-xxs" data-toggle="tooltip" title="{{ option.title }}">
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

                                    {% if product.campaign and product.campaign.campaign_layout != 'minimal_layout' %}
                                        {{ generic_macros.product_campaign_block(product.campaign, product.price_vendible) }}
                                    {% endif %}

                                    {% if store.settings.rewards.active and store.settings.rewards.message_product %}
                                        <div class="callout callout-info {{ product.rewards == 0 ? 'hidden' }}">
                                            <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                            {{ store.settings.rewards.message_product|rewards_message(product.rewards) }}
                                        </div>
                                    {% endif %}

                                    {% if user.wholesale is same as(true) %}
                                        {% set effective_min_qty = product.stock.min_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.min_quantity) %}
                                        {% set effective_max_qty = product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity) %}
                                    {% else %}
                                        {% set effective_min_qty = product.stock.min_quantity %}
                                        {% set effective_max_qty = product.stock.max_quantity %}
                                    {% endif %}
                                    {% set has_extra_options = product.extra_options is not empty %}

                                    <div class="data-product-info">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <h2 class="text-uppercase h5">{{ 'lang.storefront.layout.product.quantity'|t }}</h2>
                                            </div>
                                            <div class="col-sm-12">
                                                <div class="spinner input-group" data-trigger="spinner">
                                                    <input type="text" value="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" name="qtd" data-rule="quantity" data-min="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} data-max="{{ effective_max_qty }}" {% endif %} aria-label="{{ 'lang.storefront.cart.product.qty'|t }}" {% if product.stock.stock_sold_single %} data-toggle="tooltip" data-placement="bottom" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
                                                    <div class="input-group-addon">
                                                        <a href="javascript:;" class="spin-up" data-spin="up">{{ icons('angle-up') }}</a>
                                                        <a href="javascript:;" class="spin-down" data-spin="down">{{ icons('angle-down') }}</a>
                                                    </div>
                                                </div>
                                                <button type="submit" class="btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('shopping-cart') }} {{ 'lang.storefront.layout.button.buy'|t }}</button>
                                                {{ product_macros.wishlist_block(product, user) }}
                                            </div>                                       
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
                                    </div>

                                    <div class="data-product-on-request">
                                        <div class="row">
                                            <div class="col-xs-12">
                                                <a href="{{ site_url("contact?p=") ~ 'lang.storefront.product.label'|t([product.title])|url_encode }}" class="price-on-request btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('envelope') }} {{ 'lang.storefront.product.contact.button'|t }}</a>
                                                {{ product_macros.wishlist_block(product, user) }}
                                            </div>
                                        </div>
                                    </div>

                                    {% set product_reference = product.reference and store.theme_options.show_product_sku == 'show' %}
                                    {% set product_barcode = product.barcode and store.theme_options.show_product_barcode == 'show' %}
                                    {% if product.stock.stock_show or product_reference or product_barcode %}
                                        <p class="text-light-grey small margin-top-sm margin-bottom{{ product.guarantee and not product.guarantee.garan ? ' margin-bottom-0' : '' }}">
                                            {% if product.stock.stock_show %}
                                                <span class="product-stock-qty">{{ 'lang.storefront.account.wishlist.stock_units'|t([product.stock.stock_qty]) }} {{ product_reference or product_barcode  ? ' | ' }}</span>
                                            {% endif %}
                                            {% if product_reference %}
                                                <span class="product-sku">{{ 'lang.storefront.product.sku.label'|t }} <span class="sku">{{ product.reference }}</span></span> {{ product_barcode  ? ' | ' }}
                                            {% endif %}
                                            {% if product_barcode %}
                                                <span class="product-ean">{{ 'lang.storefront.product.ean.label'|t }} <span class="ean">{{ product.barcode }}</span></span>
                                            {% endif %}
                                        </p>
                                    {% endif %}
                                    {% if product.guarantee and not product.guarantee.garan %}
                                        <p class="margin-top-0 small">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-default') }}</p>
                                    {% endif %}
                                {{ form_close() }}

                            {% elseif product.status == 3 %}
                                <div class="well well-default {{ store.theme_options.well_default_shadow }} data-product-out_of_stock">
                                    {{ 'lang.storefront.product.status.out_of_stock'|t }}
                                </div>
                                    {% if product.guarantee and not product.guarantee.garan %}
                                        <p class="margin-top-0 small">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-default') }}</p>
                                    {% endif %}
                                {{ product_macros.wishlist_block(product, user) }}

                            {% elseif product.status == 4 %}
                                <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                    {{ 'lang.storefront.product.status.soon'|t }}
                                </div>
                                {% if product.guarantee and not product.guarantee.garan %}
                                    <p class="margin-top-0">{{ generic_macros.guarantee_commercial(product.guarantee, 'text-default') }}</p>
                                {% endif %}
                                {{ product_macros.wishlist_block(product, user) }}

                            {% endif %}

                            <div id="payment-method-messaging-element"></div>

                            {% if product.custom_fields or product.brand or product.tags %}
                                <div class="table-product-attributes margin-bottom margin-top">
                                    <div class="table-responsive">
                                        <table class="table">
                                            {% if product.brand %}
                                                <tr class="product-brand">
                                                    <th>{{ 'lang.storefront.product.brand.label'|t }}</th>
                                                    <td><a href="{{ product.brand.url }}" class="text-underline text-link">{{ product.brand.title }}</a></td>
                                                </tr>
                                            {% endif %}

                                            {% if product.tags %}
                                                <tr class="product-tags">
                                                    <th>{{ 'lang.storefront.product.tags.label'|t }}</th>
                                                    <td>
                                                        <ul class="list-inline list-unstyled">
                                                            {% for tag in product.tags %}<li><a href="{{ tag.url }}" class="product-tag label label-outline">{{ tag.title }}</a></li>{% endfor %}
                                                        </ul>
                                                    </td>
                                                </tr>
                                            {% endif %}

                                            {% for custom_field in product.custom_fields %}
                                                <tr class="product-custom-fields" id="custom_field_{{ custom_field.alias }}">
                                                    <th>{{ custom_field.title }}</th>
                                                    <td>{% for custom_field_value in custom_field.values %}{{ custom_field_value.value }}{{ not loop.last ? ', ' }}{% endfor %}</td>
                                                </tr>
                                            {% endfor %}

                                            <caption class="sr-only">{{ 'lang.storefront.layout.product.characteristics'|t }}</caption>
                                        </table>
                                    </div>
                                </div>
                            {% endif %}

                            <div class="social-buttons">
                                <div class="col-xs-12 col-sm-6">
                                    {% if product.file %}
                                        <h2 class="text-uppercase h5">{{ 'lang.storefront.product.download_file.label'|t }}</h2>
                                        <a target="_blank" href="{{ product.file }}" class="colorless book">{{ icons('download') }} {{ 'lang.storefront.product.download_file.button'|t }}</a>
                                    {% endif %}
                                </div>
                                <div class="{{ product.file ? 'col-xs-12 col-sm-6' : 'col-xs-12' }}">
                                    <h2 class="text-uppercase h5">{{ 'lang.storefront.product.share.label'|t }}</h2>
                                    <ul>
                                        <li><a target="_blank" href="http://www.facebook.com/sharer.php?u={{ product.url }}" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f') }}</a></li>
                                        <li><a target="_blank" href="https://wa.me/?text={{ "#{product.title}: #{product.url}"|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp') }}</a></li>
                                        <li><a target="_blank" href="https://twitter.com/share?url={{ product.url }}&text={{ character_limiter(description, 100)|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter') }}</a></li>
                                        <li><a target="_blank" href="https://pinterest.com/pin/create/bookmarklet/?media={{ product.image.full }}&url={{ product.url }}&description={{ product.title|url_encode }}" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest') }}</a></li>
                                    </ul>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

                <div class="col-xs-12">
                    <div class="tab-container">

                        <ul class="nav nav-tabs" role="tablist">
                            <li role="presentation" class="active"><a href="#tab-details" role="tab" data-toggle="tab">{{ 'lang.storefront.product.description.label'|t }}</a></li>
                            {% if product.tabs %}
                                {% for tab in product.tabs %}
                                    <li role="presentation"><a href="#tab-{{ tab.slug }}" role="tab" data-toggle="tab">{{ tab.title }}</a></li>
                                {% endfor %}
                            {% endif %}
                            {% if product.video_embed_url %}
                                <li role="presentation"><a href="#tab-video" role="tab" data-toggle="tab">{{ 'lang.storefront.product.video.label'|t }}</a></li>
                            {% endif %}
                        </ul>

                        <div class="tab-content">
                            <div role="tabpanel" class="tab-pane active" id="tab-details">
                                <div class="col-sm-12 col-md-10 col-md-offset-1">
                                    {% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                        {{ generic_macros.product_campaign_simple(product.campaign) }}
                                    {% endif %}
                                    {{ product.description  }}
                                </div>
                            </div>

                            {% if product.tabs %}
                                {% for tab in product.tabs %}
                                    <div role="tabpanel" class="tab-pane" id="tab-{{ tab.slug }}">
                                        <div class="col-sm-12 col-md-10 col-md-offset-1">
                                            {{ tab.content }}
                                        </div>
                                    </div>
                                {% endfor %}
                            {% endif %}

                            <div role="tabpanel" class="tab-pane" id="tab-video">
                                {% if product.video_embed_url %}
                                    <div class="col-sm-12 col-md-10 col-md-offset-1">
                                        <div class="product-video embed-responsive embed-responsive-16by9" data-service="{{ product.video_embed_url matches '/youtube/' ? 'youtube' : 'vimeo' }}" data-id="{{ product.video_embed_url|split('/')|last }}" data-ratio="16:9" data-autoscale>
                                            {% if not apps.cookies or (apps.cookies and not apps.cookies.consent_mode) %}
                                                <iframe width="560" height="315" src="{{ product.video_embed_url }}" allow="autoplay; encrypted-media" allowfullscreen title="{{ product_title }}"></iframe>
                                            {% endif %}
                                        </div>
                                    </div>
                                {% endif %}
                            </div>
                        </div>

                    </div>
                </div>

                <div class="col-xs-12">
                    <div class="related-products hidden" data-load="related-products" data-products="{{ product.id }}" data-num-products="4" data-products-per-row="4" data-css-class-wrapper="product-related-products">
                        <h3 class="text-center margin-bottom">{{ product.related_products.title }}</h3>
                        <div class="related-products-placement"></div>
                    </div>
                </div>

            </article>
        </div>
    </main>

    {% if product.guarantee.garan %}
        {{ generic_macros.guarantee_modal('product-guarantee-modal', product.guarantee.label_url) }}
    {% endif %}

{% endblock %}

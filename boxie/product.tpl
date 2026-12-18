{#
Description: Product Page
#}

{% macro wishlist_block(product, store) %}
    {% if store.settings.cart.users_registration != 'disabled' %}
        {% if not product.wishlist.status %}
            <a href="{{ product.wishlist.add_url }}" class="card-favorite" aria-label="{{ 'lang.storefront.layout.wishlist.title'|t }}">
                {{ icons('heart') }}
            </a>
        {% else %}
            <a href="{{ product.wishlist.remove_url }}" class="card-favorite added" aria-label="{{ 'lang.storefront.layout.wishlist.title'|t }}">
                {{ icons('heart') }}
            </a>
        {% endif %}
    {% endif %}
{% endmacro %}

{% macro qty_limits_tag(device, min_qty, max_qty) %}
    {% if min_qty or max_qty %}
        {% set min_unit = min_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
        {% set max_unit = max_qty == 1 ? 'lang.storefront.product.qty_unit_one'|t : 'lang.storefront.product.qty_unit'|t %}
        {% set visibility_class = device == 'mobile' ? 'd-inline-flex d-md-none' : 'd-none d-md-flex' %}

        <small class="text-muted help-block qty-limits {{ visibility_class  }} mt-2">
            {% if min_qty and max_qty %}
                {{ 'lang.storefront.product.qty_info_min_max'|t|format(min_qty, min_unit, max_qty, max_unit) }}
            {% elseif min_qty %}
                {{ 'lang.storefront.product.qty_info_min'|t|format(min_qty, min_unit) }}
            {% elseif max_qty %}
                {{ 'lang.storefront.product.qty_info_max'|t|format(max_qty, max_unit) }}
            {% endif %}
        </small>
    {% endif %}
{% endmacro %}

{% import _self as product_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set product_is_vendible = product.status == 1 or (product.status == 3 and product.stock.stock_backorder) %}
    {% set product_title = product.title|e_attr %}
    {% set product_url = product.url %}

    <div class="breadcrumbs hidden-xs">
        <div class="{{ layout_container }}">
            <ul class="breadcrumbs-list">
                <li class="breadcrumbs-item">
                    <a class="breadcrumbs-link" href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a>
                </li>
                {% if product.categories|first.active %}
                    <li class="breadcrumbs-item">
                        <a class="breadcrumbs-link" href="{{ product.categories|first.url }}">{{ product.categories|first.title }}</a>
                    </li>
                {% endif %}
                <li class="breadcrumbs-item">{{ product_title }}</li>
            </ul>
        </div>
    </div>

    <div class="product-detail section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col-xl-7">
                    <div class="card-gallery">

                        <div class="card-container" id="gallery">
                            <div class="card-slider">
                                <div class="card-slide">
                                    <a class="card-preview" data-image="{{ product.image.full }}" data-zoom-image="{{ product.image.full }}" {% if product.image.video_url %}data-video-url="{{ product.image.video_url }}" data-video-alt="{{ product.image.alt ? product.image.alt : product_title|e_attr }}"{% endif %} href="#">
                                        <img class="card-pic lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.square }}" alt="{{ product_title|e_attr }}">
                                        {% if product.image.video_url %}<span class="video-indicator-thumb">{{ icons('play-circle') }}</span>{% endif %}
                                    </a>
                                </div>
                                {% for image in product.images %}
                                    <div class="card-slide">
                                        <a class="card-preview" data-image="{{ image.full }}" data-zoom-image="{{ image.full }}" {% if image.video_url %}data-video-url="{{ image.video_url }}" data-video-alt="{{ image.alt ? image.alt : product_title|e_attr }}"{% endif %} href="#">
                                            <img class="card-pic lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ image.square }}" alt="{{ product_title|e_attr }}">
                                            {% if image.video_url %}<span class="video-indicator-thumb">{{ icons('play-circle') }}</span>{% endif %}
                                        </a>
                                    </div>
                                {% endfor %}

                            </div>
                        </div>

                        <div class="card-wrap">
                            {% if product.price_promo_percentage == true %}
                                <div class="card-status card-status_sale promo-percentage">-<span class="data-promo-percentage">{{ product.price_promo_percentage }}</span>%</div>
                            {% endif %}
                            <div class="card-preview">
                                {% if product.image.video_url %}
                                    {# Display video with controls #}
                                    <video controls muted playsinline webkit-playsinline preload="auto" data-autoplay-sound="true" poster="{{ product.image.full }}" class="card-pic js-zoom img-responsive" width="600" aria-label="{{ product.image.alt ? product.image.alt : product_title|e_attr }}">
                                        <source src="{{ product.image.video_url }}" type="video/mp4">
                                        {{ product.image.alt ? product.image.alt : product_title|e_attr }}
                                    </video>
                                {% else %}
                                    <img class="card-pic js-zoom lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image.full }}" data-zoom-image="{{ product.image.full }}" alt="{{ product.image.alt ? product.image.alt : product_title|e_attr }}">
                                {% endif %}
                            </div>
                            <div class="card-icon">
                                {{ icons('zoom-in') }}
                            </div>
                        </div>

                    </div>
                </div>

                <div class="col-xl-5">
                    <div class="card-inner">
                        <h1 class="card-title title product-title">{{ product_title }}</h1>
                        {% if product.guarantee.garan or (product.eprel.icons and product.eprel.sheet_url) %}
                            <p class="margin-top-sm product-guarantee-labels">
                                {% if product.guarantee.garan %}
                                    {{ generic_macros.guarantee_label(product.guarantee, 'product-guarantee-modal') }}
                                {% endif %}
                                {% if product.eprel.icons and product.eprel.sheet_url %}
                                <a href="{{ product.eprel.sheet_url }}" target="_blank" rel="noopener" class="energy-label-link">
                                    {% for icon in product.eprel.icons %}
                                        <img src="{{ icon }}" alt="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" title="{{ 'lang.storefront.layout.product.energy_label.alt'|t }}" width="55" class="img-center">
                                    {% endfor %}
                                </a>
                                {% endif %}
                            </p>
                        {% endif %}
                        <div class="card-details">
                            <div class="card-prices">
                                {% if product.price_on_request == true %}
                                    <span class="card-old hidden"></span>
                                    <span class="card-actual">{{ 'lang.storefront.macros.product.price_on_request'|t }}</span>
                                {% else %}
                                    {% if product.promo == true %}
                                        <span class="card-old">{{ product.price | money_with_sign }}</span>
                                        <span class="card-actual" data-price="{{ product.price_promo }}">{{ product.price_promo | money_with_sign }}</span>
                                    {% else %}
                                        <span class="card-old hidden"></span>
                                        <span class="card-actual" data-price="{{ product.price }}">{{ product.price | money_with_sign }}</span>
                                    {% endif %}
                                {% endif %}
                            </div>
                            <div class="data-product-info">
                                <div>
                                    {% if user.wholesale is same as(true) and product.wholesale == true and store.settings.wholesale.show_regular_price %}
                                        <div class="small text-light-gray">{{ 'lang.storefront.product.wholesale.regular_price'|t }} <span class="data-price-non-wholesale">{{ product.price_non_wholesale | money_with_sign }}</span></div>
                                    {% endif %}

                                    {% if (product.wholesale != true or (product.wholesale == true and not user.wholesale)) and product.quantity_tiers|filter(t => t.wholesale == 0 and t.qty_from == 1) is not empty %}
                                        <div class="small text-light-gray">{{ 'lang.storefront.product.quantity_tiers.regular_price'|t }} {{ (product.tier.price_before_tier ?? product.price) | money_with_sign }}</div>
                                    {% endif %}

                                    {% if product.wholesale != true or (product.wholesale == true and not user.wholesale) %}
                                        <div class="small text-light-gray promo-percentage {% if product.price_promo_percentage == false %}hidden{% endif %}">
                                            {{ 'lang.storefront.product.discount_info'|t([ product.price_promo_percentage == true ? product.price_promo_percentage]) }}
                                        </div>
                                    {% endif %}

                                    {% if product.tax > 0 %}
                                        {% if store.taxes_included == false %}
                                            <div class="small text-light-gray">{{ 'lang.storefront.product.tax.percentage_info'|t([user.l10n.tax_name, product.tax]) }}</div>
                                        {% else %}
                                            <div class="small text-light-gray">{{ 'lang.storefront.product.tax_included_info'|t([user.l10n.tax_name]) }}</div>
                                        {% endif %}
                                    {% endif %}
                                </div>
                            </div>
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

                        {% set product_reference = product.reference and store.theme_options.show_product_sku == 'show' %}
                        {% set product_barcode = product.barcode and store.theme_options.show_product_barcode == 'show' %}
                        {% if product.stock.stock_show or product_reference or product_barcode %}
                            {% if product.stock.stock_show %}
                                <div class="card-stock">Stock:<span class="stock"><span class="data-product-stock_qty stock-number">{{ 'lang.storefront.account.wishlist.stock_units'|t([product.stock.stock_qty]) }}</span> </div>
                            {% endif %}
                            {% if product_reference %}
                                <div class="card-code">{{ 'lang.storefront.product.sku.label'|t }}<span class="card-number sku">{{ product.reference }}</span></div>
                            {% endif %}
                            {% if product_barcode %}
                                <div class="card-code">{{ 'lang.storefront.product.ean.label'|t }}<span class="card-number ean">{{ product.barcode }}</span></div>
                            {% endif %}
                        {% endif %}
                        {% if product.guarantee and not product.guarantee.garan %}
                            <p class="margin-top-0">{{ generic_macros.guarantee_commercial(product.guarantee, 'card-code') }}</p>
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

                        {{ form_open_cart(product.id, { 'class' : 'add-cart' }) }}

                            {% if product.option_groups and product_is_vendible %}
                                <div class="product-options margin-bottom">
                                    {% for option_groups in product.option_groups %}

                                        <label for="{{ option_groups.title|slug }}">{{ option_groups.title }}</label>

                                        <select class="form-control select-product-options" name="option[]" id="{{ option_groups.title|slug }}">
                                            {% for option in option_groups.options %}
                                                <option value="{{ option.id }}" data-title="{{ option.title }}">
                                                    {{ option.title }}
                                                </option>
                                            {% endfor %}
                                        </select>
                                    {% endfor %}
                                </div>
                            {% endif %}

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

                                        <div class="extra-option margin-top-xs  well-default {{ store.theme_options.well_default_shadow }} well-sm" data-id="{{ extra_option.alias }}">
                                            {% if extra_option.type == 'input' %}
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                        {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                    </label> {{ field_tip }}
                                                </div>
                                                <input type="text" class="margin-top-xs form-control {{ field_hidden }}" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                            {% elseif extra_option.type == 'textarea' %}
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                        {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                    </label> {{ field_tip }}
                                                </div>
                                                <textarea class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}></textarea>

                                            {% elseif extra_option.type == 'select' %}
                                                <div class="checkbox">
                                                    <label class="margin-0">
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
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" value="1" {{ field_required }} {{ field_checked }}>
                                                        {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                    </label> {{ field_tip }}
                                                </div>

                                            {% elseif extra_option.type == 'date' %}
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" data-target="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" data-price="{{ extra_option.price }}" {{ field_required }} {{ field_checked }}>
                                                        {{ extra_option.title }}{{ extra_option.price ? ' - ' ~ extra_option.price_formatted : '' }}
                                                    </label> {{ field_tip }}
                                                </div>
                                                <input type="text" data-datepicker class="form-control {{ field_hidden }} margin-top-xs" name="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" id="{{ 'extra_options[' ~ extra_option.alias ~ ']' }}" placeholder="{{ field_description }}" {{ field_required }} {{ field_disabled }} {{ field_size }}>

                                            {% elseif extra_option.type == 'color' %}
                                                <div class="checkbox">
                                                    <label class="margin-0">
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

                            {% if user.wholesale is same as(true) %}
                                {% set effective_min_qty = product.stock.min_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.min_quantity) %}
                                {% set effective_max_qty = product.stock.max_quantity_wholesale ?? (product.wholesale == true ? null : product.stock.max_quantity) %}
                            {% else %}
                                {% set effective_min_qty = product.stock.min_quantity %}
                                {% set effective_max_qty = product.stock.max_quantity %}
                            {% endif %}
                            {% set has_extra_options = product.extra_options is not empty %}

                            {% if product_is_vendible %}
                                <div class="card-control data-product-info">
                                    <div class="card-counter">
                                        <div class="counter">
                                            <button class="counter-btn counter-btn_minus" type="button" aria-label="{{ 'lang.storefront.cart.product.qty'|t }}">
                                                {{ icons('angle-left') }}
                                            </button>
                                            <input class="counter-input" type="text" name="qtd" value="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" data-min="{{ (has_extra_options and not product.stock.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} data-max="{{ effective_max_qty }}" {% endif %} size="3" aria-label="{{ 'lang.storefront.cart.product.qty'|t }}" {% if product.stock.stock_sold_single %} data-toggle="tooltip" data-placement="top" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
                                            <button class="counter-btn counter-btn_plus" type="button" aria-label="{{ 'lang.storefront.cart.product.qty'|t }}">
                                                {{ icons('angle-right') }}
                                            </button>
                                        </div>
                                        {{ product_macros.qty_limits_tag('mobile', effective_min_qty, effective_max_qty) }}
                                    </div>
                                    <button type="submit" class="card-btn btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.buy'|t }}</button>

                                    {{ product_macros.wishlist_block(product, store) }}

                                </div>
                                {{ product_macros.qty_limits_tag('desktop', effective_min_qty, effective_max_qty) }}

                                <div class="card-control data-product-on-request">
                                    <a href="{{ site_url("contact?p=") ~ 'lang.storefront.product.label'|t([product.title])|url_encode }}" class="card-btn btn btn-primary {{ store.theme_options.button_primary_shadow }} price-on-request">{{ icons('envelope') }}&nbsp;{{ 'lang.storefront.product.contact.button'|t }}</a>
                                    {{ product_macros.wishlist_block(product, store) }}
                                </div>
                            {% elseif product.status == 3 %}
                                <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                    {{ 'lang.storefront.product.status.out_of_stock'|t }}
                                </div>
                            {% elseif product.status == 4 %}
                                <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                    {{ 'lang.storefront.product.status.soon'|t }}
                                </div>
                            {% endif %}

                        {{ form_close() }}

                        <div id="payment-method-messaging-element"></div>

                        <div class="table-product-attributes text-left margin-top">
                            <div class="table-responsive no-margin">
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
                                                {% for tag in product.tags %}<li><a href="{{ tag.url }}" class="product-tag badge badge-pill badge-light badge-outline">{{ tag.title }}</a></li>{% endfor %}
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

                                    {% if product.file %}
                                        <tr class="download">
                                            <th>{{ 'lang.storefront.product.download_file.label'|t }}</th>
                                            <td>
                                                <a target="_blank" href="{{ product.file }}">{{ icons('download', 'feather-16') }} {{ 'lang.storefront.product.download_file.button'|t }}</a>
                                            </td>
                                        </tr>
                                    {% endif %}

                                    <tr>
                                        <th>{{ 'lang.storefront.product.share.label'|t }}</th>
                                        <td>
                                            <div class="share">
                                                <a target="_blank" href="http://www.facebook.com/sharer.php?u={{ product_url }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook', 'feather-20') }}</a> &nbsp;
                                                <a target="_blank" href="http://www.facebook.com/dialog/send?app_id=229578494202981&link={{ product_url }}&redirect_uri={{ product_url }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-messenger') }}</a> &nbsp;
                                                <a target="_blank" href="https://wa.me/?text={{ "#{product.title}: #{product_url}"|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp') }}</a> &nbsp;
                                                <a target="_blank" href="https://twitter.com/share?url={{ product_url }}&text={{ character_limiter(description, 100)|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter', 'feather-20') }}</a> &nbsp;
                                                <a target="_blank" href="https://pinterest.com/pin/create/bookmarklet/?media={{ product.image.full }}&url={{ product_url }}&description={{ product.title|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest-p') }}</a>
                                            </div>
                                        </td>
                                    </tr>
                                    <caption class="sr-only">{{ 'lang.storefront.layout.product.characteristics'|t }}</caption>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    {% if product.description or product.campaign or product.tabs or product.video_embed_url %}
        <div class="details section">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-xl-6">
                        <ul class="nav" role="tablist">
                            {% if product.description or product.campaign %}
                                <li class="nav-item" role="presentation"><a class="nav-link active" href="#tab-details" role="tab" data-toggle="tab"><h2 class="details-title title">{{ 'lang.storefront.product.description.label'|t }}</h2></a></li>
                            {% endif %}
                            {% if product.tabs %}
                                {% for tab in product.tabs %}
                                    <li class="nav-item" role="presentation"><a class="nav-link" href="#tab-{{ tab.slug }}" role="tab" data-toggle="tab"><h2 class="details-title title">{{ tab.title }}</h2></a></li>
                                {% endfor %}
                            {% endif %}
                            {% if product.video_embed_url %}
                                <li class="nav-item" role="presentation"><a class="nav-link" href="#tab-video" role="tab" data-toggle="tab"><h2 class="details-title title">{{ 'lang.storefront.product.video.label'|t }}</h2></a></li>
                            {% endif %}
                        </ul>
                    </div>
                    <div class="col-xl-6">
                        <div class="details-list">
                            <div class="tab-content details-item">
                                {% if product.description or product.campaign %}
                                    <div role="tabpanel" class="tab-pane active details-text" id="tab-details">
                                        {% if product.campaign and product.campaign.campaign_layout == 'minimal_layout' %}
                                            {{ generic_macros.product_campaign_simple(product.campaign) }}
                                        {% endif %}
                                        {% if product.description %}
                                            {{ product.description }}
                                        {% endif %}
                                    </div>
                                {% endif %}

                                {% if product.tabs %}
                                    {% for tab in product.tabs %}
                                        <div role="tabpanel" class="tab-pane details-text" id="tab-{{ tab.slug }}">
                                            {{ tab.content }}
                                        </div>
                                    {% endfor %}
                                {% endif %}

                                <div role="tabpanel" class="tab-pane details-text" id="tab-video">
                                    {% if product.video_embed_url %}
                                        <div class="product-video embed-responsive embed-responsive-16by9" data-service="{{ product.video_embed_url matches '/youtube/' ? 'youtube' : 'vimeo' }}" data-id="{{ product.video_embed_url|split('/')|last }}" data-ratio="16:9" data-autoscale>
                                            {% if not apps.cookies or (apps.cookies and not apps.cookies.consent_mode) %}
                                                <iframe width="560" height="315" src="{{ product.video_embed_url }}" allow="autoplay; encrypted-media" allowfullscreen title="{{ product_title }}"></iframe>
                                            {% endif %}
                                        </div>
                                    {% endif %}
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    {% endif %}

    <div class="related-products section hidden" data-load="related-products" data-products="{{ product.id }}" data-num-products="9" data-products-per-row="{{ products_per_row }}" data-css-class-wrapper="product-related-products products-list">
        <div class="{{ layout_container }}">
            <h2 class="products-title title title_mb-lg">{{ product.related_products.title }}</h2>
            <div class="slider-container">
                <div class="related-products-placement"></div>
            </div>
        </div>
    </div>

    {% if product.guarantee.garan %}
        {{ generic_macros.guarantee_modal('product-guarantee-modal', product.guarantee.label_url) }}
    {% endif %}

{% endblock %}

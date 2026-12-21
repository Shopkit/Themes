{#
Description: Confirm order page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

<section class="int-header">
    <h2>{{ 'lang.storefront.cart.confirm.title'|t }}</h2>
    <ol class="breadcrumb">
        <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
        <li><a href="{{ site_url('cart') }}">{{ 'lang.storefront.cart.title'|t }}</a></li>
        <li><a href="{{ site_url('cart/data') }}">{{ 'lang.storefront.cart.data.title'|t }}</a></li>
        <li><a href="{{ site_url('cart/payment') }}">{{ 'lang.storefront.cart.payment.title'|t }}</a></li>
        <li class="active">{{ 'lang.storefront.cart.confirm.title'|t }}</li>
    </ol>
</section>

<main class="content">
    <div class="shopping-cart">
        <div class="{{ layout_container }}">

            {% if cart.items %}
                {{ form_open('cart/complete', { 'role' : 'form' }) }}
                    <div class="row">
                        <div class="col-md-8">

                            {% if errors.form %}
                                <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }}">
                                    <h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
                                    {{ errors.form }}
                                </div>
                            {% endif %}

                            {% if warnings.form %}
                                <div class="callout callout-warning {{ store.theme_options.well_warning_shadow }}">
                                    <h4>{{ 'lang.storefront.layout.events.form.warning'|t }}</h4>
                                    {{ warnings.form }}
                                </div>
                            {% endif %}

                            {% if success.form %}
                                <div class="callout callout-success {{ store.theme_options.well_success_shadow }}">
                                    <h4>{{ 'lang.storefront.layout.events.form.success'|t }}</h4>
                                    {{ success.form }}
                                </div>
                            {% endif %}

                            {{ generic_macros.cart_notice() }}

                            <div class="cart-table-container">

                                <h3 class="margin-bottom-md margin-top-0">{{ 'lang.storefront.cart.title'|t }}</h3>

                                <div class="table-responsive well-featured {{ store.theme_options.well_featured_shadow }} hidden-xs">
                                    <table class="cart-table table table-cart margin-bottom-0">
                                        <thead>
                                            <tr>
                                                <td align="left" colspan="2">{{ 'lang.storefront.account.orders.order.product.title'|t }}</td>
                                                <td align="right">{{ 'lang.storefront.layout.product.quantity'|t }}</td>
                                                <td align="right">{{ 'lang.storefront.layout.subtotal.title'|t }}</td>
                                            </tr>
                                        </thead>
                                        <tbody>

                                            {% for item in cart.items %}
                                                <tr>
                                                    <td class="cart-img"><figure><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy"></figure></td>
                                                    <td align="left">
                                                        <h5 class="product-name margin-bottom-xxs normal"><a href="{{ item.product_url }}">{{ item.title }}</a></h5>

                                                        <div class="unit-price text-muted small">{{ 'lang.storefront.cart.product.unit_price.label'|t }} <span class="semi-bold">{{ item.price | money_with_sign }}</span></div>
                                                        {% if item.guarantee %}
                                                            <div class="margin-top-0 small">
                                                                {% if item.guarantee.garan %}
                                                                    {{ generic_macros.guarantee_label(item.guarantee, 'guarantee-product-' ~ item.product_id, true) }}
                                                                {% else %}
                                                                    {{ generic_macros.guarantee_commercial(item.guarantee) }}
                                                                {% endif %}
                                                            </div>
                                                        {% endif %}

                                                        {% if item.extras %}
                                                            <div class="items-extra-wrapper">
                                                                <a href="#item-extra-{{ item.item_id }}" class=" margin-top-xxs inline-block small text-default" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                                <ul class="list-group extra-options collapse margin-bottom-0 margin-top-xs" id="item-extra-{{ item.item_id }}">
                                                                    {% for key, extra in item.extras %}
                                                                        <li class="list-group-item">
                                                                            <span class="badge">{{ extra.price ?  extra.price | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }}</span>
                                                                            <h6 class="no-margin semi-bold">{{ extra.title }}</h6>
                                                                            <div class="text-truncate small margin-top-xxs" style="max-width: 200px; min-width: 100%" data-toggle="tooltip" title="{{ extra.value }}"><span class="text-muted">{{ extra.qty }}x</span> {{ extra.value }}</div>
                                                                        </li>
                                                                    {% endfor %}
                                                                </ul>
                                                            </div>
                                                        {% endif %}
                                                    </td>
                                                    <td align="right">{{ item.qty }}</td>
                                                    <td align="right"><span class="product-total">{{ item.subtotal | money_with_sign }}</span></td>
                                                </tr>
                                            {% endfor %}

                                        </tbody>
                                    <tfoot>
                    {% if store.settings.guarantee_info_active %}
                        <tr><td colspan="4"><small><a href="#guarantee-information-modal" data-toggle="modal" class="text-underline">{{ 'lang.storefront.guarantee.title'|t }}</a></small></td></tr>
                    {% endif %}
                </tfoot>
            </table>
                                </div>

                                <div class="mobile-cart well-featured {{ store.theme_options.well_featured_shadow }} margin-bottom visible-xs">
                                    {% for item in cart.items %}
                                        <div class="cart-item" data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                            <div class="cart-item-header">
                                                <div class="cart-img">
                                                    <a href="{{ item.product_url }}"><img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.title|e }}" title="{{ item.title|e }}"></a>
                                                </div>

                                                <div class="cart-item-details">
                                                    <div class="cart-item-title">
                                                        <a href="{{ item.product_url }}" class="semi-bold"><h6>{{ item.title }}</h6></a>
                                                        <div class="unit-price text-muted small">{{ 'lang.storefront.cart.product.unit_price.label'|t }} <span class="semi-bold">{{ item.price | money_with_sign }}</span></div>
                                                        {% if item.guarantee %}
                                                            <div class="margin-top-0 small">
                                                                {% if item.guarantee.garan %}
                                                                    {{ generic_macros.guarantee_label(item.guarantee, 'guarantee-product-' ~ item.product_id, true) }}
                                                                {% else %}
                                                                    {{ generic_macros.guarantee_commercial(item.guarantee) }}
                                                                {% endif %}
                                                            </div>
                                                        {% endif %}
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="cart-item-controls">
                                                {% if item.extras %}
                                                    <div class="cart-item-extras well-default {{ store.theme_options.well_default_shadow }}">
                                                        <a href="#mobile-item-extra-{{ item.item_id }}" class="inline-block small" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                        <ul class="list-group extra-options collapse margin-bottom-0 margin-top-xs" id="mobile-item-extra-{{ item.item_id }}">
                                                            {% for key, extra in item.extras %}
                                                                <li class="list-group-item">
                                                                    <div class="list-group-item-header">
                                                                        <h6 class="margin-0 semi-bold">{{ extra.title }}</h6>
                                                                        <span class="badge badge-transparent normal"><span class="text-muted">{{ extra.qty }}x</span> {{ extra.price ?  extra.price | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }}</span>
                                                                    </div>
                                                                    <div class="text-truncate small margin-top-xxs" style="max-width: 200px; min-width: 100%" data-toggle="tooltip" title="{{ extra.value }}">{{ extra.value }}</div>
                                                                </li>
                                                            {% endfor %}
                                                        </ul>
                                                    </div>
                                                {% endif %}

                                                <div class="cart-item-actions">
                                                    <div class="form-group">
                                                        {{ 'lang.storefront.cart.confirm.item.qty'|t([item.qty]) }}
                                                    </div>

                                                    <div class="cart-item-subtotal">
                                                        <span class="cart-price bold price">{{ item.subtotal | money_with_sign }}</span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    {% endfor %}
                                    {% if store.settings.guarantee_info_active %}
                                        <div class="cart-item"><small><a href="#guarantee-information-modal" data-toggle="modal" class="text-underline">{{ 'lang.storefront.guarantee.title'|t }}</a></small></div>
                                    {% endif %}
                                </div>

                                <hr>

                                {% if user.payment_method or user.shipping_method %}
                                    <div class="row word-break">
                                        {% if user.payment_method %}
                                            <div class="col-sm-6">
                                                <h3>{{ 'lang.storefront.order.payment.title'|t }}</h3>
                                                <p>{{ user.payment_method.title }}</p>
                                                {% if user.payment == 'pick_up' and user.pick_up_location %}
                                                    <p><strong>{{ 'lang.storefront.order.pick_up_address'|t }}</strong><br>{{ user.pick_up_location.name }}<br>{{ user.pick_up_location.address }} {{ user.pick_up_location.address_extra }}<br>{{ user.pick_up_location.zip_code }} {{ user.pick_up_location.city }}<br>{{ user.pick_up_location.country }}</p>
                                                {% endif %}
                                            </div>
                                        {% endif %}
                                        {% if user.shipping_method %}
                                            <div class="col-sm-6">
                                                <h3>{{ 'lang.storefront.order.shipment'|t }}</h3>
                                                <p>{{ user.shipping_method.title }}</p>
                                            </div>
                                        {% endif %}
                                    </div>
                                {% endif %}

                                <hr>

                                <div class="row">
                                    <div class="col-sm-6">
                                        <h3>{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>
                                        {{ user.email }}<br>
                                        {% if store.settings.cart.field_fiscal_id != 'hidden' %}
                                            {{ user.l10n.tax_id_abbr }}: {{ user.fiscal_id ? user.fiscal_id : 'n/a' }}<br>
                                        {% endif %}
                                        {% if store.settings.cart.field_company != 'hidden' %}
                                            {{ 'lang.storefront.order.client.company'|t }}: {{ user.company ? user.company : 'n/a' }}
                                        {% endif %}
                                    </div>
                                </div>

                                <div class="confirm-data word-break">
                                    <div class="row">
                                        {% if not cart.is_digital %}
                                            <div class="col-sm-6">
                                                <h3>{{ 'lang.storefront.order.delivery.address'|t }}</h3>
                                                <p>
                                                    {{ user.delivery.name }}<br>
                                                    {{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
                                                    {{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
                                                    {{ user.delivery.country }}
                                                </p>
                                                {% if store.settings.cart.field_delivery_phone != 'hidden' %}
                                                    <p>
                                                        {{ user.delivery.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.delivery.phone : '' }}
                                                    </p>
                                                {% endif %}
                                            </div>
                                            <div class="visible-xs margin-bottom"></div>
                                        {% endif %}
                                        <div class="col-sm-6">
                                            <h3>{{ 'lang.storefront.order.billing.address'|t }}</h3>
                                            <p>
                                                {{ user.billing.name }}<br>
                                                {{ user.billing.address }} {{ user.billing.address_extra }}<br>
                                                {{ user.billing.zip_code }} {{ user.billing.city }}<br>
                                                {{ user.billing.country }}
                                            </p>
                                            {% if store.settings.cart.field_billing_phone != 'hidden' %}
                                                <p>
                                                    {{ user.billing.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.billing.phone : '' }}
                                                </p>
                                            {% endif %}
                                        </div>
                                    </div>
                                </div>

                                {% if user.observations %}
                                    <h3>{{ 'lang.storefront.order.observations'|t }}</h3>
                                    <p>{{ user.observations|nl2br }}</p>
                                {% endif %}

                                {% if user.custom_field %}
                                    <hr>
                                    <div>
                                        {% for custom_fields_key, custom_fields in user.custom_field %}
                                            {% set custom_field = custom_fields|json_decode %}
                                            <h3 class="margin-bottom-md">{{ custom_field.title }}</h3>
                                            {% if custom_field.data %}
                                                {% for data in custom_field.data %}
                                                    <p><strong>{{ data.key }}</strong>: {{ data.value }}</p>
                                                {% endfor %}
                                            {% else %}
                                                <p><strong>{{ custom_field.key }}</strong>: {{ custom_field.value }}</p>
                                            {% endif %}
                                            {{ loop.last ? '' : '<hr>' }}
                                        {% endfor %}
                                    </div>
                                {% endif %}

                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="cart-totals well-featured {{ store.theme_options.well_featured_shadow }}">

                                <h3 class="margin-top-0">{{ 'lang.storefront.cart.order_summary.title'|t }}</h3>

                                <table class="cart-table cart-resume">
                                    <tr>
                                        <td>
                                            <p class="cart-total bold">{{ 'lang.storefront.layout.subtotal.title'|t }} <span class="bold pull-right price">{{ cart.subtotal | money_with_sign }}<span></p>
                                        </td>
                                    </tr>

                                    {% if cart.discount %}
                                        <tr>
                                            <td>
                                                <a class="link-inherit margin-bottom-0 bold text-left" data-toggle="collapse" href="#discount-detail" role="button" aria-expanded="true" aria-controls="discount-detail">{{ 'lang.storefront.order.discount'|t }} {{ icons('angle-down') }} <span class="bold pull-right price">{{ '- ' ~ cart.discount | money_with_sign }}</span></a>
                                            </td>
                                        </tr>
                                        <div class="collapse in" id="discount-detail">
                                            {% if cart.coupon %}
                                                <tr>
                                                    <td>
                                                        <p class="margin-bottom-0 margin-left-xs text-muted">{{ 'lang.storefront.order.discount.coupon'|t }} <span class="pull-right price">{{ cart.coupon.type == 'shipping' ? 'lang.storefront.cart.order_summary.free_shipping'|t : '- ' ~ cart.coupon.discount | money_with_sign }}</span></p>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                            {% if cart.rewards %}
                                                <tr>
                                                    <td>
                                                        <p class="margin-bottom-0 margin-left-xs text-muted">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }} <span class="pull-right price">{{ '- ' ~ cart.rewards.discount | money_with_sign }}</span></p>
                                                    </td>
                                                </tr>
                                            {% endif %}
                                        </div>
                                    {% endif %}

                                    <tr>
                                        <td>
                                            <p class="margin-bottom-0 bold text-left">{{ 'lang.storefront.cart.order_summary.shipping.title'|t }} <span class="text-dark pull-right price">{{ cart.shipping_methods ? (user.shipping_method ? (cart.coupon.type == 'shipping' or cart.total_shipping == 0 ? 'lang.storefront.cart.order_summary.shipping_total.free'|t : cart.total_shipping | money_with_sign) : (user.payment == 'pick_up' ? 'lang.storefront.cart.order_summary.shipping_total.free'|t : 'n/a')) : cart.total_shipping | money_with_sign }}</span></p>
                                        </td>
                                    </tr>

                                    {% if cart.total_payment %}
                                        <tr>
                                            <td>
                                                <p class="margin-bottom-0 bold text-left">{{ 'lang.storefront.cart.order_summary.total_payment'|t }} <span data-toggle="tooltip" data-placement="top" title="{{ user.payment_method.title }}">{{ icons('question-circle') }}</span> <span class="text-dark pull-right price">{{ cart.total_payment | money_with_sign }}</span></p>
                                            </td>
                                        </tr>
                                    {% endif %}

                                    {% if not store.taxes_included or cart.total_taxes == 0 %}
                                        <tr>
                                            <td>
                                                <p class="margin-bottom-xxs bold text-left">{{ user.l10n.tax_name }} <span class="text-dark pull-right price">{{ cart.total_taxes | money_with_sign }}</span></p>
                                            </td>
                                        </tr>
                                    {% endif %}

                                    <tr>
                                        <td>
                                            <p class="cart-total bold h4">{{ 'lang.storefront.order.total'|t }} <span class="bold h4 pull-right price">{{ cart.total | money_with_sign }}<span></p>
                                            {% if store.taxes_included and cart.total_taxes > 0 %}
                                                <div class="small text-right text-muted margin-top-xxs">{{ 'lang.storefront.cart.order_summary.taxes_included'|t([user.l10n.tax_name, cart.total_taxes|money_with_sign]) }}</div>
                                            {% endif %}
                                        </td>
                                    </tr>

                                </table>

                                <hr>

                                {% if store.settings.cart.page_terms or store.settings.cart.page_privacy %}
                                    <div class="accept_terms checkbox margin-bottom">
                                        <label>
                                            <input type="checkbox" name="accept_terms" id="accept_terms" value="1" required>
                                            {% if store.settings.cart.page_terms and store.settings.cart.page_privacy %}
                                                {{ 'lang.storefront.cart.terms_privacy'|t([store.settings.cart.page_terms.url, store.settings.cart.page_privacy.url]) }}
                                            {% elseif store.settings.cart.page_terms and not store.settings.cart.page_privacy %}
                                                {{ 'lang.storefront.cart.terms'|t([store.settings.cart.page_terms.url]) }}
                                            {% elseif store.settings.cart.page_privacy and not store.settings.cart.terms %}
                                                {{ 'lang.storefront.cart.privacy'|t([store.settings.cart.page_privacy.url]) }}
                                            {% endif %}
                                        </label>
                                    </div>
                                {% endif %}

                                <p class="margin-bottom-0 text-center">
                                    <button class="button btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.cart.confirm.button'|t }}</button>
                                </p>
                            </div>
                        </div>

                    </div>
                {{ form_close() }}

            {% else %}
                <p class="h3 light">{{ 'lang.storefront.cart.no_products'|t }}</p>
            {% endif %}

        </div>
    </div>
</main>

    {% set guarantee_product_ids = [] %}
    {% for item in cart.items %}
        {% if item.guarantee.garan and item.product_id not in guarantee_product_ids %}
            {{ generic_macros.guarantee_modal('guarantee-product-' ~ item.product_id, item.guarantee.label_url) }}
            {% set guarantee_product_ids = guarantee_product_ids|merge([item.product_id]) %}
        {% endif %}
    {% endfor %}
    {% if store.settings.guarantee_info_active %}
        {{ generic_macros.guarantee_modal('guarantee-information-modal', cart.has_physical ? store.guarantee_notice_url : null, cart.has_digital) }}
    {% endif %}

{% endblock %}

{#
Description: Order data form page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

<section class="int-header">
    <h2>{{ 'lang.storefront.cart.data.title'|t }}</h2>
    <ol class="breadcrumb">
        <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
        <li><a href="{{ site_url('cart') }}">{{ 'lang.storefront.cart.title'|t }}</a></li>
        <li class="active">{{ 'lang.storefront.cart.data.title'|t }}</li>
    </ol>
</section>

<main class="content">
    <div class="shopping-cart">
        <div class="{{ layout_container }}">

            {{ form_open('cart/post/payment', {'role': 'form', 'class': 'form-data'}) }}

                <input type="hidden" name="user-auth-data" value="true">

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

                        {% if not user.is_logged_in %}
                            {% if store.settings.cart.users_registration == 'required' %}
                                <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                    {{ 'lang.storefront.cart.data.users_registration.required'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
                                </div>
                            {% else %}
                                {% if store.settings.rewards.signup and store.settings.rewards.message_login and cart.total_rewards_to_earn %}
                                    <div class="callout callout-info">
                                        <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                        {{ store.settings.rewards.message_login|rewards_message(store.settings.rewards.signup_ratio) }} {{ 'lang.storefront.cart.data.users_registration.optional'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
                                    </div>
                                {% elseif store.settings.cart.users_registration == 'optional' %}
                                    <div class="well well-default {{ store.theme_options.well_default_shadow }}">
                                        {{ 'lang.storefront.cart.data.users_registration.optional'|t([site_url('signin') ~ '?next=' ~ site_url('cart/data')|url_encode]) }}
                                    </div>
                                {% endif %}
                            {% endif %}
                        {% endif %}

                        <div class="cart-table-container">

                        {% if store.settings.cart.users_registration != 'required' or user.is_logged_in %}

                            {% if user.is_logged_in %}
                                {# If user is logged in, no need to show the form #}
                                <div class="row">
                                    <div class="col-sm-6">
                                        <h3 class="margin-top-0 margin-bottom text-muted light">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>
                                        {{ user.email }}<br>
                                        {{ user.l10n.tax_id_abbr }}: {{ user.fiscal_id ? user.fiscal_id : 'n/a' }}<br>
                                        {{ 'lang.storefront.order.client.company'|t }}: {{ user.company ? user.company : 'n/a' }}
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-6 word-break">
                                        <h3 class="margin-bottom text-muted light">{{ 'lang.storefront.order.delivery.address'|t }}</h3>
                                        {% if user.delivery.address %}
                                            <p>
                                                {{ user.delivery.name }}<br>
                                                {{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
                                                {{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
                                                {{ user.delivery.country }}
                                            </p>
                                            <p>
                                                {{ user.delivery.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.delivery.phone : '' }}
                                            </p>
                                        {% else %}
                                            <p>{{ 'lang.storefront.order.delivery.no_address'|t }}</p>
                                        {% endif %}
                                        <a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
                                    </div>
                                    <div class="col-sm-6 word-break">
                                        <h3 class="margin-bottom text-muted light">{{ 'lang.storefront.order.billing.address'|t }}</h3>
                                        {% if user.billing.address %}
                                            <p>
                                                {{ user.billing.name }}<br>
                                                {{ user.billing.address }} {{ user.billing.address_extra }}<br>
                                                {{ user.billing.zip_code }} {{ user.billing.city }}<br>
                                                {{ user.billing.country }}
                                            </p>
                                            <p>
                                                {{ user.billing.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.billing.phone : '' }}
                                            </p>
                                        {% else %}
                                            <p>{{ 'lang.storefront.order.billing.no_address'|t }}</p>
                                        {% endif %}
                                        <a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-12">
                                        {% if apps.newsletter and not user.subscribe_newsletter %}
                                            <div class="form-group margin-top">
                                                {% if store.settings.rewards.newsletter and store.settings.rewards.message_newsletter and not user.subscribe_newsletter %}
                                                    <div class="callout callout-info margin-bottom-sm">
                                                        <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                                        {{ store.settings.rewards.message_newsletter|rewards_message(store.settings.rewards.newsletter_ratio) }}
                                                    </div>
                                                {% endif %}
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
                                                        {{ apps.newsletter.label }}
                                                    </label>
                                                </div>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                            {% else %}

                                <h3 class="margin-top-0 margin-bottom text-muted light">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>

                                <div class="row">
                                    <div class="col-sm-12">
                                        <div class="form-group">
                                            <label for="email">{{ 'lang.storefront.form.email.label'|t }} <small class="muted">(*)</small></label>
                                            <input type="email" name="email" id="email" autocomplete="email" class="form-control" value="{{ user.email }}" required>
                                        </div>

                                        {% if store.settings.cart.users_registration != 'disabled' %}
                                            <div class="form-group">
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" name="create_user" id="create_user" value="1" {% if user.create_user %} checked {% endif %}>
                                                        {{ 'lang.storefront.form.create_user.label'|t }}
                                                    </label>
                                                </div>
                                            </div>
                                        {% endif %}

                                        {% if apps.newsletter %}
                                            <div class="form-group">
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
                                                        {{ apps.newsletter.label }}
                                                    </label>
                                                </div>
                                            </div>
                                        {% endif %}
                                    </div>
                                </div>
                                <div class="row">
                                    {% if store.settings.cart.field_company != 'hidden' %}
                                        <div class="col-sm-8">
                                            <div class="form-group">
                                                <label for="company">{{ 'lang.storefront.order.client.company'|t }} {{ store.settings.cart.field_company == 'required' ? '<small class="muted">(*)</small>' }}</label>
                                                <input type="text" name="company" id="company" autocomplete="organization" class="form-control" value="{{ user.company }}" placeholder="{{ store.settings.cart.field_company == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}" {{ store.settings.cart.field_company == 'required' ? 'required' }}>
                                            </div>
                                        </div>
                                    {% endif %}

                                    {% if store.settings.cart.field_fiscal_id != 'hidden' %}
                                        <div class="col-sm-4">
                                            <div class="form-group">
                                                <label for="fiscal_id">{{ user.l10n.tax_id_abbr }} {{ store.settings.cart.field_fiscal_id == 'required' ? '<small class="muted">(*)</small>' }}</label>
                                                <input type="text" name="fiscal_id" id="fiscal_id" class="form-control" value="{{ user.fiscal_id }}" placeholder="{{ store.settings.cart.field_fiscal_id == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}" {{ store.settings.cart.field_fiscal_id == 'required' ? 'required' }}>
                                            </div>
                                        </div>
                                    {% endif %}
                                </div>

                                {% if not cart.is_digital %}
                                    <h3 class="margin-bottom text-muted light">{{ 'lang.storefront.order.delivery.address'|t }}</h3>

                                    <div class="delivery-info">
                                        <div class="row">
                                            <div class="col-sm-8">
                                                <div class="form-group">
                                                    <label for="delivery_name">{{ 'lang.storefront.form.name.label'|t }} <small class="muted">(*)</small></label>
                                                    <input type="text" name="delivery_name" id="delivery_name" autocomplete="shipping name" class="form-control" value="{{ user.delivery.name }}">
                                                </div>
                                            </div>
                                            {% if store.settings.cart.field_delivery_phone != 'hidden' %}
                                                <div class="col-sm-4">
                                                    <div class="form-group">
                                                        <label for="delivery_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_delivery_phone == 'required' ? '<small class="muted">(*)</small>' }}</label>
                                                        <input type="tel" name="delivery_phone" id="delivery_phone" autocomplete="shipping tel" class="form-control intl-validate" value="{{ user.delivery.phone }}" placeholder="{{ store.settings.cart.field_delivery_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}">
                                                    </div>
                                                </div>
                                            {% endif %}
                                        </div>

                                        <div class="row">
                                            <div class="col-sm-12">
                                                <div class="form-group">
                                                    <label for="delivery_address">{{ 'lang.storefront.form.address.label'|t }} <small class="muted">(*)</small></label>
                                                    <div class="row">
                                                        <div class="col-sm-8">
                                                            <input type="text" id="delivery_address" autocomplete="shipping address-line1" class="form-control" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="delivery_address" value="{{ user.delivery.address }}" data-places="route" required>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label for="delivery_address_extra" class="sr-only">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                            <input type="text" class="form-control" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="delivery_address_extra" id="delivery_address_extra" value="{{ user.delivery.address_extra }}" autocomplete="shipping address-line2">
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-sm-3">
                                                <div class="form-group">
                                                    <label for="delivery_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <small class="muted">(*)</small></label>
                                                    <input type="text" name="delivery_zip_code" id="delivery_zip_code" autocomplete="shipping postal-code" class="form-control" value="{{ user.delivery.zip_code }}" data-places="postal_code" required>
                                                </div>
                                            </div>
                                            <div class="col-sm-5">
                                                <div class="form-group">
                                                    <label for="delivery_city">{{ 'lang.storefront.form.city.label'|t }} <small class="muted">(*)</small></label>
                                                    <input type="text" name="delivery_city" id="delivery_city" autocomplete="shipping address-level2" class="form-control" value="{{ user.delivery.city }}" data-places="locality" required>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <div class="form-group">
                                                    <label for="delivery_country">{{ 'lang.storefront.form.country.label'|t }} <small class="muted">(*)</small></label>
                                                    <select name="delivery_country" id="delivery_country" autocomplete="shipping country" class="form-control" required>
                                                        <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                        {% for key, country in countries %}
                                                            <option value="{{ key }}" {% if user.delivery.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                        {% endfor %}
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% endif %}

                                <h3 class="margin-bottom text-muted light">{{ 'lang.storefront.order.billing.address'|t }}</h3>
                                {% if not cart.is_digital %}
                                    <div class="checkbox">
                                        <label>
                                            <input type="checkbox" name="billing_info_same_delivery" id="billing_info_same_delivery" value="1" {% if not user.billing.same_as_delivery is same as(false) %} checked {% endif %} data-target=".billing-info">
                                            {{ 'lang.storefront.order.billing_info_same_delivery'|t }}
                                        </label>
                                    </div>
                                {% endif %}
                                <div class="{% if not cart.is_digital and not user.billing.same_as_delivery is same as(false) %}hidden{% endif %} billing-info">
                                    <div class="row">
                                        <div class="col-sm-8">
                                            <div class="form-group">
                                                <label for="billing_name">{{ 'lang.storefront.form.name.label'|t }} <small class="text-light-gray normal">(*)</small></label>
                                                <input type="text" name="billing_name" id="billing_name" autocomplete="billing name" class="form-control" value="{{ user.billing.name }}">
                                            </div>
                                        </div>
                                        {% if store.settings.cart.field_billing_phone != 'hidden' %}
                                            <div class="col-sm-4">
                                                <div class="form-group">
                                                    <label for="billing_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_billing_phone == 'required' ? '<small class="text-light-gray normal">(*)</small>' }}</label>
                                                    <input type="tel" name="billing_phone" id="billing_phone" autocomplete="billing tel" class="form-control intl-validate" value="{{ user.billing.phone }}" placeholder="{{ store.settings.cart.field_billing_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t }}">
                                                </div>
                                            </div>
                                        {% endif %}
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="form-group">
                                                <label for="billing_address">{{ 'lang.storefront.form.address.label'|t }} <small class="text-light-gray normal">(*)</small></label>
                                                <div class="row">
                                                    <div class="col-sm-8">
                                                        <input type="text" id="billing_address" autocomplete="billing address-line1" class="form-control" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="billing_address" value="{{ user.billing.address }}" data-places="route">
                                                    </div>
                                                    <div class="col-sm-4">
                                                        <label for="billing_address_extra" class="sr-only">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                        <input type="text" class="form-control" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="billing_address_extra" id="billing_address_extra" autocomplete="billing address-line2" value="{{ user.billing.address_extra }}">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-3">
                                            <div class="form-group">
                                                <label for="billing_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <small class="text-light-gray normal">(*)</small></label>
                                                <input type="text" name="billing_zip_code" id="billing_zip_code" autocomplete="billing postal-code" class="form-control" value="{{ user.billing.zip_code }}" data-places="postal_code">
                                            </div>
                                        </div>
                                        <div class="col-sm-5">
                                            <div class="form-group">
                                                <label for="billing_city">{{ 'lang.storefront.form.city.label'|t }} <small class="text-light-gray normal">(*)</small></label>
                                                <input type="text" name="billing_city" id="billing_city" autocomplete="billing address-level2" class="form-control" value="{{ user.billing.city }}" data-places="locality">
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <div class="form-group">
                                                <label for="billing_country">{{ 'lang.storefront.form.country.label'|t }} <small class="text-light-gray normal">(*)</small></label>
                                                <select name="billing_country" id="billing_country" autocomplete="billing country" class="form-control">
                                                    <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                    {% for key, country in countries %}
                                                        <option value="{{ key }}" {% if user.billing.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                    {% endfor %}
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            {% endif %}

                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="form-group margin-top margin-bottom">
                                        <label for="observations">{{ 'lang.storefront.order.observations'|t }} <small class="text-light-gray normal">({{ 'lang.storefront.form.optional.placeholder'|t }})</small></label>
                                        <textarea cols="80" rows="4" class="form-control" id="observations" name="observations" placeholder="{{ 'lang.storefront.cart.data.observations.placeholder'|t }}">{{ user.observations }}</textarea>
                                    </div>
                                </div>
                            </div>

                        {% endif %}
                            <div class="pull-right margin-top-md hidden-xs hidden-sm">
                                <button class="button btn-primary {{ store.theme_options.button_primary_shadow }}" type="submit">{{ 'lang.storefront.layout.button.checkout'|t }}</button>
                            </div>

                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="cart-totals well-featured {{ store.theme_options.well_featured_shadow }}">

                            <h3 class="text-uppercase margin-top-0">{{ 'lang.storefront.cart.order_summary.title'|t }}</h3>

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
                                        {% set no_shipping_text = 'lang.storefront.cart.order_summary.shipping.calculating.text'|t ~ ' <span data-toggle="tooltip" data-placement="top" title="' ~ 'lang.storefront.cart.order_summary.shipping.calculating.tooltip'|t ~ '">'~ icons('question-circle') ~'</span>' %}
                                        <p class="margin-bottom-0 bold text-left">{{ 'lang.storefront.cart.order_summary.shipping.title'|t }} <span class="text-dark pull-right price total-shipping">{{ cart.shipping_methods ? (user.shipping_method ? (cart.coupon.type == 'shipping' or cart.total_shipping == 0 ? 'lang.storefront.cart.order_summary.shipping_total.free'|t : cart.total_shipping | money_with_sign) : no_shipping_text) : cart.total_shipping | money_with_sign }}</span></p>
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

                            {% if cart.coupon %}
                                <hr>

                                <div class="coupon-code">
                                    <label for="cupao">{{ 'lang.storefront.cart.order_summary.coupon_code.title'|t }}</label>

                                    <div class="coupon-code-label margin-top-xxs">
                                        <span class="label label-light-bg h5">
                                            {{ icons('tags') }}
                                            <span class="coupon-code-text">{{ cart.coupon.code }}</span>
                                            <a href="{{ site_url('cart/coupon/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                        </span>
                                    </div>
                                </div>
                            {% endif %}

                            {% if cart.rewards %}
                                <hr>

                                <div class="cart-rewards">
                                    <label for="rewards">{{ rewards_label }}</label>

                                    <div class="cart-rewards-label margin-top-xxs {{ cart.rewards ? '' : 'hidden' }}">
                                        <span class="label label-light-bg h5">
                                            {{ icons('trophy') }}
                                            <span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
                                            <a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                        </span>
                                    </div>
                                </div>
                            {% endif %}

                            <button class="button btn-primary {{ store.theme_options.button_primary_shadow }} margin-top" type="submit">{{ 'lang.storefront.layout.button.checkout'|t }}</button>

                        </div>
                    </div>

                </div>

            {{ form_close() }}

        </div>
    </div>
</main>

{% endblock %}

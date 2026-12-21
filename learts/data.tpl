{#
Description: Order data form page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.cart.data.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item"><a href="{{ site_url('cart') }}">{{ 'lang.storefront.cart.title'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.cart.data.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">

            {{ form_open('cart/post/payment', {'class': 'checkout-form', 'role': 'form'}) }}

                <input type="hidden" name="user-auth-data" value="true">

                <div class="row">

                    <div class="col-lg-8">

                        {% if errors.form %}
                            <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }} margin-bottom">
                                <h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
                                {{ errors.form }}
                            </div>
                        {% endif %}

                        {% if warnings.form %}
                            <div class="callout callout-warning {{ store.theme_options.well_warning_shadow }} margin-bottom">
                                <h4>{{ 'lang.storefront.layout.events.form.warning'|t }}</h4>
                                {{ warnings.form }}
                            </div>
                        {% endif %}

                        {% if success.form %}
                            <div class="callout callout-success {{ store.theme_options.well_success_shadow }} margin-bottom">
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

                        {% if store.settings.cart.users_registration != 'required' or user.is_logged_in %}

                            {% if user.is_logged_in %}

                                {# If user is logged in, no need to show the form #}
                                <div class="row">
                                    <div class="col-sm-6">
                                        <div class="margin-top-0 margin-bottom-xs">
                                            <h3 class="title">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>
                                        </div>
                                        <div>
                                            <strong>{{ 'lang.storefront.form.email.label'|t }}:</strong> {{ user.email }}<br>
                                            <strong>{{ user.l10n.tax_id_abbr }}:</strong> {{ user.fiscal_id ? user.fiscal_id : 'n/a' }}<br>
                                            <strong>{{ 'lang.storefront.order.client.company'|t }}:</strong> {{ user.company ? user.company : 'n/a' }}
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-6 word-break">
                                        <div class="margin-top margin-bottom-xs">
                                            <h3 class="title">{{ 'lang.storefront.order.delivery.address'|t }}</h3>
                                        </div>
                                        <div>
                                            {% if user.delivery.address %}
                                                <p>
                                                    {{ user.delivery.name }}<br>
                                                    {{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
                                                    {{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
                                                    {{ user.delivery.country }}<br>
                                                    {{ user.delivery.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.delivery.phone : '' }}
                                                </p>
                                            {% else %}
                                                <p>{{ 'lang.storefront.order.delivery.no_address'|t }}</p>
                                            {% endif %}
                                            <a href="{{ site_url('account/profile') }}" class="text-underline">{{ 'lang.storefront.order.edit'|t }}</a>
                                        </div>
                                    </div>

                                    <div class="col-sm-6 word-break">
                                        <div class="margin-top margin-bottom-xs">
                                            <h3 class="title">{{ 'lang.storefront.order.billing.address'|t }}</h3>
                                        </div>
                                        <div>
                                            {% if user.billing.address %}
                                                <p>
                                                    {{ user.billing.name }}<br>
                                                    {{ user.billing.address }} {{ user.billing.address_extra }}<br>
                                                    {{ user.billing.zip_code }} {{ user.billing.city }}<br>
                                                    {{ user.billing.country }}<br>
                                                    {{ user.billing.phone ? 'lang.storefront.form.phone.label'|t ~ ': ' ~ user.billing.phone : '' }}
                                                </p>
                                            {% else %}
                                                <p>{{ 'lang.storefront.order.billing.no_address'|t }}</p>
                                            {% endif %}
                                            <a href="{{ site_url('account/profile') }}" class="text-underline">{{ 'lang.storefront.order.edit'|t }}</a>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-12">
                                        {% if apps.newsletter and not user.subscribe_newsletter %}
                                            <div class="margin-top">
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
                                <div class="row">

                                    <div class="col-12 margin-top-md margin-bottom">
                                        <h3 class="title">{{ 'lang.storefront.cart.checkout.client.title'|t }}</h3>
                                    </div>

                                    <div class="col-12 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="email" name="email" id="email" autocomplete="email" value="{{ user.email }}" placeholder=" " class="form-control" required>
                                            <label for="email">{{ 'lang.storefront.form.email.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                        {% if store.settings.cart.users_registration != 'disabled' %}
                                            {% set newsletter_margin = 'xs' %}
                                            <div class="margin-top-md">
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" name="create_user" id="create_user" value="1" {% if user.create_user %} checked {% endif %}>
                                                        {{ 'lang.storefront.form.create_user.label'|t }}
                                                    </label>
                                                </div>
                                            </div>
                                        {% endif %}

                                        {% if apps.newsletter %}
                                            <div class="margin-top-{{ newsletter_margin ?? 'md' }}">
                                                <div class="checkbox">
                                                    <label>
                                                        <input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
                                                        {{ apps.newsletter.label }}
                                                    </label>
                                                </div>
                                            </div>
                                        {% endif %}
                                    </div>

                                    {% if store.settings.cart.field_company != 'hidden' %}
                                        <div class="col-12 col-md-6 margin-bottom-md">
                                            <div class="has-float-label">
                                                <input name="company" id="company" autocomplete="organization" value="{{ user.company }}" placeholder="{{ store.settings.cart.field_company == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}" class="form-control" {{ store.settings.cart.field_company == 'required' ? 'required' }}>
                                                <label for="company">{{ 'lang.storefront.order.client.company'|t }} {{ store.settings.cart.field_company == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                            </div>
                                        </div>
                                    {% endif %}

                                    {% if store.settings.cart.field_fiscal_id != 'hidden' %}
                                        <div class="col-12 col-md-6 margin-bottom-md">
                                            <div class="has-float-label">
                                                <input type="text" name="fiscal_id" id="fiscal_id" value="{{ user.fiscal_id }}" placeholder="{{ store.settings.cart.field_fiscal_id == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}" class="form-control" {{ store.settings.cart.field_fiscal_id == 'required' ? 'required' }}>
                                                <label for="fiscal_id">{{ user.l10n.tax_id_abbr }} {{ store.settings.cart.field_fiscal_id == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                            </div>
                                        </div>
                                    {% endif %}

                                    {% if not cart.is_digital %}
                                        <div class="col-12 margin-top-md margin-bottom">
                                            <h3 class="title">{{ 'lang.storefront.order.delivery.address'|t }}</h3>
                                        </div>

                                        <div class="col-12 delivery-info">

                                            <div class="row">
                                                <div class="col-md-8 col-12 margin-bottom-md">
                                                    <div class="has-float-label">
                                                        <input type="text" name="delivery_name" id="delivery_name" autocomplete="shipping name" value="{{ user.delivery.name }}" placeholder=" " class="form-control" required>
                                                        <label for="delivery_name">{{ 'lang.storefront.form.name.label'|t }} <abbr class="required">*</abbr></label>
                                                    </div>
                                                </div>

                                                {% if store.settings.cart.field_delivery_phone != 'hidden' %}
                                                    <div class="col-md-4 col-12 margin-bottom-md">
                                                        <div class="has-float-label">
                                                            <input type="tel" name="delivery_phone" id="delivery_phone" autocomplete="shipping tel" class="intl-validate form-control" value="{{ user.delivery.phone }}" placeholder="{{ store.settings.cart.field_delivery_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}">
                                                            <label for="delivery_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_delivery_phone == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                                        </div>
                                                    </div>
                                                {% endif %}
                                            </div>

                                            <div class="row">
                                                <div class="col-12">
                                                    <div class="row">
                                                        <div class="col-md-8 margin-bottom-md">
                                                            <div class="has-float-label">
                                                                <input type="text" id="delivery_address" autocomplete="shipping address-line1" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="delivery_address" value="{{ user.delivery.address }}" class="form-control" data-places="route" required>
                                                                <label for="delivery_address">{{ 'lang.storefront.form.address.label'|t }} <abbr class="required">*</abbr></label>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4 margin-bottom-md">
                                                            <div class="has-float-label">
                                                                <input type="text" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="delivery_address_extra" id="delivery_address_extra" value="{{ user.delivery.address_extra }}" class="form-control" autocomplete="shipping address-line2">
                                                                <label for="delivery_address_extra">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-12 col-md-3 margin-bottom-md">
                                                    <div class="has-float-label">
                                                        <input type="text" name="delivery_zip_code" id="delivery_zip_code" autocomplete="shipping postal-code" value="{{ user.delivery.zip_code }}" placeholder="{{ 'lang.storefront.form.zip_code.label'|t }}" class="form-control" data-places="postal_code" required>
                                                        <label for="delivery_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <abbr class="required">*</abbr></label>
                                                    </div>
                                                </div>

                                                <div class="col-12 col-md-5 margin-bottom-md">
                                                    <div class="has-float-label">
                                                        <input type="text" name="delivery_city" id="delivery_city" autocomplete="shipping address-level2" value="{{ user.delivery.city }}" placeholder=" " class="form-control" data-places="locality" required>
                                                        <label for="delivery_city">{{ 'lang.storefront.form.city.label'|t }} <abbr class="required">*</abbr></label>
                                                    </div>
                                                </div>

                                                <div class="col-12 col-md-4 margin-bottom-md">
                                                    <div class="has-float-label">
                                                        <select name="delivery_country" id="delivery_country" autocomplete="shipping country" class="select2-basic form-control" required>
                                                            <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                            {% for key, country in countries %}
                                                                <option value="{{ key }}" {% if user.delivery.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                            {% endfor %}
                                                        </select>
                                                        <label for="delivery_country">{{ 'lang.storefront.form.country.label'|t }} <abbr class="required">*</abbr></label>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    {% endif %}

                                    <div class="col-12 margin-top-md margin-bottom">
                                        <h3 class="title">{{ 'lang.storefront.order.billing.address'|t }}</h3>
                                    </div>
                                    {% if not cart.is_digital %}
                                        <div class="col-12">
                                            <label>
                                                <input type="checkbox" name="billing_info_same_delivery" id="billing_info_same_delivery" value="1" {% if not user.billing.same_as_delivery is same as(false) %} checked {% endif %} data-target=".billing-info">
                                                {{ 'lang.storefront.order.billing_info_same_delivery'|t }}
                                            </label>
                                        </div>
                                    {% endif %}

                                    <div class="{% if not cart.is_digital and not user.billing.same_as_delivery is same as(false) %}d-none{% endif %} col-12 margin-top billing-info">

                                        <div class="row">
                                            <div class="col-md-8 col-12 margin-bottom-md has-float-label">
                                                <div class="has-float-label">
                                                    <input type="text" name="billing_name" id="billing_name" autocomplete="billing name" value="{{ user.billing.name }}" placeholder=" " class="form-control">
                                                    <label for="billing_name">{{ 'lang.storefront.form.name.label'|t }} <abbr class="required">*</abbr></label>
                                                </div>
                                            </div>

                                            {% if store.settings.cart.field_billing_phone != 'hidden' %}
                                                <div class="col-md-4 col-12 margin-bottom-md has-float-label">
                                                    <div class="has-float-label">
                                                        <input type="tel" name="billing_phone" id="billing_phone" autocomplete="billing tel" class="intl-validate form-control" value="{{ user.billing.phone }}" placeholder="{{ store.settings.cart.field_billing_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}">
                                                        <label for="billing_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_billing_phone == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                                    </div>
                                                </div>
                                            {% endif %}
                                        </div>

                                        <div class="row">
                                            <div class="col-12">
                                                <div class="row">
                                                    <div class="col-md-8 margin-bottom-md has-float-label">
                                                        <div class="has-float-label">
                                                            <input type="text" id="billing_address" autocomplete="billing address-line1" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="billing_address" value="{{ user.billing.address }}" class="form-control" data-places="route">
                                                            <label for="billing_address">{{ 'lang.storefront.form.address.label'|t }} <abbr class="required">*</abbr></label>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-4 margin-bottom-md">
                                                        <div class="has-float-label">
                                                            <input type="text" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="billing_address_extra" id="billing_address_extra" value="{{ user.billing.address_extra }}" class="form-control" autocomplete="billing address-line2">
                                                            <label for="billing_address_extra">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-12 col-md-3 margin-bottom-md has-float-label">
                                                <div class="has-float-label">
                                                    <input type="text" name="billing_zip_code" id="billing_zip_code" autocomplete="billing postal-code" value="{{ user.billing.zip_code }}" placeholder=" " class="form-control" data-places="postal_code">
                                                    <label for="billing_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <abbr class="required">*</abbr></label>
                                                </div>
                                            </div>

                                            <div class="col-12 col-md-5 margin-bottom-md has-float-label">
                                                <div class="has-float-label">
                                                    <input type="text" name="billing_city" id="billing_city" autocomplete="billing address-level2" value="{{ user.billing.city }}" placeholder=" " class="form-control" data-places="locality">
                                                    <label for="billing_city">{{ 'lang.storefront.form.city.label'|t }} <abbr class="required">*</abbr></label>
                                                </div>
                                            </div>

                                            <div class="col-12 col-md-4 margin-bottom-md has-float-label">
                                                <div class="has-float-label">
                                                    <label for="billing_country">{{ 'lang.storefront.form.country.label'|t }} <abbr class="required">*</abbr></label>
                                                    <select name="billing_country" id="billing_country" autocomplete="billing country" class="select2-basic form-control">
                                                        <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                        {% for key, country in countries %}
                                                            <option value="{{ key }}" {% if user.billing.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                        {% endfor %}
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>

                            {% endif %}

                            <div class="row">
                                <div class="col-12 margin-top">
                                    <div class="has-float-label">
                                        <textarea cols="80" rows="4" id="observations" name="observations" placeholder="{{ 'lang.storefront.cart.data.observations.placeholder'|t }}" class="form-control">{{ user.observations }}</textarea>
                                        <label for="observations">{{ 'lang.storefront.order.observations'|t }} ({{ 'lang.storefront.form.optional.placeholder'|t }})</label>
                                    </div>
                                </div>
                            </div>
                        {% endif %}
                    </div>

                    <div class="col-lg-4">

                        <div class="cart-totals well-featured {{ store.theme_options.well_featured_shadow }}">
                            <h2 class="title">{{ 'lang.storefront.cart.order_summary.title'|t }}</h2>

                            <dl class="dl-horizontal text-left margin-bottom-0">

                                <dt class="margin-0">{{ 'lang.storefront.layout.subtotal.title'|t }}</dt>
                                <dd class="bold margin-0">{{ cart.subtotal | money_with_sign }}</dd>

                                {% if cart.discount %}
                                    <dt><a class="link-inherit margin-0" data-toggle="collapse" href="#discount-detail" role="button" aria-expanded="true" aria-controls="discount-detail">{{ 'lang.storefront.order.discount'|t }} {{ icons('angle-down') }}</a></dt>
                                    <dd class="bold margin-0">{{ '- ' ~ cart.discount | money_with_sign }}</dd>

                                    <div class="collapse show text-muted" id="discount-detail">
                                        {% if cart.coupon %}
                                            <dt class="margin-left-xs normal">{{ 'lang.storefront.order.discount.coupon'|t }}</dt>
                                            <dd class="margin-0 normal">{{ cart.coupon.type == 'shipping' ? 'lang.storefront.cart.order_summary.free_shipping'|t : '- ' ~ cart.coupon.discount | money_with_sign }}</dd>
                                        {% endif %}
                                        {% if cart.rewards %}
                                            <dt class="margin-left-xs normal">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }}</dt>
                                            <dd class="margin-0 normal">{{ '- ' ~ cart.rewards.discount | money_with_sign }}</dd>
                                        {% endif %}
                                    </div>
                                {% endif %}

                                {% set no_shipping_text = 'lang.storefront.cart.order_summary.shipping.calculating.text'|t ~ ' <span data-toggle="tooltip" data-placement="top" title="' ~ 'lang.storefront.cart.order_summary.shipping.calculating.tooltip'|t ~ '">' ~ icons('question-circle') ~ '</span>' %}
                                <dt class="margin-0">{{ 'lang.storefront.cart.order_summary.shipping.title'|t }}</dt>
                                <dd class="bold margin-0">{{ cart.shipping_methods ? (user.shipping_method ? (cart.coupon.type == 'shipping' or cart.total_shipping == 0 ? 'lang.storefront.cart.order_summary.shipping_total.free'|t : cart.total_shipping | money_with_sign) : no_shipping_text) : cart.total_shipping | money_with_sign }}</dd>

                                {% if cart.total_payment %}
                                    <div class="d-flex cart-line">
                                        <dt class="margin-0">{{ 'lang.storefront.cart.order_summary.total_payment'|t }} <span data-toggle="tooltip" data-placement="top" title="{{ user.payment_method.title }}">{{ icons('question-circle') }}</span></dt>
                                        <dd class="bold margin-0">{{ cart.total_payment | money_with_sign }}</dd>
                                    </div>
                                {% endif %}

                                {% if not store.taxes_included or cart.total_taxes == 0 %}
                                    <dt class="margin-0">{{ user.l10n.tax_name }}</dt>
                                    <dd class="bold margin-0">{{ cart.total_taxes | money_with_sign }}</dd>
                                {% endif %}

                            </dl>

                            <hr>

                            <dl class="dl-horizontal text-left margin-bottom">
                                <dt class="text-h5 margin-0">{{ 'lang.storefront.order.total'|t }}</dt>
                                <dd class="bold text-h5 price">{{ cart.total | money_with_sign }}</dd>
                                {% if store.taxes_included and cart.total_taxes > 0 %}
                                    <div class="small text-left text-muted margin-0">{{ 'lang.storefront.cart.order_summary.taxes_included'|t([user.l10n.tax_name, cart.total_taxes|money_with_sign]) }}</div>
                                {% endif %}
                            </dl>

                            {% if cart.coupon %}
                                <hr>

                                <div class="coupon-code">

                                    <div class="coupon-code-label margin-top-xxs">
                                        <span class="label label-light-bg">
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

                                    <div class="cart-rewards-label margin-top-xxs">
                                        <span class="label label-light-bg">
                                            {{ icons('trophy') }}
                                            <span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
                                            <a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                        </span>
                                    </div>
                                </div>
                            {% endif %}

                            <button class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.layout.button.checkout'|t }} {{ icons('arrow-right') }}</button>

                        </div>

                    </div>

                </div>

            {{ form_close() }}

        </div>
    </div>

{% endblock %}

{#
Description: Shopping cart page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

<section class="int-header">
    <h1>{{ 'lang.storefront.cart.title'|t }}</h1>
    <ol class="breadcrumb">
        <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
        <li class="active">{{ 'lang.storefront.cart.title'|t }}</li>
    </ol>
</section>

<main class="content">
    <div class="shopping-cart">
        <div class="{{ layout_container }}">

            {% if cart.items %}

                <div class="row">
                    {{ form_open('cart/post/data', {'class' : 'form-inline'}) }}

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
                                    {{ warnings.form }}</p>
                                </div>
                            {% endif %}

                            {% if success.form %}
                                <div class="callout callout-success {{ store.theme_options.well_success_shadow }}">
                                    <h4>{{ 'lang.storefront.layout.events.form.success'|t }}</h4>
                                    {{ success.form }}
                                </div>
                            {% endif %}

                            {{ generic_macros.cart_notice() }}

                            {% if store.settings.rewards.active and cart.total_rewards_to_earn and store.settings.rewards.message_checkout %}
                                <div class="callout callout-info">
                                    <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                    {{ store.settings.rewards.message_checkout|rewards_message(cart.total_rewards_to_earn) }}
                                </div>
                            {% endif %}

                            <div class="cart-table-container table-responsive well-featured {{ store.theme_options.well_featured_shadow }} hidden-xs">

                                <table class="cart-table table table-cart margin-bottom-0">
                                    <thead>
                                        <tr>
                                            <td align="left" colspan="2">{{ 'lang.storefront.account.orders.order.product.title'|t }}</td>
                                            <td align="right">{{ 'lang.storefront.layout.product.quantity'|t }}</td>
                                            <td align="right">{{ 'lang.storefront.layout.subtotal.title'|t }}</td>
                                            <td></td>
                                        </tr>
                                    </thead>
                                    <tbody>

                                        {% for item in cart.items %}
                                            <tr data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                                <td class="cart-img"><figure><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e_attr }}" title="{{ item.title|e_attr }}" class="lazy"></figure></td>
                                                <td align="left">
                                                    <h5 class="product-name margin-bottom-xxs normal"><a href="{{ item.product_url }}">{{ item.title }}</a></h5>

                                                    <div class="unit-price text-muted small">{{ 'lang.storefront.cart.product.unit_price.label'|t }} <span class="semi-bold">{{ item.price | money_with_sign }}</span></div>


                                                    {% if item.extras %}
                                                        <div class="items-extra-wrapper">
                                                            <a href="#item-extra-{{ item.item_id }}" class=" margin-top-xxs inline-block small text-default" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                            <ul class="list-group extra-options collapse margin-bottom-0 margin-top-xs" id="item-extra-{{ item.item_id }}">
                                                                {% for key, extra in item.extras %}
                                                                    <li class="list-group-item">
                                                                        <div class="list-group-item-header">
                                                                            <h6 class="no-margin semi-bold">{{ extra.title }}</h6>
                                                                            <span class="badge badge-transparent normal"><span class="text-muted">{{ extra.qty }}x</span> {{ extra.price ?  extra.price | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }}</span>
                                                                        </div>
                                                                        <div class="text-truncate small margin-top-xxs" style="max-width: 200px; min-width: 100%" data-toggle="tooltip" title="{{ extra.value }}">{{ extra.value }}</div>
                                                                    </li>
                                                                {% endfor %}
                                                            </ul>
                                                        </div>
                                                    {% endif %}
                                                </td>
                                                <td align="right">
                                                    {% if user.wholesale is same as(true) %}
                                                        {% set effective_min_qty = item.min_quantity_wholesale ?? (item.wholesale ? null : item.min_quantity) %}
                                                        {% set effective_max_qty = item.max_quantity_wholesale ?? (item.wholesale ? null : item.max_quantity) %}
                                                    {% else %}
                                                        {% set effective_min_qty = item.min_quantity %}
                                                        {% set effective_max_qty = item.max_quantity %}
                                                    {% endif %}
                                                    <div class="spinner input-group" {% if not item.stock_sold_single %} data-trigger="spinner" {% endif %}>
                                                        <label class="sr-only" for="qtd[{{ item.item_id }}]">{{ 'lang.storefront.layout.product.quantity'|t }}</label>
                                                        <input class="form-control input-sm input-qtd" type="text" value="{{ item.qty }}" min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" data-min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" data-max="{{ effective_max_qty }}" {% endif %} name="qtd[{{ item.item_id }}]" {% if item.stock_sold_single %} data-toggle="tooltip" data-placement="bottom" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %} id="qty-{{ item.item_id }}" data-rule="quantity">

                                                        <div class="input-group-addon">
                                                            <a href="javascript:;" class="spin-up" data-spin="up">{{ icons('angle-up') }}</a>
                                                            <a href="javascript:;" class="spin-down" data-spin="down">{{ icons('angle-down') }}</a>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td align="right"><span class="product-total">{{ item.subtotal | money_with_sign }}</span></td>
                                                <td><a href="{{ item.remove_link }}">{{ icons('times') }}</a></td>
                                            </tr>
                                        {% endfor %}

                                    </tbody>
                                </table>

                                <div class="cart-total-wrapper">
                                    <div class="no-margin cart-total pull-left">{{ 'lang.storefront.layout.subtotal.title'|t }}: <span class="price">{{ cart.subtotal | money_with_sign }}</span></div>
                                    <div class="pull-right">
                                        <button class="button btn-default {{ store.theme_options.button_default_shadow }}" type="submit" formaction="{{ site_url('cart/post/update') }}">{{ 'lang.storefront.cart.update.button'|t }}</button>
                                        <button class="button btn-primary {{ store.theme_options.button_primary_shadow }}" type="submit" formaction="{{ site_url('cart/post/data') }}">{{ 'lang.storefront.layout.button.checkout'|t }}</button>
                                    </div>
                                </div>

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
                                                    <span class="qty-btn minus">{{ icons('minus') }}</span>
                                                    {% if user.wholesale is same as(true) %}
                                                        {% set effective_min_qty = item.min_quantity_wholesale ?? (item.wholesale ? null : item.min_quantity) %}
                                                        {% set effective_max_qty = item.max_quantity_wholesale ?? (item.wholesale ? null : item.max_quantity) %}
                                                    {% else %}
                                                        {% set effective_min_qty = item.min_quantity %}
                                                        {% set effective_max_qty = item.max_quantity %}
                                                    {% endif %}
                                                    <input class="form-control input-qtd" type="text" value="{{ item.qty }}" min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" {% endif %} name="qtd[{{ item.item_id }}]" {% if item.stock_sold_single %} data-toggle="tooltip" data-placement="left" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %} id="qty-{{ item.item_id }}">
                                                    <span class="qty-btn plus">{{ icons('plus') }}</span>
                                                </div>

                                                <div class="cart-item-subtotal">
                                                    <span class="cart-price bold price">{{ item.subtotal | money_with_sign }}</span>
                                                    <a href="{{ item.remove_link }}" class="btn inline-block cart-remove-product-url">{{ icons('trash') }}</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                {% endfor %}
                                <button type="submit" formaction="{{ site_url('cart/post/update') }}" class="hidden">{{ icons('sync', 'fa-lg') }}</button>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="cart-totals margin-bottom-xs well-featured {{ store.theme_options.well_featured_shadow }}">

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

                                <hr>

                                <div class="coupon-code">
                                    <label for="cupao">{{ 'lang.storefront.cart.order_summary.coupon_code.title'|t }}</label>

                                    <div class="coupon-code-input {{ not cart.coupon ? '' : 'hidden' }}">
                                        <div class="input-group">
                                            <input type="text" value="{{ cart.coupon.code }}" class="form-control" id="cupao" name="cupao" placeholder="{{ 'lang.storefront.cart.order_summary.coupon_code.placeholder'|t }}">
                                            <div class="input-group-btn">
                                                <button type="submit" formaction="{{ site_url('cart/coupon/add') }}" class="btn btn-default">{{ 'lang.storefront.cart.order_summary.coupon_code.button'|t }}</button>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="coupon-code-label margin-top-xxs {{ cart.coupon ? cart.coupon.code : 'hidden' }}">
                                        <span class="label label-light-bg h5">
                                            {{ icons('tags') }}
                                            <span class="coupon-code-text">{{ cart.coupon.code }}</span>
                                            <a href="{{ site_url('cart/coupon/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                        </span>
                                    </div>
                                </div>

                                {% if user.is_logged_in and store.settings.rewards.active and user.rewards %}
                                    <hr>

                                    <div class="cart-rewards">
                                        <label for="rewards">{{ rewards_label }}</label>
                                        <p class="{{ not cart.rewards ? '' : 'hidden' }}">{{ store.settings.rewards.message_redeem_checkout|rewards_message(user.rewards) }}</p>
                                        <div class="cart-rewards-input {{ not cart.rewards ? '' : 'hidden' }}">
                                            <div class="input-group">
                                                <input type="number" value="" class="form-control" id="rewards" name="rewards" placeholder="{{ 'lang.storefront.cart.order_summary.cart_rewards.placeholder'|t([rewards_label|lower]) }}" min="0" max="{{ user.rewards }}">
                                                <span class="input-group-btn">
                                                    <button type="submit" formaction="{{ site_url('cart/rewards/add') }}" class="btn btn-default">{{ 'lang.storefront.cart.order_summary.cart_rewards.button'|t }}</button>
                                                </span>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="cart-rewards-label margin-top-xxs {{ cart.rewards ? '' : 'hidden' }}">
                                        <span class="label label-light-bg h5">
                                            {{ icons('trophy') }}
                                            <span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
                                            <a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                        </span>
                                    </div>
                                {% endif %}

                                <button class="button btn-default {{ store.theme_options.button_default_shadow }} visible-xs visible-sm margin-top" type="submit" formaction="{{ site_url('cart/post/update') }}">{{ 'lang.storefront.cart.update.button'|t }}</button>
                                <button class="button btn-primary {{ store.theme_options.button_primary_shadow }} margin-top" type="submit" formaction="{{ site_url('cart/post/data') }}">{{ 'lang.storefront.layout.button.checkout'|t }}</button>
                            </div>

                            <div id="payment-method-messaging-element"></div>
                        </div>

                    {{ form_close() }}
                </div>

                {% if store.settings.cart.related_products_intelligent %}
                    <div class="related-products margin-top hidden" data-load="related-products" data-href="{{ site_url('related-products') }}" data-products="{{ cart.items|column('product_id')|json_encode }}" data-num-products="4" data-products-per-row="4" data-css-class-wrapper="cart-related-products" data-type="intelligent">
                        <div class="{{ layout_container }}">
                            <h3 class="text-center margin-bottom">{{ 'lang.storefront.cart.related_products.title'|t }}</h3>
                            <div class="related-products-placement product-list-no-hover"></div>
                        </div>
                    </div>
                {% endif %}

            {% else %}
                <p class="h3 light text-center">{{ 'lang.storefront.cart.no_products'|t }}</p>
            {% endif %}

        </div>
    </div>
</main>

{% endblock %}

{#
Description: Shopping cart page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.cart.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.cart.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">

            {% if cart.items %}

                {{ form_open('cart/post/data', {'class' : 'cart-form'}) }}

                    <div class="row">

                        <div class="col-lg-8">

                            {% if errors.form %}
                                <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }} margin-bottom">
                                    <h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
                                    <p>{{ errors.form }}</p>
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

                            {% if store.settings.rewards.active and cart.total_rewards_to_earn and store.settings.rewards.message_checkout %}
                                <div class="callout callout-info">
                                    <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                    {{ store.settings.rewards.message_checkout|rewards_message(cart.total_rewards_to_earn) }}
                                </div>
                            {% endif %}

                            <div class="table-cart-products well-featured {{ store.theme_options.well_featured_shadow }} d-none d-md-block">
                                <table class="cart-wishlist-table table">
                                    <thead>
                                        <tr>
                                            <th class="name" colspan="2">{{ 'lang.storefront.account.orders.order.product.title'|t }}</th>
                                            <th class="price">{{ 'lang.storefront.cart.product.price.label'|t }}</th>
                                            <th class="quantity">{{ 'lang.storefront.layout.product.quantity'|t }}</th>
                                            <th class="subtotal">{{ 'lang.storefront.order.total'|t }}</th>
                                            <th class="remove">&nbsp;</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        {% for item in cart.items %}
                                            <tr data-product="{{ item.product_id }}" data-product-option="{{ item.options|keys[0] }}">
                                                <td class="thumbnail"><a href="{{ item.product_url }}"><img class="lazy" src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ item.image }}" alt="{{ item.image.alt ? item.image.alt : item.title|e }}" title="{{ item.title|e }}"></a></td>
                                                <td class="name">
                                                    <a href="{{ item.product_url }}">{{ item.title }}</a>

                                                    {% if item.extras %}
                                                        <div class="items-extra-wrapper">
                                                            <a href="#item-extra-{{ item.item_id }}" class=" margin-top-xxs inline-block small text-default" data-toggle="collapse">{{ item.extras|length }} {{ item.extras|length > 1 ? 'lang.storefront.product.extra_options.plural.label'|t : 'lang.storefront.product.extra_options.singular.label'|t }} <span class="text-muted">({{ item.subtotal_extras > 0 ? item.subtotal_extras | money_with_sign : 'lang.storefront.cart.order_summary.shipping_total.free'|t }})</span> {{ icons('angle-down') }}</a>

                                                            <ul class="list-group extra-options collapse margin-bottom-0" id="item-extra-{{ item.item_id }}">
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
                                                </td>
                                                <td class="price text-nowrap"><span>{{ item.price | money_with_sign }}</span></td>
                                                <td class="quantity">
                                                    {% if user.wholesale is same as(true) %}
                                                        {% set effective_min_qty = item.min_quantity_wholesale ?? (item.wholesale ? null : item.min_quantity) %}
                                                        {% set effective_max_qty = item.max_quantity_wholesale ?? (item.wholesale ? null : item.max_quantity) %}
                                                    {% else %}
                                                        {% set effective_min_qty = item.min_quantity %}
                                                        {% set effective_max_qty = item.max_quantity %}
                                                    {% endif %}
                                                    <div class="product-quantity {{ item.stock_sold_single ? 'hintT-bottom' }}" {% if item.stock_sold_single %} data-hint="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" title="{{ 'lang.storefront.cart.product_limit.tooltip'|t }}" readonly {% endif %}>
                                                        <span class="qty-btn minus">{{ icons('minus') }}</span>
                                                        <input type="text" class="input-qty input-qtd" name="qtd[{{ item.item_id }}]" value="{{ item.qty }}" min="{{ ((item.has_extra_options ?? item.extras) and not item.min_quantity_enforce_extras) ? 1 : (effective_min_qty ?: 1) }}" {% if effective_max_qty %} max="{{ effective_max_qty }}" {% endif %}>
                                                        <span class="qty-btn plus">{{ icons('plus') }}</span>
                                                    </div>
                                                </td>
                                                <td class="subtotal text-nowrap"><span>{{ item.subtotal | money_with_sign }}</span></td>
                                                <td class="remove text-center"><a href="{{ item.remove_link }}" class="btn">×</a></td>
                                            </tr>
                                        {% endfor %}
                                    </tbody>
                                </table>

                                <div class="table-footer">
                                    <div class="cart-buttons">
                                        <button type="submit" formaction="{{ site_url('cart/post/update') }}" class="btn btn-sm _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }} update-cart-btn">{{ icons('sync', 'fa-lg') }} {{ 'lang.storefront.cart.update.button'|t }}</button>
                                        <button type="submit" formaction="{{ site_url('cart/post/data') }}" class="btn btn-sm btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('shopping-basket', 'fa-lg') }} {{ 'lang.storefront.layout.button.checkout'|t }}</button>
                                    </div>
                                </div>
                            </div>

                            <div class="mobile-cart well-featured {{ store.theme_options.well_featured_shadow }} margin-bottom d-block d-md-none">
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

                            <div class="well well-default {{ store.theme_options.well_default_shadow }} text-center margin-top margin-bottom d-none d-sm-none d-md-block">
                                <h3 class="margin-bottom-md">{{ 'lang.storefront.cart.questions.title'|t }}</h3>
                                <p class="margin-0">{{ 'lang.storefront.cart.questions.text'|t([site_url('contact')]) }}</p>
                            </div>

                        </div>

                        <div class="col-lg-4">

                            <div class="order-resume-container">
                                <div class="cart-totals well-featured {{ store.theme_options.well_featured_shadow }} order-resume">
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

                                    <hr>

                                    <div class="coupon-code">
                                        <div class="coupon-code-input {{ not cart.coupon ? '' : 'hidden' }}">
                                            <div class="input-group">
                                                <div class="has-float-label">
                                                    <input type="text" value="{{ cart.coupon.code }}" class="form-control" id="cupao" name="cupao" placeholder="{{ 'lang.storefront.cart.order_summary.coupon_code.placeholder'|t }}">
                                                    <label for="cupao">{{ 'lang.storefront.cart.order_summary.coupon_code.title'|t }}</label>
                                                    <span class="input-group-btn">
                                                        <button type="submit" formaction="{{ site_url('cart/coupon/add') }}" class="btn btn-sm btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.cart.order_summary.coupon_code.button'|t }}</button>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="coupon-code-label margin-top-xxs {{ cart.coupon ? cart.coupon.code : 'hidden' }}">
                                            <span class="label label-light-bg">
                                                {{ icons('tags') }}
                                                <span class="coupon-code-text">{{ cart.coupon.code }}</span>
                                                <a href="{{ site_url('cart/coupon/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                            </span>
                                        </div>
                                    </div>

                                    <hr>

                                    {% if user.is_logged_in and store.settings.rewards.active and user.rewards %}
                                        <div class="cart-rewards">
                                            <p class="{{ not cart.rewards ? '' : 'hidden' }}">{{ store.settings.rewards.message_redeem_checkout|rewards_message(user.rewards) }}</p>

                                            <div class="cart-rewards-input {{ not cart.rewards ? '' : 'hidden' }}">
                                                <div class="input-group">
                                                    <div class="has-float-label">
                                                        <input type="number" value="" class="form-control" id="rewards" name="rewards" placeholder="{{ 'lang.storefront.cart.order_summary.cart_rewards.placeholder'|t([rewards_label|lower]) }}" min="0" max="{{ user.rewards }}">
                                                        <label for="rewards">{{ rewards_label }}</label>
                                                        <span class="input-group-btn">
                                                            <button type="submit" formaction="{{ site_url('cart/rewards/add') }}" class="btn btn-sm btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.cart.order_summary.cart_rewards.button'|t }}</button>
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="cart-rewards-label margin-top-xxs {{ cart.rewards ? '' : 'hidden' }}">
                                                <span class="label label-light-bg">
                                                    {{ icons('trophy') }}
                                                    <span class="cart-rewards-text">{{ cart.rewards.rewards|rewards_label }}</span>
                                                    <a href="{{ site_url('cart/rewards/remove') }}" class="btn-close">{{ icons('times') }}</a>
                                                </span>
                                            </div>
                                        </div>

                                    {% endif %}

                                    <button type="submit" formaction="{{ site_url('cart/post/update') }}" class="btn btn-sm _btn-default {{ store.theme_options.button_default_shadow }} btn-default {{ store.theme_options.button_default_shadow }} update-cart-btn d-block d-lg-none">{{ icons('sync', 'fa-lg') }} {{ 'lang.storefront.cart.update.button'|t }}</button>
                                    <button type="submit" formaction="{{ site_url('cart/post/data') }}" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('shopping-basket', 'fa-lg') }} {{ 'lang.storefront.layout.button.checkout'|t }}</button>
                                </div>
                            </div>

                            <div id="payment-method-messaging-element"></div>

                            <div class="well well-default {{ store.theme_options.well_default_shadow }} text-center margin-top d-block d-md-none">
                                <h3 class="margin-bottom-md">{{ 'lang.storefront.cart.questions.title'|t }}</h3>
                                <p class="margin-0">{{ 'lang.storefront.cart.questions.text'|t([site_url('contact')]) }}</p>
                            </div>

                        </div>

                    </div>
                {{ form_close() }}

                {% if store.settings.cart.related_products_intelligent %}
                    <div class="related-products margin-top-lg hidden" data-load="related-products" data-href="{{ site_url('related-products') }}" data-products="{{ cart.items|column('product_id')|json_encode }}" data-num-products="4" data-products-per-row="{{ products_per_row }}" data-css-class-wrapper="cart-related-products" data-type="intelligent">
                        <div class="text-center">
                            <h3>{{ 'lang.storefront.cart.related_products.title'|t }}</h3>
                            <div class="related-products-placement margin-top">
                                <div class="products cart-related-products row row-cols-{{ mobile_products_per_row }} row-cols-sm-2 row-cols-md-3 row-cols-lg-{{ products_per_row }} justify-content-center"></div>
                            </div>
                        </div>
                    </div>
                {% endif %}

            {% else %}

                <div class="row">
                    <div class="col">
                        <h2 class="h4">{{ 'lang.storefront.cart.no_products'|t }}</h2>
                        <p>{{ 'lang.storefront.cart.no_products.discover'|t([site_url('new'), site_url('sales')]) }}</p>
                    </div>
                </div>

            {% endif %}
        </div>

    </div>

{% endblock %}

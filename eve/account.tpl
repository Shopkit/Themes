{#
Description: User account page
#}

{% macro order_table_list(order_data, limit_rows = null) %}
    {% if order_data %}
        {% set orders_to_show = limit_rows ? order_data[:limit_rows] : order_data %}

        <div class="table-responsive margin-top-sm">
            <table class="table well-featured table-striped table-hover">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>{{ 'lang.storefront.order.date'|t }}</th>
                        <th>{{ 'lang.storefront.order.status'|t }}</th>
                        <th class="text-center">{{ 'lang.storefront.order.paid'|t }}</th>
                        <th class="text-right">{{ 'lang.storefront.order.total'|t }}</th>
                        <th class="text-center">{{ 'lang.storefront.order.tracking'|t }}</th>
                    </tr>
                </thead>
                <tbody>
                    {% for order in orders_to_show %}
                        <tr>
                            <td><a href="{{ site_url('account/orders?id=' ~ order.id) }}" style="text-decoration:underline" class="modal-order-detail"><strong>#{{ order.id }}</strong></a></td>
                            <td>{{ order.created_at|format_datetime('long', 'none') }}</td>
                            <td>{{ order.status_description }}</td>
                            <td class="text-center">{{ order.paid ? icons('check', 'text-success') : icons('times') }}</td>
                            <td class="text-right">{{ order.total|money_with_sign(order.currency) }}</td>
                            <td class="text-center">{% if order.tracking_url %}<a href="{{ order.tracking_url }}" class="" target="_blank">{{ icons('map-marker') }}</a>{% else %}-{% endif %}</td>
                        </tr>
                    {% endfor %}
                </tbody>
            </table>
        </div>
        {% if limit_rows and order_data|length > limit_rows %}
            <div class="text-center margin-top-sm">
                <a class="text-link h4" href="{{ site_url('account/orders') }}">{{ 'lang.storefront.account.order_data.view_all'|t }}</a>
            </div>
        {% endif %}
    {% else %}
        <p>{{ 'lang.storefront.account.order_data.no_orders'|t }}</p>
    {% endif %}

    <div class="span12">
        <hr>
        {{ pagination("order_data") }}
    </div>
{% endmacro %}

{% macro account_navigation() %}
    <div class="panel-body">
        <ul>
            <li><a href="{{ site_url('account/orders') }}" class="{{ current_page == 'account-orders' ? 'active' }}">{{ icons('shopping-bag') }} {{ 'lang.storefront.layout.orders.title'|t }}</a></li>
            <li><a href="{{ site_url('account/profile') }}" class="{{ current_page == 'account-profile' ? 'active' }}">{{ icons('user') }} {{ 'lang.storefront.layout.client.title'|t }}</a></li>
            <li><a href="{{ site_url('account/wishlist') }}" class="{{ current_page == 'account-wishlist' ? 'active' }}">{{ icons('heart') }} {{ 'lang.storefront.layout.wishlist.title'|t }}</a></li>
            {% if store.settings.rewards.active %}<li><a href="{{ site_url('account/rewards') }}" class="{{ current_page == 'account-rewards' ? 'active' }}">{{ icons('trophy') }} {{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }}</a></li>{% endif %}
            <li><a href="{{ site_url('account/logout') }}" class="{{ current_page == 'account-orders' ? 'active' }}">{{ icons('sign-out') }} {{ 'lang.storefront.layout.logout.title'|t }}</a></li>
        </ul>
    </div>
{% endmacro %}

{% import _self as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h2>{{ 'lang.storefront.account.my_account'|t }}</h2>
    </section>

    <section class="affected-by-mobile-nav site-content">

        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col-sm-3">
                    <div class="panel-group margin-top-xs">
                        <div class="panel well-featured {{ store.theme_options.well_featured_shadow }} panel-default">
                            <div class="panel-heading">
                                <h4 class="panel-title">
                                <a href="{{ site_url('account') }}" class="text-uppercase">{{ 'lang.storefront.account.my_account'|t }}</a>
                            </div>

                            {{ account_macros.account_navigation() }}

                        </div>
                    </div>
                </div>

                <div class="col-sm-8 col-sm-offset-1">
                    <h1 class="margin-bottom word-break">{{ 'lang.storefront.layout.greetings'|t }} <strong>{{ user.name|first_word }}</strong>.</h1>

                    {% if store.settings.rewards.active and store.settings.rewards.message_account and user.rewards %}
                        <div class="callout callout-info">
                            <h4><i>{{ icons('trophy') }}</i> {{ rewards_label }}</h4>
                            {{ store.settings.rewards.message_account|rewards_message(user.rewards) }}
                            {{ store.settings.rewards.message_saved_account and user.rewards_savings > 0 ? '<br>' ~ store.settings.rewards.message_saved_account|rewards_message(user.rewards, user.rewards_savings) : '' }}
                        </div>
                    {% endif %}

                    <h3 class="light margin-bottom">{{ 'lang.storefront.account.latest_orders'|t }}</h3>
                    {{ account_macros.order_table_list(user.orders, 5) }}

                    <h3 class="light margin-bottom">{{ 'lang.storefront.account.my_addresses'|t }}</h3>
                    <div class="row">
                        <div class="col-sm-6">
                            <h4>{{ 'lang.storefront.order.delivery.address'|t }}</h4>
                            <p>
                                {% if user.delivery.address %}
                                    {{ user.delivery.name }}<br>
                                    {{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
                                    {{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
                                    {{ user.delivery.country }}<br>
                                {% else %}
                                    {{ 'lang.storefront.order.delivery.no_address'|t }}<br>
                                {% endif %}
                                <a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <h4>{{ 'lang.storefront.order.billing.address'|t }}</h4>
                            <p>
                                {% if user.billing.address %}
                                    {{ user.billing.name }}<br>
                                    {{ user.billing.address }} {{ user.billing.address_extra }}<br>
                                    {{ user.billing.zip_code }} {{ user.billing.city }}<br>
                                    {{ user.billing.country }}<br>
                                {% else %}
                                    {{ 'lang.storefront.order.billing.no_address'|t }}<br>
                                {% endif %}
                                <a href="{{ site_url('account/profile') }}">{{ 'lang.storefront.order.edit'|t }}</a>
                            </p>
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </section>
{% endblock %}
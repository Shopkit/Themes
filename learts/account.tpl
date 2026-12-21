{#
Description: User account page
#}

{% macro order_table_list(order_data, limit_rows = null) %}
    {% if order_data %}
        {% set orders_to_show = limit_rows ? order_data[:limit_rows] : order_data %}

        <div class="table-responsive well-featured">
            <table class="table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>{{ 'lang.storefront.order.date'|t }}</th>
                        <th>{{ 'lang.storefront.order.status'|t }}</th>
                        <th class="text-center">{{ 'lang.storefront.order.paid'|t }}</th>
                        <th class="text-center">{{ 'lang.storefront.order.tracking'|t }}</th>
                        <th class="text-right">{{ 'lang.storefront.order.total'|t }}</th>
                    </tr>
                </thead>
                <tbody>
                    {% for order in orders_to_show %}
                        <tr>
                            <td><a href="{{ site_url('account/orders?id=' ~ order.id)}}" style="text-decoration:underline" class="modal-order-detail"><strong>#{{ order.id }}</strong></a></td>
                            <td>{{ order.created_at|format_datetime('long', 'none') }}</td>
                            <td>{{ order.status_description }}</td>
                            <td class="text-center">{{ order.paid ? '<span class="text-success" aria-hidden="true">' ~ icons('check', 'fa-lg') ~ '</span>' : icons('times', 'fa-lg') }}</td>
                            <td class="text-center">{% if order.tracking_url %}<a href="{{ order.tracking_url }}" class="" target="_blank">{{ icons('map-marker', 'fa-lg') }}</a>{% else %}-{% endif %}</td>
                            <td class="text-right">{{ order.total|money_with_sign(order.currency) }}</td>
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
        <hr>
        <div class="margin-top">
            {{ pagination("order_data") }}
        </div>
    {% else %}
        <p>{{ 'lang.storefront.account.order_data.no_orders'|t }}.</p>
        <hr>
    {% endif %}

{% endmacro %}

{% macro account_navigation() %}
    <div class="myaccount-tab-list nav well-featured">
        <a href="{{ site_url('account')}}" class="text-heading h5 bold margin-0 {{ current_page == 'account' ? 'active' }}">{{ 'lang.storefront.account.my_account'|t }}</a></h5>
        <a href="{{ site_url('account/orders')}}" class="{{ current_page == 'account-orders' ? 'active' }}">{{ 'lang.storefront.layout.orders.title'|t }} <div class="text-center flex">{{ icons('file-text', 'fa-lg') }}</div></a>
        <a href="{{ site_url('account/profile')}}" class="{{ current_page == 'account-profile' ? 'active' }}">{{ 'lang.storefront.layout.client.title'|t }} <div class="text-center flex">{{ icons('user', 'fa-lg') }}</div></a>
        <a href="{{ site_url('account/wishlist')}}" class="{{ current_page == 'account-wishlist' ? 'active' }}">{{ 'lang.storefront.layout.wishlist.title'|t }} <div class="text-center flex">{{ icons('heart', 'fa-lg') }}</div></a>
        {% if store.settings.rewards.active %}<a href="{{ site_url('account/rewards')}}" class="{{ current_page == 'account-rewards' ? 'active' }}">{{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }} <div class="text-center flex">{{ icons('trophy', 'fa-lg') }}</div></a>{% endif %}
        <a href="{{ site_url('account/logout')}}">{{ 'lang.storefront.layout.logout.title'|t }} <div class="text-center flex">{{ icons('sign-out', 'fa-lg') }}</div></a>
    </div>
{% endmacro %}

{% import _self as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.account.my_account'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.account.my_account'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding">
        <div class="{{ layout_container }}">
            <div class="row">

                <div class="col-lg-4 col-12 margin-bottom">
                    {{ account_macros.account_navigation() }}
                </div>

                <div class="col-lg-8 col-12">

                    <div id="dashboad">
                        <h1 class="word-break">{{ 'lang.storefront.layout.greetings'|t }} <strong>{{ user.name|first_word }}</strong>.</h1>
                    </div>

                    {% if store.settings.rewards.active and store.settings.rewards.message_account and user.rewards %}
                        <div class="callout callout-info">
                        <h4><i>{{ icons('trophy', 'fa-lg') }}</i> {{ rewards_label }}</h4>
                            {{ store.settings.rewards.message_account|rewards_message(user.rewards) }}
                            {{ store.settings.rewards.message_saved_account and user.rewards_savings > 0 ? '<br><br>' ~ store.settings.rewards.message_saved_account|rewards_message(user.rewards, user.rewards_savings) : '' }}
                        </div>
                    {% endif %}

                    <div id="orders">
                        <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.account.latest_orders'|t }}</h4>
                        <div class="order">
                            {{ account_macros.order_table_list(user.orders, 5) }}
                        </div>
                    </div>

                    <div id="address">
                        <div class="address">
                            <h4 class="title margin-bottom-xs margin-top">{{ 'lang.storefront.account.my_addresses'|t }}</h4>
                            <div class="row">
                                <div class="col-md-6 col-12 margin-bottom">

                                    <h5 class="title margin-bottom-xs margin-top-sm">{{ 'lang.storefront.order.delivery.address'|t }}</h5>

                                    {% if user.delivery.address %}
                                        <address>
                                            <p>
                                                {{ user.delivery.name }}<br>
                                                {{ user.delivery.address }} {{ user.delivery.address_extra }}<br>
                                                {{ user.delivery.zip_code }} {{ user.delivery.city }}<br>
                                                {{ user.delivery.country }}

                                                {% if user.delivery.phone %}
                                                    <br>{{ 'lang.storefront.form.phone.label'|t }}: {{ user.delivery.phone }}
                                                {% endif %}
                                            </p>
                                        </address>
                                    {% else %}
                                        <p>{{ 'lang.storefront.order.delivery.no_address'|t }}<br><a href="{{ site_url('account/profile') }}" class="edit-link text-underline">{{ 'lang.storefront.order.edit'|t }}</a></p>
                                    {% endif %}
                                </div>
                                <div class="col-md-6 col-12">
                                    <h5 class="title margin-bottom-xs margin-top-sm">{{ 'lang.storefront.order.billing.address'|t }}</h5>
                                    {% if user.billing.address %}
                                        <address>
                                            <p>
                                                {{ user.billing.name }}<br>
                                                {{ user.billing.address }} {{ user.billing.address_extra }}<br>
                                                {{ user.billing.zip_code }} {{ user.billing.city }}<br>
                                                {{ user.billing.country }}

                                                {% if user.billing.phone %}
                                                    <br>{{ 'lang.storefront.form.phone.label'|t }}: {{ user.billing.phone }}
                                                {% endif %}
                                            </p>
                                        </address>
                                    {% else %}
                                        <p> {{ 'lang.storefront.order.billing.no_address'|t }}<br><a href="{{ site_url('account/profile') }}" class="edit-link text-underline">{{ 'lang.storefront.order.edit'|t }}</a></p>
                                    {% endif %}
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>

{% endblock %}
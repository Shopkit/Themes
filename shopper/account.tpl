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
							<td><a href="{{ site_url('account/orders?id=' ~ order.id)}}" style="text-decoration:underline" class="modal-order-detail"><strong>#{{ order.id }}</strong></a></td>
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
	<div class="row-fluid">
		<div class="span12">
			<hr>
			{{ pagination("order_data") }}
		</div>
	</div>
{% endmacro %}

{% macro account_navigation() %}
	<ul class="nav well-featured {{ store.theme_options.well_featured_shadow }}">
		<li class="account-heading"><h4><a href="{{ site_url('account') }}" class="link-inherit">{{ 'lang.storefront.account.my_account'|t }}</a></h4></li>
		<li class="{{ current_page == 'account-orders' ? 'active' }}"><a href="{{ site_url('account/orders')}}">{{ icons('shopping-bag') }} {{ 'lang.storefront.layout.orders.title'|t }}</a></li>
		<li class="{{ current_page == 'account-profile' ? 'active' }}"><a href="{{ site_url('account/profile')}}">{{ icons('user') }} {{ 'lang.storefront.layout.client.title'|t }}</a></li>
		<li class="{{ current_page == 'account-wishlist' ? 'active' }}"><a href="{{ site_url('account/wishlist')}}">{{ icons('heart') }} {{ 'lang.storefront.layout.wishlist.title'|t }}</a></li>
		{% if store.settings.rewards.active %}<li class="{{ current_page == 'account-rewards' ? 'active' }}"><a href="{{ site_url('account/rewards')}}">{{ icons('trophy') }} {{ store.settings.rewards.plural_label ?: 'lang.storefront.account.rewards.plural.label'|t }}</a></li>{% endif %}
		<li><a href="{{ site_url('account/logout')}}">{{ icons('sign-out') }} {{ 'lang.storefront.layout.logout.title'|t }}</a></li>
	</ul>
{% endmacro %}

{% import _self as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

	<div class="content">
		<div class="row-fluid">

			<div class="span3">
				<div class="account-navigation">
					{{ account_macros.account_navigation() }}
				</div>
			</div>

			<div class="span8 offset1">
				<h1 class="word-break">{{ 'lang.storefront.layout.greetings'|t }} <strong>{{ user.name|first_word }}</strong>.</h1>

				{% if store.settings.rewards.active and store.settings.rewards.message_account and user.rewards %}
					<div class="alert alert-info">
						<h4><i>{{ icons('trophy') }}</i> {{ rewards_label }}</h4>
						{{ store.settings.rewards.message_account|rewards_message(user.rewards) }}
						{{ store.settings.rewards.message_saved_account and user.rewards_savings > 0 ? '<br>' ~ store.settings.rewards.message_saved_account|rewards_message(user.rewards, user.rewards_savings) : '' }}
					</div>
				{% endif %}

				<h3>{{ 'lang.storefront.account.latest_orders'|t }}</h3>
				{{ account_macros.order_table_list(user.orders, 5) }}

				<h3>{{ 'lang.storefront.account.my_addresses'|t }}</h3>
				<div class="row-fluid">
					<div class="span6">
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
					<div class="span6">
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
{% endblock %}
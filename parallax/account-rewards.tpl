{#
Description: Rewards account page
#}

{% import 'account.tpl' as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}
    <section class="affected-by-mobile-nav site-content">

        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col-sm-3">
                    <div class="panel panel-default margin-top-md">
                        <div class="panel-heading">
                            <a href="{{ site_url('account') }}" class="link-inherit">{{ 'lang.storefront.account.my_account'|t }}</a>
                        </div>

                        {{ account_macros.account_navigation() }}

                    </div>
                </div>

                <div class="col-sm-8 col-sm-offset-1">
                    <h1 class="word-break">{{ 'lang.storefront.layout.greetings'|t }} <strong>{{ user.name|first_word }}</strong>.</h1>

                    <div class="margin-bottom">
                        <h4>{{ 'lang.storefront.account.rewards.available.text'|t }} <strong class="text-underline">{{ user.rewards|rewards_label }}</strong></h4>
                        {{ store.settings.rewards.page ? '<p><a href="'~ store.settings.rewards.page.url ~'">Saber mais</a></p>' : '' }}
                    </div>

                    <h3 class="margin-bottom text-muted">{{ 'lang.storefront.account.rewards.history'|t }}</h3>
                    {% if user.rewards_history %}
                        <div class="table-responsive order-table-list">
                            <table class="table well-featured table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>{{ 'lang.storefront.account.rewards.type'|t }}</th>
                                        <th>{{ 'lang.storefront.account.rewards.date'|t }}</th>
                                        <th>{{ 'lang.storefront.account.rewards.expire_at'|t }}</th>
                                        <th>{{ 'lang.storefront.account.rewards.description'|t }}</th>
                                        <th class="text-center">{{ 'lang.storefront.account.rewards.points'|t }}</th>
                                        <th class="text-center">{{ 'lang.storefront.account.rewards.balance'|t }}</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {% for entry in user.rewards_history %}
                                        <tr>
                                            <td>{{ entry.event}}</td>
                                            <td class="text-nowrap">{{ entry.date|format_datetime('long','none') }}</td>
                                            <td class="text-nowrap">{{ entry.expire_at ? entry.expire_at|format_datetime('long','none') : '' }}</td>
                                            <td>{{ entry.description }}</td>
                                            <td class="text-center">{{ entry.points <= 0 ? entry.points : '+' ~ entry.points }}</td>
                                            <td class="text-center">{{ entry.balance }}</td>
                                        </tr>
                                    {% endfor %}
                                </tbody>
                            </table>
                        </div>
                    {% else %}
                        <p>{{ 'lang.storefront.account.rewards.no_history'|t }}</p>
                    {% endif %}
                </div>
            </div>
        </div>

    </section>

{% endblock %}
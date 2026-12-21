{#
Description: Rewards account page
#}

{% import 'account.tpl' as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ rewards_label }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item"><a href="{{ site_url('account') }}">{{ 'lang.storefront.account.my_account'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ rewards_label }}</li>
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

                    <div>
                        <h4 class="title margin-bottom margin-top">{{ rewards_label }}</h4>
                    </div>

                    <div class="margin-bottom">
                        <h4>{{ 'lang.storefront.account.rewards.available.text'|t }} <strong class="text-underline">{{ user.rewards|rewards_label }}</strong></h4>
                        {{ store.settings.rewards.page ? '<p><a href="'~ store.settings.rewards.page.url ~'">Saber mais</a></p>' : '' }}
                    </div>

                    <div>
                        <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.account.rewards.history'|t }}</h4>
                    </div>

                    {% if user.rewards_history %}
                        <div class="table-responsive well-featured">
                            <table class="table">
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
                                            <td>{{ entry.date|format_datetime('long','none') }}</td>
                                            <td>{{ entry.expire_at ? entry.expire_at|format_datetime('long','none') : '' }}</td>
                                            <td>{{ entry.description }}</td>
                                            <td class="text-center">{{ entry.points <= 0 ? entry.points : '+' ~ entry.points }}</td>
                                            <td class="text-center">{{ entry.balance }}</td>
                                        </tr>
                                    {% endfor %}
                                </tbody>
                            </table>
                        </div>
                        <hr>
                    {% else %}
                        <div>{{ 'lang.storefront.account.rewards.no_history'|t }}</div>
                    {% endif %}
                </div>
            </div>
        </div>
    </div>

{% endblock %}
{#
Description: Wishlist account page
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
                        <h1 class="title">{{ 'lang.storefront.layout.wishlist.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item"><a href="{{ site_url('account') }}">{{ 'lang.storefront.account.my_account'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.layout.wishlist.title'|t }}</li>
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
                        <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.layout.wishlist.title'|t }}</h4>
                    </div>

                    {% if user.wishlist %}
                        <table class="cart-wishlist-table table">
                            <thead>
                                <tr>
                                    <th class="name" colspan="2">{{ 'lang.storefront.account.orders.order.product.title'|t }}</th>
                                    <th class="add-to-cart">&nbsp;</th>
                                    <th class="remove">&nbsp;</th>
                                </tr>
                            </thead>
                            <tbody>
                                {% for product in user.wishlist %}
                                    <tr>
                                        <td class="thumbnail"><a href="{{ product.url }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image }}" alt="{{ product.image.alt ? product.image.alt : product.title|e_attr }}" title="{{ product.title|e_attr }}" class="lazy"></a></td>
                                        <td class="name"> <a href="{{ product.url }}">{{ product.title }}</a></td>
                                        <td class="add-to-cart text-right"><a href="{{ product.add_cart_url }}" rel="nofollow" class="btn btn-md btn-default {{ store.theme_options.button_default_shadow }}">{{ icons('cart-plus', 'fa-lg') }} {{ 'lang.storefront.layout.button.add_to_cart'|t }}</a></td>
                                        <td class="remove"><a href="{{ product.remove_wishlist_url }}" class="btn">×</a></td>
                                    </tr>
                                {% endfor %}
                            </tbody>
                        </table>
                        <hr>
                    {% else %}
                        <div>{{ 'lang.storefront.account.wishlist.no_products'|t }}</div>
                    {% endif %}

                </div>
            </div>
        </div>
    </div>


{% endblock %}
{#
Description: Wishlist account page
#}

{% import 'account.tpl' as account_macros %}
{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h2>{{ 'lang.storefront.layout.wishlist.title'|t }}</h2>
        <ol class="breadcrumb">
            <li><a href="{{ site_url('account') }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active"><a href="{{ site_url('account/wishlist') }}">{{ 'lang.storefront.layout.wishlist.title'|t }}</a></li>
        </ol>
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

                    {% if user.wishlist %}
                        <div class="cart-table-container table-responsive">
                            <table class="cart-table table table-cart">
                                <tbody>
                                    {% for product in user.wishlist %}
                                        <tr>
                                            <td class="cart-img" width="110">
                                                <figure><a href="{{ product.url }}"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ product.image }}" alt="{{ product.image.alt ? product.image.alt : product.title|e_attr }}" title="{{ product.title|e_attr }}" class="border-radius lazy"></a></figure>
                                            </td>
                                            <td>
                                                <h4 class="normal margin-top-0 margin-bottom-xs"><a href="{{ product.url }}">{{ product.title }}</a></h4>

                                                {% if (product.stock_qty and product.stock_show_info) %}
                                                    <small>{{ 'lang.storefront.account.wishlist.stock_units'|t([product.stock_qty]) }}</small><br>
                                                {% endif %}

                                                <small>{{ 'lang.storefront.account.wishlist.add_date'|t([product.created_at|format_datetime('long','none')]) }}</small>
                                            </td>
                                            <td class="text-right" width="115">
                                                <ul class="list-unstyled list-inline">
                                                    <li><a href="{{ product.add_cart_url }}" rel="nofollow" class="button btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('cart-plus', 'fa-lg') }}</a></li>
                                                    <li><a href="{{ product.remove_wishlist_url }}" class="button btn-primary {{ store.theme_options.button_primary_shadow }}">{{ icons('trash', 'fa-lg') }}</a></li>
                                                </ul>
                                            </td>
                                        </tr>
                                    {% endfor %}
                                </tbody>
                            </table>
                        </div>
                    {% else %}
                        <p>{{ 'lang.storefront.account.wishlist.no_products'|t }}</p>
                    {% endif %}
                </div>
            </div>
        </div>

    </section>

{% endblock %}
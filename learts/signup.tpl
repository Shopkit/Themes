{#
Description: Register page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ 'lang.storefront.login.signup.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.login.signup.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding">
        <div class="{{ layout_container }}">

            {% if errors.form %}
                <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }} margin-bottom">
                    <h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
                    <p>{{ errors.form }}</p>
                </div>
            {% endif %}

            <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }} shopkit-auth-callout margin-bottom hidden">
                <h2 class="h4">{{ 'lang.storefront.layout.events.form.error'|t }}</h2>
            </div>

            <div class="row no-gutters">

                <div class="col">
                    <div class="shopkit-auth-form-register-section">

                        <div class="col-lg-6">

                            <div class="user-login-register well-default {{ store.theme_options.well_default_shadow }}">
                                <div class="login-register-title">
                                    <h2 class="title">{{ 'lang.storefront.login.signup.title'|t }}</h2>
                                    <p class="desc">{{ 'lang.storefront.signin.no_account.text'|t }} {{ 'lang.storefront.signin.no_account.signup'|t }}</p>
                                </div>
                                <div class="login-register-form">
                                    {{ form_open(site_url('signup/post'), { 'method' : 'post', 'class' : 'shopkit-auth-form shopkit-auth-form-signup ignore-ajax' }) }}
                                        <div class="row">
                                            <div class="col-12 margin-bottom">
                                                <div class="has-float-label">
                                                    <input type="text" name="shopkit-auth-name" id="shopkit-auth-name" autocomplete="name" placeholder=" " class="form-control" required>
                                                    <label for="shopkit-auth-name">{{ 'lang.storefront.form.name.label'|t }}</label>
                                                </div>
                                            </div>
                                            <div class="col-12 margin-bottom">
                                                <div class="has-float-label">
                                                    <input type="email" name="shopkit-auth-email" id="shopkit-auth-email" autocomplete="email" placeholder=" " class="form-control" required>
                                                    <label for="shopkit-auth-email">{{ 'lang.storefront.form.email.label'|t }}</label>
                                                </div>
                                            </div>
                                            <div class="col-12 margin-bottom">
                                                <div class="has-float-label">
                                                    <input type="password" name="shopkit-auth-password" id="shopkit-auth-password" autocomplete="new-password" placeholder=" " class="form-control" required>
                                                    <label for="shopkit-auth-password">{{ 'lang.storefront.form.password.label'|t }}</label>
                                                </div>
                                            </div>

                                            {% if apps.newsletter %}
                                            <div class="col-12 margin-bottom-sm">
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1">
                                                         {{ apps.newsletter.label }}
                                                    </label>
                                                </div>
                                            </div>
                                            {% endif %}

                                            {% if store.settings.wholesale.client_signup %}
                                            <div class="col-12 margin-bottom-sm">
                                                <div class="checkbox">
                                                    <label class="margin-0">
                                                        <input type="checkbox" name="shopkit-wholesale-signup" id="shopkit-wholesale-signup" value="1">
                                                         {{ store.settings.wholesale.checkbox_label }}
                                                    </label>
                                                </div>
                                            </div>
                                            {% endif %}

                                            {% if store.settings.cart.page_terms or store.settings.cart.page_privacy %}
                                                <div class="col-12 margin-bottom">
                                                    <div class="checkbox">
                                                        <label>
                                                            <input type="checkbox" name="shopkit-auth-accept-terms" id="shopkit-auth-accept-terms" value="1" required>
                                                            {% if store.settings.cart.page_terms and store.settings.cart.page_privacy %}
                                                                {{ 'lang.storefront.cart.terms_privacy'|t([store.settings.cart.page_terms.url, store.settings.cart.page_privacy.url]) }}
                                                            {% elseif store.settings.cart.page_terms and not store.settings.cart.page_privacy %}
                                                                {{ 'lang.storefront.cart.terms'|t([store.settings.cart.page_terms.url]) }}
                                                            {% elseif store.settings.cart.page_privacy and not store.settings.cart.terms %}
                                                                {{ 'lang.storefront.cart.privacy'|t([store.settings.cart.page_privacy.url]) }}
                                                            {% endif %}
                                                        </label>
                                                    </div>
                                                </div>
                                            {% endif %}

                                            <div class="col-12 margin-bottom">
                                                <div class="g-recaptcha" id="g_recaptcha_signup"></div>
                                            </div>

                                            <div class="col-12 text-center">
                                                <button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} shopkit-auth-btn-submit">{{ 'lang.storefront.login.signup.create_account.button'|t }}</button>
                                            </div>
                                        </div>
                                    {{ form_close() }}
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-6">
                            <div class="margin-top d-xl-none d-lg-none"></div>
                            <div class="shopkit-auth-form-login-info ">
                                <div class="login-register-title">
                                    <h2 class="title margin-bottom-lg">{{ 'lang.storefront.signin.login.text'|t }}</h2>
                                    <a href="{{ site_url('signin') }}" class="btn btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.login.signin.title'|t }}</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>

    </div>

{% endblock %}
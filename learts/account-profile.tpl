{#
Description: Account profile page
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
                        <h1 class="title">{{ 'lang.storefront.layout.client.title'|t }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item"><a href="{{ site_url('account') }}">{{ 'lang.storefront.account.my_account'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.layout.client.title'|t }}</li>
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

                    {% if errors.form %}
                        <div class="callout callout-danger {{ store.theme_options.well_danger_shadow }}">
                            <h4>{{ 'lang.storefront.layout.events.form.error'|t }}</h4>
                            {{ errors.form }}
                        </div>
                    {% endif %}

                    {% if events.client.save_profile_success %}
                        <div class="callout callout-success {{ store.theme_options.well_success_shadow }}">
                            <p>{{ 'lang.storefront.layout.events.client.save_profile_success'|t }}</p>
                        </div>
                    {% endif %}

                    {% if store.settings.rewards.newsletter and not user.subscribe_newsletter %}
                        {% if store.settings.rewards.message_newsletter %}
                            <div class="callout callout-info">
                                <i class="icon margin-right-xxs">{{ icons('trophy') }}</i>
                                {{ store.settings.rewards.message_newsletter|rewards_message(store.settings.rewards.newsletter_ratio) }}
                            </div>
                        {% endif %}
                    {% endif %}

                    {{ form_open('account/save-profile', {'role': 'form'}) }}

                        <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.layout.client.title'|t }}</h4>

                        <div class="row">
                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <input type="text" name="name" id="name" autocomplete="name" value="{{ user.name }}" placeholder=" " class="form-control" required>
                                    <label for="name">{{ 'lang.storefront.form.name.label'|t }} <abbr class="required">*</abbr></label>
                                </div>
                            </div>

                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <input type="email" name="email" id="email" autocomplete="email" value="{{ user.email }}" placeholder=" " class="form-control" required>
                                    <label for="email">{{ 'lang.storefront.form.email.label'|t }} <abbr class="required">*</abbr></label>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            {% if store.settings.cart.field_company != 'hidden' %}
                                <div class="col-md-6 margin-bottom-md">
                                    <div class="has-float-label">
                                        <input type="text" name="company" id="company" autocomplete="organization" value="{{ user.company }}" class="form-control" placeholder="{{ store.settings.cart.field_company == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}" {{ store.settings.cart.field_company == 'required' ? 'required' }}>
                                        <label for="company">{{ 'lang.storefront.order.client.company'|t }} {{ store.settings.cart.field_company == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                    </div>
                                </div>
                            {% endif %}

                            {% if store.settings.cart.field_fiscal_id != 'hidden' %}
                                <div class="col-md-6 margin-bottom-md">
                                    <div class="has-float-label">
                                        <input type="text" name="fiscal_id" id="fiscal_id" value="{{ user.fiscal_id }}" class="form-control" placeholder="{{ store.settings.cart.field_fiscal_id == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}" {{ store.settings.cart.field_fiscal_id == 'required' ? 'required' }}>
                                        <label for="fiscal_id">{{ user.l10n.tax_id_abbr }} {{ store.settings.cart.field_fiscal_id == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                    </div>
                                </div>
                            {% endif %}
                        </div>

                        <div class="row">
                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <select name="locale" id="locale" autocomplete="language" class="select2-noSearch form-control" required>
                                        {% for key, name in locales %}
                                            <option value="{{ key }}" {% if user.locale == key %} selected {% endif %}>{{ name }}</option>
                                        {% endfor %}
                                    </select>
                                    <label for="locale">{{ 'lang.storefront.form.language.label'|t }} <abbr class="required">*</abbr></label>
                                </div>
                            </div>
                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <select name="gender" id="gender" autocomplete="sex" class="select2-noSearch form-control">
                                        <option value=""></option>
                                        <option value="female" {% if user.gender == 'female' %} selected {% endif %}>{{ 'lang.storefront.form.gender.female'|t }}</option>
                                        <option value="male" {% if user.gender == 'male' %} selected {% endif %}>{{ 'lang.storefront.form.gender.male'|t }}</option>
                                        <option value="other" {% if user.gender == 'other' %} selected {% endif %}>{{ 'lang.storefront.form.gender.other'|t }}</option>
                                    </select>
                                    <label for="gender">{{ 'lang.storefront.form.gender.label'|t }}</label>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <input type="date" name="birthday" id="birthday" autocomplete="bday" value="{{ user.birthday }}" placeholder=" " class="form-control">
                                    <label for="birthday">{{ 'lang.storefront.form.birthday.label'|t }}</label>
                                </div>
                            </div>
                            <div class="col-md-6 margin-bottom-md">
                                {% if apps.newsletter %}
                                    <div class="checkbox">
                                        <label>
                                            <input type="checkbox" name="subscribe_newsletter" id="subscribe_newsletter" value="1" {% if user.subscribe_newsletter %} checked {% endif %}>
                                            {{ apps.newsletter.label }}
                                        </label>
                                    </div>
                                {% endif %}
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <input type="password" name="password" id="password" autocomplete="new-password" class="form-control" placeholder=" ">
                                    <label for="password">{{ 'lang.storefront.form.password.label'|t }}</label>
                                </div>
                            </div>

                            <div class="col-md-6 margin-bottom-md">
                                <div class="has-float-label">
                                    <input type="password" name="repeat_password" id="repeat_password" autocomplete="new-password" placeholder=" " class="form-control">
                                    <label for="repeat_password">{{ 'lang.storefront.form.repeat_password.label'|t }}</label>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-12">
                                <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.order.delivery.address'|t }}</h4>
                            </div>

                            <div class="col-12 delivery-info">

                                <div class="row">
                                    <div class="col-md-8 col-12 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="delivery_name" id="delivery_name" autocomplete="shipping name" value="{{ user.delivery.name }}" placeholder=" " class="form-control" required>
                                            <label for="delivery_name">{{ 'lang.storefront.form.name.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    {% if store.settings.cart.field_delivery_phone != 'hidden' %}
                                        <div class="col-md-4 col-12 margin-bottom-md">
                                            <div class="has-float-label">
                                                <input type="tel" name="delivery_phone" id="delivery_phone" autocomplete="shipping tel" class="intl-validate form-control" value="{{ user.delivery.phone }}" placeholder="{{ store.settings.cart.field_delivery_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}">
                                                <label for="delivery_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_delivery_phone == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                            </div>
                                        </div>
                                    {% endif %}
                                </div>

                                <div class="row">
                                    <div class="col-12">
                                        <div class="row">
                                            <div class="col-md-8 margin-bottom-md">
                                                <div class="has-float-label">
                                                    <input type="text" id="delivery_address" autocomplete="shipping address-line1" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="delivery_address" value="{{ user.delivery.address }}" class="form-control" data-places="route" required>
                                                    <label for="delivery_address">{{ 'lang.storefront.form.address.label'|t }} <abbr class="required">*</abbr></label>
                                                </div>
                                            </div>
                                            <div class="col-md-4 margin-bottom-md">
                                                <div class="has-float-label">
                                                    <input type="text" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="delivery_address_extra" id="delivery_address_extra" value="{{ user.delivery.address_extra }}" class="form-control" autocomplete="shipping address-line2">
                                                    <label for="delivery_address_extra">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-12 col-md-3 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="delivery_zip_code" id="delivery_zip_code" autocomplete="shipping postal-code" value="{{ user.delivery.zip_code }}" placeholder=" " class="form-control" data-places="postal_code" required>
                                            <label for="delivery_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    <div class="col-12 col-md-5 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="delivery_city" id="delivery_city" autocomplete="shipping address-level2" value="{{ user.delivery.city }}" placeholder=" " class="form-control" data-places="locality" required>
                                            <label for="delivery_city">{{ 'lang.storefront.form.city.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    <div class="col-12 col-md-4 margin-bottom-md">
                                        <div class="has-float-label">
                                            <select name="delivery_country" id="delivery_country" autocomplete="shipping country" class="select2-basic form-control" required>
                                                <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                {% for key, country in countries %}
                                                    <option value="{{ key }}" {% if user.delivery.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                {% endfor %}
                                            </select>
                                            <label for="delivery_country">{{ 'lang.storefront.form.country.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                        <div class="row">
                            <div class="col-12">
                                <h4 class="title margin-bottom margin-top">{{ 'lang.storefront.order.billing.address'|t }}</h4>
                            </div>

                            <div class="col-12 margin-bottom">
                                <label>
                                    <input type="checkbox" name="billing_info_same_delivery" id="billing_info_same_delivery" value="1" {% if not user.billing.same_as_delivery is same as(false) %} checked {% endif %} data-target=".billing-info">
                                    {{ 'lang.storefront.order.billing_info_same_delivery'|t }}
                                </label>
                            </div>

                            <div class="{% if not user.billing.same_as_delivery is same as(false) %}d-none{% endif %} col-12 margin-bottom billing-info">

                                <div class="row">
                                    <div class="col-md-8 col-12 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="billing_name" id="billing_name" autocomplete="billing name" value="{{ user.billing.name }}" placeholder=" " class="form-control">
                                            <label for="billing_name">{{ 'lang.storefront.form.name.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    {% if store.settings.cart.field_billing_phone != 'hidden' %}
                                        <div class="col-md-4 col-12 margin-bottom-md">
                                            <div class="has-float-label">
                                                <input type="tel" name="billing_phone" id="billing_phone" autocomplete="billing tel" class="intl-validate form-control" value="{{ user.billing.phone }}" placeholder="{{ store.settings.cart.field_billing_phone == 'optional' ? 'lang.storefront.form.optional.placeholder'|t : ' ' }}">
                                                <label for="billing_phone">{{ 'lang.storefront.form.phone.label'|t }} {{ store.settings.cart.field_billing_phone == 'required' ? '<abbr class="required">*</abbr>' }}</label>
                                            </div>
                                        </div>
                                    {% endif %}
                                </div>

                                <div class="row">
                                    <div class="col-12">
                                        <div class="row">
                                            <div class="col-md-8 margin-bottom-md">
                                                <div class="has-float-label">
                                                    <input type="text" id="billing_address" autocomplete="billing address-line1" placeholder="{{ 'lang.storefront.form.address.label'|t }}" name="billing_address" value="{{ user.billing.address }}" class="form-control" data-places="route">
                                                    <label for="billing_address">{{ 'lang.storefront.form.address.label'|t }} <abbr class="required">*</abbr></label>
                                                </div>
                                            </div>
                                            <div class="col-md-4 margin-bottom-md">
                                                <div class="has-float-label">
                                                    <input type="text" placeholder="{{ 'lang.storefront.form.address.extra.placeholder'|t }}" name="billing_address_extra" id="billing_address_extra" value="{{ user.billing.address_extra }}" class="form-control" autocomplete="billing address-line2">
                                                    <label for="billing_address_extra">{{ 'lang.storefront.form.address.extra.label'|t }}</label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-12 col-md-3 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="billing_zip_code" id="billing_zip_code" autocomplete="billing postal-code" value="{{ user.billing.zip_code }}" placeholder=" " class="form-control" data-places="postal_code">
                                            <label for="billing_zip_code">{{ 'lang.storefront.form.zip_code.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    <div class="col-12 col-md-5 margin-bottom-md">
                                        <div class="has-float-label">
                                            <input type="text" name="billing_city" id="billing_city" autocomplete="billing address-level2" value="{{ user.billing.city }}" placeholder=" " class="form-control" data-places="locality">
                                            <label for="billing_city">{{ 'lang.storefront.form.city.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>

                                    <div class="col-12 col-md-4 margin-bottom-md">
                                        <div class="has-float-label">
                                            <select name="billing_country" id="billing_country" autocomplete="billing country" class="select2-basic form-control">
                                                <option value selected disabled>{{ 'lang.storefront.form.country.select.default'|t }}</option>
                                                {% for key, country in countries %}
                                                    <option value="{{ key }}" {% if user.billing.country_code == key %} selected {% endif %}>{{ country }}</option>
                                                {% endfor %}
                                            </select>
                                            <label for="billing_country">{{ 'lang.storefront.form.country.label'|t }} <abbr class="required">*</abbr></label>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                        <div class="row">
                            <div class="col-12 margin-bottom d-flex align-items-center justify-content-between flex-wrap">
                                <a href="{{ site_url('account/delete') }}" class="text-danger small" onclick="return confirm('{{ 'lang.storefront.account.profile.delete_account.confirm'|t }}')">{{ icons('trash') }} {{ 'lang.storefront.account.profile.delete_account.text'|t }}</a>
                                <button class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.account.profile.save_data'|t }}</button>
                            </div>
                        </div>

                    {{ form_close() }}

                </div>
            </div>
        </div>
    </div>

{% endblock %}
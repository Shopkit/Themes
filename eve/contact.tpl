{#
Description: Contact Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <div class="inner">
            <h1>{{ store.page.contact.title }}</h1>
            <ol class="breadcrumb">
                <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                <li class="active">{{ store.page.contact.title }}</li>
            </ol>
        </div>
    </section>

    <main class="content">
        <section class="contact">
            <div class="{{ layout_container }}">
                <div class="row">

                    <div class="col-xs-12">
                        <address>
                            {% if store.address %}
                                {{ line_break(store.address) }}
                            {% endif %}
                        </address>
                        <phone>
                            {% if store.phone %}
                                <a href="tel:{{ store.phone }}">{{ store.phone }}</a>
                            {% endif %}
                        </phone>
                        <phone>
                            {% if store.cellphone %}
                                <a href="tel:{{ store.cellphone }}">{{ store.cellphone }}</a>
                            {% endif %}
                        </phone>
                        {% if store.show_email %}
                            {{ safe_mailto(store.email) }}
                        {% endif %}
                    </div>

                    {% if store.latitude and store.longitude %}
                        <div class="location-map col-xs-12">
                            <iframe id="map" width="100%" title="map" height="400" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="https://maps.google.com/?q={{ store.latitude }},{{ store.longitude }}&amp;ie=UTF8&amp;t=m&amp;z=12&amp;output=embed"></iframe>
                        </div>
                    {% endif %}

                   {% if store.page.contact.content %}
                        <div class="col-xs-12 margin-top-lg">
                            {{ store.page.contact.content }}
                        </div>
                    {% endif %}

                    <div class="col-xs-12">
                        <h2 class="margin-top-0 margin-bottom text-uppercase">{{ 'lang.storefront.contact.contact_form.title'|t }}</h2>

                        {# withdrawal:start #}
                        {% if store.settings.withdrawal_form_active %}
                            <div class="callout callout-warning {{ store.theme_options.well_warning_shadow }}" id="withdrawal">
                                <h4>{{ 'lang.storefront.withdrawal.block.title'|t }}</h4>
                                <p>{{ 'lang.storefront.withdrawal.block.description'|t }}</p>

                                <button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-open">
                                    {{ 'lang.storefront.withdrawal.block.button'|t }}
                                </button>
                            </div>
                        {% endif %}
                        {# withdrawal:end #}

                        {{ form_open('contact_form', { 'class' : 'contact-form', 'id' : 'contact-form' }) }}

                            <div class="form-group">
                                <label>{{ 'lang.storefront.form.name.label'|t }}</label>
                                <input type="text" id="name" name="name" placeholder="{{ 'lang.storefront.form.name.placeholder'|t }}" value="{{ store.page.contact.form.name|default(user.name) }}" required>
                            </div>
                            <div class="form-group">
                                <label for="email">{{ 'lang.storefront.form.email.label'|t }}</label>
                                <input type="email" id="email" name="email" placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}" value="{{ store.page.contact.form.email|default(user.email) }}" required>
                            </div>
                            <div class="form-group">
                                <label for="subject">{{ 'lang.storefront.form.subject.label'|t }}</label>
                                <input type="text" id="subject" name="subject" placeholder="{{ 'lang.storefront.form.subject.placeholder'|t }}" value="{{ store.page.contact.form.subject|default(get.p)|e }}" required>
                            </div>
                            <div class="form-group">
                                <label for="message">{{ 'lang.storefront.form.message.label'|t }}</label>
                                <textarea required id="message" name="message" placeholder="" rows="10">{% if not events.contact_form_success %}{{ get.p ? 'lang.storefront.contact.contact_form.message.default'|t([get.p])|e }}{% endif %}</textarea>
                            </div>
                            {% if store.settings.cart.page_terms or store.settings.cart.page_privacy %}
                                <div class="form-group">
                                    <div class="accept_terms checkbox">
                                        <label>
                                            <input type="checkbox" name="accept_terms" id="accept_terms" value="1" required>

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
                            <div class="form-group">
                                <div class="g-recaptcha inline-block" id="g-recaptcha-contact"></div>
                            </div>
                            <div class="form-group">
                                <button type="submit" class="btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.form.message.button'|t }}</button>
                            </div>
                        {{ form_close() }}
                    </div>
                </div>

            </div>
        </section>
    </main>

    {% if apps.newsletter %}
        <section class="home-lookbook newsletter" {% if store.image_header_3 %} data-stellar-background-ratio="0.5" style="background-image: url({{ store.image_header_3 }});" {% endif %}>
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-xs-12">
                        <h2 class="text-uppercase">{{ 'lang.storefront.form.newsletter.label'|t }}</h2>
                        <h3>{{ 'lang.storefront.home.block.newsletter.title'|t }}</h3>

                        <div class="wrapper">
                            <input type="email" name="email_newsletter" id="email_newsletter" required placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}">
                            <button type="button" class="submit-newsletter">{{ 'lang.storefront.form.newsletter.button'|t }}</button>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    {% endif %}

    {# withdrawal-modal:start #}
    {% if store.settings.withdrawal_form_active %}
        <div class="modal fade" id="withdrawal-modal" tabindex="-1" role="dialog" aria-labelledby="withdrawal-modal-title">
            <div class="modal-dialog" role="document">
                <div class="modal-content text-left">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-label="{{ 'lang.storefront.layout.button.close'|t }}"><span aria-hidden="true">&times;</span></button>
                        <h3 class="modal-title" id="withdrawal-modal-title">{{ 'lang.storefront.withdrawal.modal.title'|t }}</h3>
                    </div>
                    {{ form_open(site_url('withdrawal_form'), { 'id' : 'withdrawal-form', 'method' : 'post' }) }}
                        <input type="hidden" name="confirmed" value="0">

                        <div class="modal-body js-withdrawal-step1">
                            <div class="form-group">
                                <label for="withdrawal-name">{{ 'lang.storefront.form.name.label'|t }} <small class="muted">(*)</small></label>
                                <input type="text" name="name" id="withdrawal-name" class="form-control input-block-level" placeholder="{{ 'lang.storefront.form.name.placeholder'|t }}" value="{{ user.name|e_attr }}" required>
                            </div>
                            <div class="form-group">
                                <label for="withdrawal-email">{{ 'lang.storefront.form.email.label'|t }} <small class="muted">(*)</small></label>
                                <input type="email" name="email" id="withdrawal-email" class="form-control input-block-level" placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}" value="{{ user.email|e_attr }}" required>
                            </div>
                            <div class="form-group">
                                <label for="withdrawal-order-number">{{ 'lang.storefront.withdrawal.form.order_number.label'|t }} <small class="muted">(*)</small></label>
                                <input type="text" name="order_number" id="withdrawal-order-number" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.form.order_number.help'|t }}" required>
                            </div>
                            <div class="form-group">
                                <label>{{ 'lang.storefront.withdrawal.scope.label'|t }}</label>
                                <div class="radio"><label><input type="radio" name="scope" value="all" checked> {{ 'lang.storefront.withdrawal.scope.all'|t }}</label></div>
                                <div class="radio"><label><input type="radio" name="scope" value="some"> {{ 'lang.storefront.withdrawal.scope.some'|t }}</label></div>
                            </div>
                            <div class="form-group">
                                <label for="withdrawal-products">{{ 'lang.storefront.withdrawal.products.label'|t }}</label>
                                <textarea name="products" id="withdrawal-products" rows="2" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.products.help'|t }}"></textarea>
                            </div>
                            <div class="form-group">
                                <label for="withdrawal-notes">{{ 'lang.storefront.withdrawal.notes.label'|t }}</label>
                                <textarea name="notes" id="withdrawal-notes" rows="2" class="form-control input-block-level" placeholder="{{ 'lang.storefront.withdrawal.notes.help'|t }}"></textarea>
                            </div>
                        </div>

                        <div class="modal-body js-withdrawal-step2 hidden">
                            <p class="text-info">{{ 'lang.storefront.withdrawal.review.intro'|t }}</p>
                            <div class="withdrawal-recap">
                                <p><strong>{{ 'lang.storefront.form.name.label'|t }}:</strong> <span class="js-recap-name"></span></p>
                                <p><strong>{{ 'lang.storefront.form.email.label'|t }}:</strong> <span class="js-recap-email"></span></p>
                                <p><strong>{{ 'lang.storefront.withdrawal.form.order_number.label'|t }}:</strong> <span class="js-recap-order"></span></p>
                                <p><strong>{{ 'lang.storefront.withdrawal.scope.label'|t }}:</strong> <span class="js-recap-scope"></span></p>
                                <p class="js-recap-products-row"><strong>{{ 'lang.storefront.withdrawal.products.label'|t }}:</strong> <span class="js-recap-products"></span></p>
                                <p class="js-recap-notes-row"><strong>{{ 'lang.storefront.withdrawal.notes.label'|t }}:</strong> <span class="js-recap-notes"></span></p>
                            </div>
                            <div class="g-recaptcha margin-top-xs margin-bottom-sm" id="g-recaptcha-withdrawal"></div>
                        </div>

                        <div class="modal-body js-withdrawal-step3 hidden">
                            <div class="callout js-withdrawal-result" data-success="callout-success" data-danger="callout-danger" data-default-error="{{ 'lang.storefront.withdrawal.messages.error'|t }}"></div>
                        </div>

                        <div class="modal-footer">
                            <button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-continue js-withdrawal-step1">{{ 'lang.storefront.withdrawal.continue'|t }}</button>
                            <button type="button" class="btn btn-default js-withdrawal-back js-withdrawal-step2 hidden">{{ 'lang.storefront.withdrawal.back'|t }}</button>
                            <button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-confirm js-withdrawal-step2 hidden">{{ 'lang.storefront.withdrawal.confirm_button'|t }}</button>
                            <button type="button" class="btn btn-default js-withdrawal-back-result js-withdrawal-step3 hidden">{{ 'lang.storefront.withdrawal.back'|t }}</button>
                        </div>
                    {{ form_close() }}
                </div>
            </div>
        </div>
    {% endif %}
    {# withdrawal-modal:end #}

{% endblock %}
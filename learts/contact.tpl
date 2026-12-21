{#
Description: Contact Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ store.page.contact.title }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ store.page.contact.title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">
            <div class="section-title2 text-center">
                {% if store.page.contact.content %}
                    <p>{{ store.page.contact.content }}</p>
                {% endif %}
            </div>

            <div class="row margin-bottom justify-content-center">
                {% if store.address %}
                    <div class="col-lg-4 col-md-12 col-12 margin-bottom">
                        <div class="contact-info">
                            <h2 class="title h4">{{ 'lang.storefront.form.address.label'|t }}</h2>
                            <span class="info">{{ icons('map-marker', 'icon') }} {{ line_break(store.address) }}</span>
                        </div>
                    </div>
                {% endif %}
                {% if store.phone or store.cellphone or store.show_email %}
                    <div class="col-lg-4 col-md-12 col-12 margin-bottom">
                        <div class="contact-info">
                            <h2 class="title h4">{{ 'lang.storefront.contacts.title'|t }}</h2>
                            {% if store.phone or store.cellphone %}
                                <span class="info">{{ icons('phone', 'icon') }} {{ store.phone ? 'lang.storefront.form.phone.label'|t ~ ': <a href="tel:' ~ store.phone ~ '">' ~ store.phone ~ '</a>' }} {{ store.phone and store.cellphone ? '<br>' }} {{ store.cellphone ? 'lang.storefront.form.cellphone.label'|t ~ ': <a href="tel:' ~ store.cellphone ~ '">' ~ store.cellphone ~ '</a>' }}</span>
                            {% endif %}
                            {% if store.show_email %}
                                <span class="info">{{ icons('envelope', 'icon') }} {{ 'lang.storefront.form.email.label'|t }}: {{ safe_mailto(store.email) }}</span>
                            {% endif %}
                        </div>
                    </div>
                {% endif %}
                {% if apps.facebook_page %}
                    <div class="col-lg-4 col-md-12 col-12">
                        <div class="contact-info">
                            <h2 class="title h4 pl-0">{{ 'lang.storefront.layout.social.facebook'|t }}</h2>
                            <div class="fb-page" data-href="{{ apps.facebook_page.facebook_url }}" data-small-header="false" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true" data-show-posts="false"><div class="fb-xfbml-parse-ignore"><blockquote cite="{{ apps.facebook_page.facebook_url }}"><a href="{{ apps.facebook_page.facebook_url }}">{{ 'lang.storefront.layout.social.facebook'|t }}</a></blockquote></div></div>
                        </div>
                    </div>
                {% endif %}
            </div>

            {% if store.latitude and store.longitude %}
                <div class="row margin-top-lg location-map">
                    <div class="col">
                        <iframe class="contact-map" title="map" src="https://maps.google.com/?q={{ store.latitude }},{{ store.longitude }}&amp;ie=UTF8&amp;t=m&amp;z=12&amp;output=embed" frameborder="0" style="border:0;" allowfullscreen="" aria-hidden="false" tabindex="0"></iframe>
                    </div>
                </div>
            {% endif %}

        </div>
    </div>

    <div class="section section-padding pt-0">
        <div class="{{ layout_container }}">
            <div class="section-title2 text-center">
                <h2 class="title">{{ 'lang.storefront.contact.contact_form.title'|t }}</h2>
            </div>

            <div class="row">
                <div class="col-lg-8 col-12 mx-auto">
                    <div class="contact-form">
                        {# withdrawal:start #}
                        {% if store.settings.withdrawal_form_active %}
                            <div class="callout callout-warning {{ store.theme_options.well_warning_shadow }}" id="withdrawal">
                                <h4>{{ 'lang.storefront.withdrawal.block.title'|t }}</h4>
                                <p>{{ 'lang.storefront.withdrawal.block.description'|t }}</p>

                                <button type="button" class="btn btn-primary {{ store.theme_options.button_primary_shadow }} js-withdrawal-open">
                                    {{ 'lang.storefront.withdrawal.block.button'|t }}
                                </button>
                            </div>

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
                        {# withdrawal:end #}

                        {{ form_open('contact_form', { 'class' : 'contact-form', 'id' : 'contact-form' }) }}
                            <div class="row">
                                <div class="col-md-6 col-12 margin-bottom">
                                    <div class="has-float-label">
                                        <input type="text" id="name" name="name" placeholder="{{ 'lang.storefront.form.name.placeholder'|t }}" value="{{ store.page.contact.form.name|default(user.name) }}" class="form-control" required>
                                        <label for="name">{{ 'lang.storefront.form.name.placeholder'|t }} <abbr title="{{ 'lang.storefront.form.name.placeholder'|t }}" class="required">*</abbr></label>
                                    </div>
                                </div>
                                <div class="col-md-6 col-12 margin-bottom">
                                    <div class="has-float-label">
                                        <input type="email" id="email" name="email" placeholder="{{ 'lang.storefront.form.email.placeholder'|t }}" value="{{ store.page.contact.form.email|default(user.email) }}" class="form-control" required>
                                        <label for="email">{{ 'lang.storefront.form.email.placeholder'|t }} <abbr title="{{ 'lang.storefront.form.email.placeholder'|t }}" class="required">*</abbr></label>
                                    </div>
                                </div>
                                <div class="col-12 margin-bottom">
                                    <div class="has-float-label">
                                        <input type="text" id="subject" name="subject" placeholder="{{ 'lang.storefront.form.subject.placeholder'|t }}" value="{{ store.page.contact.form.subject|default(get.p)|e }}" class="form-control" required>
                                        <label for="subject">{{ 'lang.storefront.form.subject.placeholder'|t }} <abbr title="{{ 'lang.storefront.form.subject.placeholder'|t }}" class="required">*</abbr></label>
                                    </div>
                                </div>
                                <div class="col-12 margin-bottom">
                                    <div class="has-float-label">
                                        <textarea id="message" name="message" rows="10" placeholder="{{ 'lang.storefront.form.message.label'|t }}" class="form-control" required>{% if not events.contact_form_success %}{{ get.p ? 'lang.storefront.contact.contact_form.message.default'|t([get.p])|e }}{% endif %}</textarea>
                                        <label for="message">{{ 'lang.storefront.form.message.label'|t }} <abbr title="{{ 'lang.storefront.form.message.label'|t }}" class="required">*</abbr></label>
                                    </div>
                                </div>
                                {% if store.settings.cart.page_terms or store.settings.cart.page_privacy %}
                                    <div class="col-12 accept_terms checkbox text-left">
                                        <label class="margin-bottom">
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
                                {% endif %}
                                <div class="col-12 margin-bottom d-flex justify-content-center"><div class="g-recaptcha" id="g-recaptcha-contact"></div></div>
                                <div class="col-12 text-center"><button type="submit" class="btn btn-primary {{ store.theme_options.button_primary_shadow }}">{{ 'lang.storefront.form.message.button'|t }}</button></div>
                            </div>
                        {{ form_close() }}
                    </div>
                </div>
            </div>

        </div>
    </div>

{% endblock %}
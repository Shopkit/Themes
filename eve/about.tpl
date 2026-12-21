{#
Description: About page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set social_on_page_about = store.theme_options.social_on_page_about == 'show' ? 'hidden' : 'show' %}

    <section class="int-header">
        <h1>{{ store.page.about.title }}</h1>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ store.page.about.title }}</li>
        </ol>
    </section>

    <main class="content">
        <div class="pages-content">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-sm-{{ social_on_page_about == 'show' ? '7' : '12' }}">
                        {{ store.page.about.content }}
                    </div>
                    <div class="col-sm-4 col-sm-offset-1 {{ social_on_page_about }}">

                        {% if store.description %}
                            <p class="lead">{{ store.description }}</p>
                            <hr>
                        {% endif %}

                        {% if apps.facebook_page %}
                            <div class="row">
                                <div class="col-xs-12 text-center">
                                    <div class="fb-page" data-href="{{ apps.facebook_page.facebook_url }}" data-small-header="false" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true" data-show-posts="false"><div class="fb-xfbml-parse-ignore"><blockquote cite="{{ apps.facebook_page.facebook_url }}"><a href="{{ apps.facebook_page.facebook_url }}">{{ 'lang.storefront.layout.social.facebook'|t }}</a></blockquote></div></div>
                                </div>
                            </div>
                        {% endif %}

                    </div>
                </div>
            </div>
        </div>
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

{% endblock %}
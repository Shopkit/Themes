{#
Description: About page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ store.page.about.title }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ store.page.about.title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    {% if store.page.about.content %}
        <div class="section section-padding section-padding-top-mobile">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-12">
                        <div class="about-us4">
                            {{ store.page.about.content }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    {% endif %}

{% endblock %}
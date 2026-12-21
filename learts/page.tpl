{#
Description: Page
#}

{% set show_categories_col = true %}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title">{{ page.title }}</h1>
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ page.title }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile">
        <div class="{{ layout_container }}">

            <div class="row">
                <div class="col-12">
                    <div class="page-content">
                        {{ page.content }}
                    </div>
                </div>

            </div>
        </div>

    </div>

{% endblock %}
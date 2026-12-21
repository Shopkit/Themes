{#
Description: Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h1>{{ page.title }}</h1>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ page.title }}</li>
        </ol>
    </section>

    <main class="content">
        <div class="pages-content">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-xs-10 col-xs-offset-1">
                        {{ page.content }}
                    </div>
                </div>
            </div>
        </div>
    </main>

{% endblock %}
{#
Description: Blog page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set posts = blog_posts("limit:#{posts_per_page}") %}
    {% set card_hover_effect = store.theme_options.card_hover_effect != 'none' ? store.theme_options.card_hover_effect : '' %}

    <section class="int-header">
        <h1><a href="{{ site_url('blog') }}" class="link-inherit">{{ 'lang.storefront.blog.title'|t }}</a></h1>
        {% set posts = blog_posts("limit:#{posts_per_page}") %}
        {% if get.id_author and posts[0] %}
            <p class="text-muted">{{ 'lang.storefront.blog.written_by'|t([posts[0].author.name]) }}</p>
        {% endif %}
        {% if get.tag and posts[0] %}
            <p class="text-muted">{{ 'lang.storefront.blog.tag'|t([get.tag|e]) }}</p>
        {% endif %}
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active">{{ 'lang.storefront.blog.title'|t }}</li>
        </ol>
    </section>

    <main class="content">
        <div class="blog-list text-center">
            <div class="{{ layout_container }}">
                <div class="row">

                    {% if posts %}
                        {% for post in posts %}
                            <div class="col-sm-{{ 12 / posts_per_row }}">
                                <div class="blog-post {{ store.theme_options.card_shadow }} {{ card_hover_effect }}">
                                    <h2 class="post-title text-uppercase"><a href="{{ post.url }}">{{ post.title }}</a></h2>
                                    {% if post.author.name or post.date or post.tags %}
                                        <div class="post-details small text-muted margin-bottom">
                                            {% if post.author.name %}
                                                <span>{{ 'lang.storefront.blog.post_author'|t([icons('user', 'margin-right-xxs'), site_url('blog?id_author=' ~ post.author.id), post.author.name]) }}</span>
                                            {% endif %}
                                            {% if post.date %}
                                                <span>{{ icons('calendar', 'margin-right-xxs') }}{{ 'lang.storefront.blog.post_date_simple'|t([post.date|format_datetime('long','none')]) }}</span>
                                            {% endif %}
                                            {% if post.tags %}
                                                <span>
                                                    {{ icons('tags', 'margin-right-xxs') }}
                                                    {% for tag in post.tags %}
                                                        <a href="{{ site_url('blog?tag=' ~ tag.handle) }}" class="link-inherit" rel="tag">{{ tag.title }}</a>{% if not loop.last %}, {% endif %}
                                                    {% endfor %}
                                                </span>
                                            {% endif %}
                                        </div>
                                    {% endif %}

                                    {% if post.image %}
                                    <div class="row">
                                        <div class="col-sm-8 col-sm-offset-2">
                                            <figure class="image-post"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ post.image.full }}" alt="{{ post.image.alt ? post.image.alt : post.title|e_attr }}" title="{{ post.title|e_attr }}" class="img-responsive lazy"></figure>
                                        </div>
                                    </div>
                                    {% endif %}

                                    <div class="description">
                                        {{ word_limiter(post.excerpt, 100) }}
                                    </div>
                                    <a href="{{ post.url }}" class="read-more btn-default {{ store.theme_options.button_default_shadow }}">{{ 'lang.storefront.blog.read_more'|t }}</a>
                                </div>
                            </div>

                            {% if loop.index0 % posts_per_row == (posts_per_row - 1) %}
                                <div class="clearfix hidden-xs"></div>
                            {% endif %}
                        {% endfor %}
                    {% else %}
                        <div class="col-xs-12">
                            <p class="h2">{{ 'lang.storefront.blog.no_posts'|t }}</p>
                        </div>
                    {% endif %}

                </div>

                {% if posts %}
                    <div class="row">
                        <nav class="text-center">
                            {{ pagination("limit:#{posts_per_page}") }}
                        </nav>
                    </div>
                {% endif %}

            </div>
        </div>
    </main>

{% endblock %}

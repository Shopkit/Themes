{#
Description: Blog page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    {% set posts_per_page = store.theme_options.posts_per_page ?: 6 %}
    {% set posts_per_row = store.theme_options.posts_per_row ?: 3 %}

    <div class="page-title-section section">
        <div class="{{ layout_container }}">
            <div class="row">
                <div class="col">

                    <div class="page-title">
                        <h1 class="title"><a href="{{ site_url('blog') }}" class="link-inherit">{{ 'lang.storefront.blog.title'|t }}</a></h1>
                        {% set posts = blog_posts("limit:#{posts_per_page}") %}
                        {% if get.id_author and posts[0] %}
                            <p class="text-muted">{{ 'lang.storefront.blog.written_by'|t([posts[0].author.name]) }}</p>
                        {% endif %}
                        {% if get.tag and posts[0] %}
                            <p class="text-muted">{{ 'lang.storefront.blog.tag'|t([get.tag|e]) }}</p>
                        {% endif %}
                        <ul class="breadcrumb">
                            <li class="breadcrumb-item"><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
                            <li class="breadcrumb-item active">{{ 'lang.storefront.blog.title'|t }}</li>
                        </ul>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <div class="section section-padding section-padding-top-mobile padding-bottom">
        <div class="{{ layout_container }}">
            <div class="row isotope-grid">

                <div class="col-md-{{ 12 / posts_per_row }} col-12 grid-sizer"></div>

                {% for post in posts %}
                    <div class="grid-item col-md-{{ 12 / posts_per_row }} col-12 margin-bottom-lg">
                        <div class="blog">
                            {% if post.image %}
                                <div class="image">
                                    <a href="{{ post.url }}"><img src="{{ post.image.thumb }}" alt="{{ post.image.alt ? post.image.alt : post.title|e_attr }}" title="{{ post.title|e_attr }}"></a>
                                </div>
                            {% endif %}
                            <div class="content">
                                {% if post.author.name or post.date or post.tags %}
                                    <ul class="meta margin-bottom">
                                        {% if post.author.name %}
                                            <li>{{ 'lang.storefront.blog.post_author'|t([icons('user', 'margin-right-xxs'), site_url('blog?id_author=' ~ post.author.id), post.author.name]) }}</li>
                                        {% endif %}
                                        {% if post.date %}
                                            <li>{{ icons('calendar', 'margin-right-xxs') }}{{ 'lang.storefront.blog.post_date_simple'|t([post.date|format_datetime('long','none')]) }}</li>
                                        {% endif %}
                                        {% if post.tags %}
                                            <li>
                                                {{ icons('tags', 'margin-right-xxs') }}
                                                {% for tag in post.tags %}
                                                    <a href="{{ site_url('blog?tag=' ~ tag.handle) }}" class="link-inherit" rel="tag">{{ tag.title }}</a>{% if not loop.last %}, {% endif %}
                                                {% endfor %}
                                            </li>
                                        {% endif %}
                                    </ul>
                                {% endif %}
                                <h5 class="title"><a href="{{ post.url }}">{{ post.title }}</a></h5>
                                <div class="desc">
                                    {{ word_limiter(post.excerpt, 25, '...') }}
                                </div>
                                <a href="{{ post.url }}" class="link">{{ 'lang.storefront.blog.read_more'|t }}</a>
                            </div>
                        </div>
                    </div>
                {% endfor %}

            </div>

            {{ pagination("limit:#{posts_per_page}", "margin-top-lg margin-bottom-lg") }}

        </div>

    </div>

{% endblock %}
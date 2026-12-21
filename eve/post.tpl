{#
Description: Blog post Page
#}

{% import 'macros.tpl' as generic_macros %}

{% extends 'base.tpl' %}

{% block content %}

    <section class="int-header">
        <h1>{{ 'lang.storefront.blog.title'|t }}</h1>
        <ol class="breadcrumb">
            <li><a href="{{ site_url() }}">{{ 'lang.storefront.layout.breadcrumb.home'|t }}</a></li>
            <li class="active"><a href="{{ site_url('blog') }}">{{ 'lang.storefront.blog.title'|t }}</a></li>
        </ol>
    </section>

    <main class="content">
        <div class="blog-list">
            <div class="{{ layout_container }}">
                <div class="row">
                    <div class="col-xs-12">
                        <div class="blog-post">

                            <h2 class="post-title margin-bottom-sm text-uppercase">{{ blog_post.title }}</h2>

                            {% if blog_post.author.name or blog_post.date or blog_post.tags %}
                                <div class="post-details small text-muted text-center">
                                    {% if blog_post.author.name %}
                                        <span>{{ 'lang.storefront.blog.post_author'|t([icons('user', 'margin-right-xxs'), site_url('blog?id_author=' ~ blog_post.author.id), blog_post.author.name]) }}</span>
                                    {% endif %}
                                    {% if blog_post.date %}
                                        <span>{{ icons('calendar', 'margin-right-xxs') }}{{ 'lang.storefront.blog.post_date_simple'|t([blog_post.date|format_datetime('long','none')]) }}</span>
                                    {% endif %}
                                    {% if blog_post.tags %}
                                        <span>
                                            {{ icons('tags', 'margin-right-xxs') }}
                                            {% for tag in blog_post.tags %}
                                                <a href="{{ site_url('blog?tag=' ~ tag.handle) }}" class="link-inherit" rel="tag">{{ tag.title }}</a>{% if not loop.last %}, {% endif %}
                                            {% endfor %}
                                        </span>
                                    {% endif %}
                                </div>
                            {% endif %}

                            <article>
                                {% if blog_post.image %}
                                <div class="row">
                                    <div class="col-sm-8 col-sm-offset-2">
                                        <figure class="image-post"><img src="{{ assets_url('assets/store/img/no-img.png') }}" data-src="{{ blog_post.image.full }}" alt="{{ blog_post.image.alt ? blog_post.image.alt : blog_post.title|e_attr }}" title="{{ blog_post.title|e_attr }}" class="img-responsive lazy"></figure>
                                    </div>
                                </div>
                                {% endif %}
                                <div class="description post-content">
                                    {{ blog_post.text }}
                                </div>

                                <hr>

                                <div class="share">
                                    <a target="_blank" href="http://www.facebook.com/sharer.php?u={{ blog_post.url }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.facebook'|t }}">{{ icons('facebook-f', 'fa-lg') }}</a> &nbsp;
                                    <a target="_blank" href="https://wa.me/?text={{ "#{blog_post.title}: #{blog_post.url}"|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.whatsapp'|t }}">{{ icons('whatsapp', 'fa-lg') }}</a> &nbsp;
                                    <a target="_blank" href="https://twitter.com/share?url={{ blog_post.url }}&text={{ character_limiter(description, 100)|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.twitter'|t }}">{{ icons('twitter', 'fa-lg') }}</a> &nbsp;
                                    <a target="_blank" href="https://pinterest.com/pin/create/bookmarklet/?media={{ blog_post.image.full }}&url={{ blog_post.url }}&description={{ blog_post.title|url_encode }}" class="text-muted" aria-label="{{ 'lang.storefront.layout.social.pinterest'|t }}">{{ icons('pinterest', 'fa-lg') }}</a>
                                </div>
                            </article>

                        </div>
                    </div>

                </div>
            </div>
        </div>
    </main>

{% endblock %}
